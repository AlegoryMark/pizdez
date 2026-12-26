-- ModuleScript: E26_E29
-- Path: Players/Justice_Coder/PlayerScripts/newreplication/Effects/E26_E29

-- Decompiled with Potassium's decompiler.

local v1 = {};

for _, v in ipairs({
    (function(...) -- Line: 3
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local cs = Shared.cs;
        local restorations = Shared.restorations;
        local TS = Shared.TS;
        local smartEmit = Shared.smartEmit;
        local legacy = Shared.legacy;
        local rng = Shared.rng;
        local rnum = Shared.rnum;
        local surfaceRotation = Shared.surfaceRotation;
        local grounddebris = Shared.grounddebris;
        local ray = Shared.ray;

        return {
            GroundCrater = function(p2, p3, p4, p5) -- Line: 24, Name: GroundCrater
                -- upvalues: rnum (copy), ray (copy), Shared (copy), plr (copy), surfaceRotation (copy), smartEmit (copy), grounddebris (copy), CONTINUE (copy)
                if game.Players.LocalPlayer.Character:FindFirstChild("nojustmod") then
                    return;
                end;

                if typeof(p2.start) == "Instance" then
                    if p2.start:IsA("Attachment") then
                        p2.start = p2.start.WorldPosition;
                    else
                        p2.start = p2.start.Position;
                    end;
                end;

                if p2.onscreencheck and not shared.OnScreen(p2.start) then
                    return;
                end;

                local Random_new_ret = Random.new(p2.Seed);
                local u6 = rnum;

                local function _(p7, p8) -- Line: 42
                    -- upvalues: u6 (copy), Random_new_ret (copy)
                    return u6(p7, p8, nil, Random_new_ret);
                end;

                local v9 = p2.Whitelist or p2.OnlyCheck;
                local v10 = false;

                if type(v9) == "table" and workspace:GetAttribute("CustomMovesEnabled") == true then
                    for _, v in ipairs(v9) do
                        if typeof(v) == "Instance" and (v.Name == "MoveEditorPreviewBaseplate" or v:IsA("BasePart") and string.match(v.Name, "^Tile_%d+_%d+$")) then
                            v10 = true;
                            break;
                        end;
                    end;
                end;

                local v11, v12, _, v13 = ray({
                    orig = p2.start,
                    dir = p2["end"],
                    Whitelist = p2.Whitelist or p2.OnlyCheck
                });

                if v11 and not (p2.Whitelist or (p2.OnlyCheck or (typeof(p2["end"]) ~= "Vector3" or (p2["end"].Magnitude <= 0 or p2["end"].Unit.Y >= -0.9)))) then
                    local v14 = nil;

                    for i = 1, 4 do
                        if not (v11 and (v11.Transparency >= 1 or v13.Y < 0.5)) then
                            break;
                        end;

                        v14 = v14 or table.clone(Shared.default);
                        table.insert(v14, v11);
                        local v15 = p2.start + p2["end"] - v12;

                        if v15.Magnitude < 0.05 then
                            v11 = nil;
                            break;
                        end;

                        local v16;
                        v11, v12, v16, v13 = ray({
                            orig = v12,
                            dir = v15,
                            Ignore = v14
                        });
                        local _ = i;
                    end;
                end;

                if v10 and (v11 and (v11:IsA("BasePart") and string.match(v11.Name, "^Tile_%d+_%d+$"))) then
                    v12 = Vector3.new(v12.X, v11.Position.Y + v11.Size.Y * 0.5, v12.Z);
                    v13 = Vector3.new(0, 1, 0);
                end;

                if v11 and (Shared.CraterBlocked and (Shared.CraterBlocked(v11) and not (p2.WallCrater and (v11.Parent and v11.Parent.Name == "Walls")))) then
                    return;
                end;

                if p2.Sound then
                    p2.Sound.CFrame = CFrame.new(v12);
                    shared.sfx(p2.Sound):Play();
                end;

                if not v11 then
                    return CONTINUE;
                end;

                local v17 = v11 == workspace.Terrain;
                local v18 = plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode");
                local ColorSequence_new_ret = ColorSequence.new(v17 and Color3.fromRGB(227, 206, 157) or (v11:GetAttribute("CraterColor") or v11.Color));
                local v19 = surfaceRotation(CFrame.new(v12).UpVector, v13, Vector3.new(0, 1, 0));
                local Attachment = Instance.new("Attachment");
                Attachment.Parent = v11;

                if not (v11.Anchored or v11.AssemblyRootPart and v11.AssemblyRootPart.Anchored) or p2.smoked then
                    Attachment.Parent = workspace.Terrain;
                end;

                Attachment.WorldCFrame = CFrame.new(v12) * v19;

                if not p2.nosmoke then
                    local v20 = 8;

                    if v18 then
                        v20 = v20 / 2;
                    end;

                    local v21 = u6(-0.001, 0.001, nil, Random_new_ret);
                    local v22 = game.ReplicatedStorage.Resources.Smoke:Clone();
                    v22.Parent = Attachment;
                    v22.ZOffset = v22.ZOffset + v21;
                    v22.Color = ColorSequence_new_ret;

                    if p2.stronger then
                        shared.resizeparticle(v22, p2.stronger.size1 or 4.2);
                        v22.Speed = NumberRange.new(v22.Speed.Min * (4.5 - (p2.stronger.minus or 0)), v22.Speed.Max * (4.5 - (p2.stronger.minus or 0)));
                        v22.Lifetime = NumberRange.new(v22.Lifetime.Min * 2, v22.Lifetime.Max * 2);
                        v22.RotSpeed = NumberRange.new(v22.RotSpeed.Min * 0.35, v22.RotSpeed.Max * 0.35);
                    else
                        shared.resizeparticle(v22, 1.25);

                        if p2.CloserCircle then
                            v22.Speed = NumberRange.new(25, 50);
                            shared.resizeparticle(v22, 0.7);
                            v20 = v20 / 1.5;
                        end;

                        if p2.Closerr then
                            shared.resizeparticle(v22, 0.55);
                            v22.Speed = NumberRange.new(7, 25);
                        end;
                    end;

                    if not (v17 or p2.NoCircleSmoke) then
                        smartEmit(v22, v20);
                    end;

                    local v23 = 8;

                    if v18 then
                        v23 = v23 / 2;
                    end;

                    local v24 = game.ReplicatedStorage.Resources.UpSmoke:Clone();
                    v24.Parent = Attachment;
                    v24.ZOffset = v24.ZOffset + v21;
                    v24.Color = ColorSequence_new_ret;

                    if p2.stronger then
                        shared.resizeparticle(v24, p2.stronger.size2 or 4.2);
                        v24.Speed = p2.speed1 or NumberRange.new(v24.Speed.Min * (4.5 - (p2.stronger.minus or 0)), v24.Speed.Max * (4.5 - (p2.stronger.minus or 0)));
                        v24.Lifetime = NumberRange.new(v24.Lifetime.Min * 2, v24.Lifetime.Max * 2);
                        v24.RotSpeed = NumberRange.new(v24.RotSpeed.Min * 0.35, v24.RotSpeed.Max * 0.35);
                    else
                        shared.resizeparticle(v24, 1.25);

                        if p2.Closerr then
                            shared.resizeparticle(v24, 0.3);
                            v23 = v23 / 1.5;
                            v24.Speed = NumberRange.new(20, 35);
                        end;
                    end;

                    if not (v17 or p2.NoUpSmoke) then
                        smartEmit(v24, v23);
                    end;
                end;

                game:GetService("Debris"):AddItem(Attachment, 9);
                local v25 = v11.Material == Enum.Material.Sand or v11.Material == Enum.Material.Snow;

                if not p2.NoCrater2 then
                    grounddebris({
                        ground = v11,
                        nocollisionforced = p2.nocollisionforced,
                        extra = p2.extra,
                        cframe = CFrame.new(v12),
                        amount = (p2.amount or (v25 and 7 or 10)) / 1.25,
                        normal = v13,
                        sand = v25 and true or nil,
                        add = {
                            sounds = true
                        },
                        sizemult = p2.sizemult,
                        single = p2.single,
                        new = { 5 * (p2.size or 1), 5.5 * (p2.size or 1) },
                        nosound = p2.nosound,
                        silenttiles = p2.silenttiles,
                        mute = p2.mute,
                        angle = p2.angle,
                        dontcollide = p2.dontcollide,
                        anglecfr = p2.anglecfr,
                        nodebris = p2.nodebris,
                        notiles = p2.notiles,
                        arcdir = p2.arcdir,
                        Seed = p2.Seed,
                        dispersefast = p2.dispersefast,
                        debrisdir = p2.debrisdir,
                        onwall = p2.onwall,
                        outward = p2.outward
                    });
                end;
            end,

            TrinityFinish = function(p26, p27, p28, p29) -- Line: 220, Name: TrinityFinish
                -- upvalues: CONTINUE (copy)
                require(game.ReplicatedStorage.Emotes.VFX.VfxMods.TrinityFinishSend).FirstEvent({
                    Char = p26.Char,
                    Victim = p26.Victim
                });

                return CONTINUE;
            end,

            WallCollision = function(u30, p31, p32, p33) -- Line: 228, Name: WallCollision
                -- upvalues: plr (copy), ray (copy), Shared (copy), smartEmit (copy), rnum (copy), surfaceRotation (copy), legacy (copy), grounddebris (copy), CONTINUE (copy)
                local root = u30.root;
                local CFrame2 = root.CFrame;
                local v34 = plr:GetAttribute("S_FastMode") and 175 or 200;

                if (plr:GetAttribute("S_PotatoMode") and 125 or v34) < (workspace.CurrentCamera.CFrame.p - CFrame2.p).magnitude and not game.Players.LocalPlayer.Character:FindFirstChild("DBp") then
                    return;
                end;

                local u35 = nil;
                local v36 = nil;
                local v37 = nil;
                local _ = root.Parent == plr.Character;
                local v38 = 4;
                local v39 = tick();

                local function nocrater(p40) -- Line: 250
                    local v41;

                    if p40 == workspace.Terrain then
                        v41 = false;
                    else
                        v41 = p40:GetAttribute("NoCrater") or (p40.Parent.Name == "Bench" and true or (p40.Transparency >= 1 and true or not p40.Anchored));
                    end;

                    return v41;
                end;

                local v42 = {};

                while true do
                    local v43;

                    if true then
                        v43 = root.CFrame;

                        if u30.AccurateCheck then
                            local v44 = root.Position + root.Velocity;
                            local _ = (v44 - root.Position).magnitude;
                            local v45;
                            u35, v36, v45, v37 = ray({
                                orig = root.Position,
                                dir = (v44 - root.Position).Unit * (math.clamp(root.Velocity.magnitude, 0, (1 / 0)) / 5.2),
                                Whitelist = u30.OnlyCheck
                            });
                        else
                            for _, v in ipairs({
                                v43.lookVector * -v38,
                                v43.lookVector * v38,
                                v43.rightVector * v38,
                                v43.rightVector * -v38
                            }) do
                                local v46, v47;
                                v46, v36, v47, v37 = ray({
                                    orig = v43.p,
                                    dir = v,
                                    Whitelist = u30.OnlyCheck
                                });
                                u35 = v46;

                                if u35 then
                                    break;
                                end;
                            end;
                        end;
                    end;

                    if u30.justdown then
                        local v48;
                        u35, v36, v48, v37 = ray({
                            dir = Vector3.new(0, -38, 0),
                            Whitelist = u30.OnlyCheck,
                            orig = v43.p
                        });
                    end;

                    if u35 and (u30.throughtrees and u35.Name ~= "TreeRoot") then
                        local v49;

                        if u35 == workspace.Terrain then
                            v49 = false;
                        else
                            v49 = u35:GetAttribute("NoCrater") or ((u35.Parent.Name == "Bench" or u35.Transparency >= 1) and true or not u35.Anchored);
                        end;

                        if v49 then
                            local v50, v51;
                            v50, v36, v51, v37 = ray({
                                orig = root.Position,
                                dir = (v36 - root.Position).Unit * ((v36 - root.Position).Magnitude + 20),
                                Ignore = { workspace.Live, workspace.Thrown, u35 }
                            });
                            u35 = v50;

                            if u35 then
                                local v52 = u35;
                                local v53;

                                if v52 == workspace.Terrain then
                                    v53 = false;
                                else
                                    v53 = v52:GetAttribute("NoCrater") or ((v52.Parent.Name == "Bench" or v52.Transparency >= 1) and true or not v52.Anchored);
                                end;

                                if v53 then
                                    u35 = nil;
                                end;
                            end;
                        end;
                    end;

                    if u35 and (u30.throughtrees and (u35:GetAttribute("IsTree") or u35.Name == "TreeRoot")) then
                        local v54 = u35.Name == "TreeRoot" and u35 or u35.Parent:FindFirstChild("TreeRoot");

                        if v54 and not v42[v54] then
                            v42[v54] = true;

                            for _, descendant in ipairs(root.Parent:GetDescendants()) do
                                if descendant:IsA("BasePart") then
                                    local NoCollisionConstraint = Instance.new("NoCollisionConstraint");
                                    NoCollisionConstraint.Part0 = descendant;
                                    NoCollisionConstraint.Part1 = v54;
                                    NoCollisionConstraint.Parent = descendant;
                                    task.delay(3, NoCollisionConstraint.Destroy, NoCollisionConstraint);
                                end;
                            end;
                        end;

                        u35 = nil;
                    end;

                    if u35 and (u30.throughprops and u35 ~= workspace.Terrain) then
                        local CollectionService = game:GetService("CollectionService");
                        local v55 = u35:FindFirstAncestorWhichIsA("Model");

                        while v55 and not CollectionService:HasTag(v55, "Interactable") do
                            v55 = v55:FindFirstAncestorWhichIsA("Model");
                        end;

                        if v55 then
                            local v56 = { workspace.Live, workspace.Thrown };

                            for _, v in ipairs(CollectionService:GetTagged("Interactable")) do
                                if v:IsA("Model") then
                                    table.insert(v56, v);
                                end;
                            end;

                            local v57;
                            u35, v36, v57, v37 = ray({
                                orig = root.Position,
                                dir = u30.AccurateCheck and root.Velocity / 5.2 or v36 - root.Position,
                                Ignore = v56
                            });
                        end;
                    end;

                    if not u35 then
                        if u30.AccurateCheck then
                            task.wait();
                        else
                            wait();
                        end;
                    end;

                    if u35 or (tick() - v39 > (u30.Time or 2) or root and (root.Parent and root.Parent:FindFirstChild("RagdollCancel"))) then
                        if not (root and (root.Parent and not root.Parent:FindFirstChild("RagdollCancel"))) then
                            return;
                        end;

                        if u30.stronger and typeof(u30.stronger) ~= "table" then
                            u30.stronger = {};
                        end;

                        if u35 then
                            if u30.camshakecrep then
                                for _, v in ipairs(u30.camshakecrep.people) do
                                    if v == game.Players.LocalPlayer.Character then
                                        Shared.repfire({
                                            Effect = "Camshake",
                                            Intensity = u30.camshakecrep.Intensity,
                                            Last = u30.camshakecrep.Last
                                        });
                                        break;
                                    end;
                                end;
                            end;

                            local v58 = 1;

                            if u30.NoCrater == "ez" then
                                local Part = Instance.new("Part");
                                game.Debris:AddItem(Part, 5);
                                Part.Anchored = true;
                                Part.Transparency = 1;
                                Part.CanCollide = false;
                                Part.Position = v36;
                                Part.Parent = workspace.Thrown;
                                local v59 = game.ReplicatedStorage.Resources.allvfx.othervfx.GroundFinal:Clone();
                                v59.Parent = Part;

                                for _, descendant in pairs(v59:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                    end;
                                end;
                            end;

                            if u30.NoCrater == "airvariantsmash" then
                                local Character = game.Players.LocalPlayer.Character;

                                if u30.hit == Character or u30.caller == Character then
                                    Shared.repfire({
                                        Effect = "Camshake",
                                        Intensity = 7,
                                        Last = 0.35
                                    });
                                end;

                                Shared.repfire({
                                    Effect = "Ground Crater",
                                    Seed = math.random(1, 2000000000),
                                    start = v36 + Vector3.new(0, 0.1, 0),
                                    ["end"] = Vector3.new(0, -24, 0),
                                    amount = 6,
                                    size = 0.3,
                                    nosmoke = true,
                                    nosound = false
                                });
                                Shared.repfire({
                                    Effect = "Ground Crater",
                                    Seed = math.random(1, 2000000000),
                                    start = v36 + Vector3.new(0, 0.1, 0),
                                    ["end"] = Vector3.new(0, -14, 0),
                                    amount = 6,
                                    sizemult = 1.65,
                                    size = 1.5,
                                    nosound = true
                                });
                                shared.sfx({
                                    SoundId = "rbxassetid://130312260505868",
                                    Volume = 10,
                                    CFrame = CFrame.new(v36 + Vector3.new(0, 0.35, 0))
                                }):Play();
                                local Utility = require(game.ReplicatedStorage.Utility);
                                local v60 = game.ReplicatedStorage.Resources.SpinMoveVfx.Explosion:Clone();
                                v60.Parent = workspace.Thrown;
                                v60:SetPrimaryPartCFrame(CFrame.new(v36) * CFrame.new(0, 1, 0));
                                Utility.Debris(v60, 4);
                                Utility.Emit(v60);
                                Utility.vfxTween(v60.Ring, TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out));
                                Utility.vfxTween(v60.Wind1, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out));
                                Utility.vfxTween(v60.Wind2, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out));
                            end;

                            if u30.NoCrater == "bulletbarragecrater" then
                                for i = 1, 2 do
                                    Shared.repfire({
                                        Effect = "Ground Crater",
                                        Seed = math.random(1, 2000000000),
                                        start = v36 + Vector3.new(0, 0.1, 0),
                                        ["end"] = Vector3.new(0, -25, 0),
                                        amount = i == 1 and 6 or 9,
                                        nosound = true,
                                        nosmoke = i == 2,
                                        size = i == 1 and 0.3 or 1.4
                                    });
                                    local _ = i;
                                end;

                                return;
                            end;

                            if u30.NoCrater == "skysnatcher" then
                                for i, v in pairs({ "rbxassetid://17799496153", "rbxassetid://17862924661" }) do
                                    shared.sfx({
                                        SoundId = v,
                                        CFrame = root.CFrame,
                                        Volume = i == 1 and 6 or 9
                                    }):Play();
                                end;

                                for i = 1, 4 do
                                    Shared.repfire({
                                        Effect = "Ground Crater",
                                        Seed = u30.Seed + i,
                                        start = root.Position,
                                        ["end"] = (v36 - root.Position).Unit * 50,
                                        size = i * 2,
                                        sizemult = i + 0.3,
                                        amount = 5,
                                        nosound = true,
                                        nosmoke = i > 1,
                                        stronger = i == 1 and {
                                            minus = 1
                                        } or false
                                    });
                                    local _ = i;
                                end;

                                return;
                            end;

                            local u61 = rnum(-0.001, 0.001);

                            if u35.Parent.Name == "Bench" then
                                u35:SetAttribute("LowTransparency", true);
                                u35:SetAttribute("NoCrater", true);
                            end;

                            local Attachment = Instance.new("Attachment");
                            Attachment.Parent = u35.Anchored and u35 or workspace.Terrain;
                            Attachment.WorldCFrame = CFrame.new(v36) * surfaceRotation(CFrame.new(v36).UpVector, v37, Vector3.new(0, 1, 0));

                            local function createSmoke(p62, p63, p64, p65) -- Line: 480
                                -- upvalues: Attachment (copy), u35 (ref), legacy (ref), u30 (copy), u61 (copy), smartEmit (ref)
                                p62.Parent = Attachment;
                                p62.Color = ColorSequence.new(p64);

                                if u35:GetAttribute("LowTransparency") then
                                    p62.Transparency = legacy.Trans.Transparency;
                                end;

                                if not u30.NoCrater then
                                    if u30.stronger then
                                        shared.resizeparticle(p62, p63);
                                        p62.ZOffset = p62.ZOffset + u61;
                                        p62.Speed = NumberRange.new(p62.Speed.Min * (4.5 - (u30.stronger.minus or 0)), p62.Speed.Max * (4.5 - (u30.stronger.minus or 0)));
                                        p62.Lifetime = NumberRange.new(p62.Lifetime.Min * 2, p62.Lifetime.Max * 2);
                                        p62.RotSpeed = NumberRange.new(p62.RotSpeed.Min * 0.35, p62.RotSpeed.Max * 0.35);
                                    else
                                        shared.resizeparticle(p62, 1.25);
                                    end;

                                    if u35 ~= workspace.Terrain then
                                        smartEmit(p62, p65);
                                    end;
                                end;
                            end;

                            local v66 = rnum(15, 17, true) / ((plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 2 or 1);
                            local v67 = u35 == workspace.Terrain and Color3.fromRGB(227, 206, 157) or u35.Color;
                            local Resources = game:GetService("ReplicatedStorage").Resources;
                            createSmoke(Resources.Smoke:Clone(), 4.2, v67, v66);

                            if not (u30.NoCrater or u30.NoUpSmoke) then
                                createSmoke(Resources.UpSmoke:Clone(), 8, v67, rnum(15, 17, true) / v66);
                            end;

                            game:GetService("Debris"):AddItem(Attachment, 8);
                            local v68 = u35.Material == Enum.Material.Sand and true or u35.Material == Enum.Material.Snow;

                            if not (u35:GetAttribute("NoCrater") or (u30.NoCrater or Shared.CraterBlocked and Shared.CraterBlocked(u35))) then
                                if u30.stronger then
                                    u30.nosound = true;
                                    local v69;

                                    if u30.GlobalSound and typeof(u30.GlobalSound) == "table" then
                                        v69 = u30.GlobalSound;
                                    else
                                        v69 = nil;
                                    end;

                                    local v70 = {
                                        RollOffMaxDistance = 600,
                                        SoundId = u30.stronger.sound or "rbxassetid://12468517820",
                                        CFrame = CFrame.new(v36),
                                        Volume = u30.stronger.volume or 10
                                    };
                                    local v71 = {
                                        SoundId = "rbxassetid://12296194961",
                                        RollOffMaxDistance = 600,
                                        CFrame = CFrame.new(v36),
                                        Volume = u30.stronger.volume2 or (u30.stronger.volume or 10)
                                    };

                                    if v69 and table.find(v69, game.Players.LocalPlayer.Character) then
                                        for _, v in pairs({ v71, v70 }) do
                                            v.CFrame = nil;
                                            v.Parent = game.Players.LocalPlayer.PlayerGui;
                                            v.Volume = v.Volume / 2;
                                        end;
                                    end;

                                    shared.sfx(v70):Play();
                                    shared.sfx(v71):Play();

                                    if u30.camshake and table.find(u30.camshake, plr.Name) then
                                        spawn(function() -- Line: 557
                                            -- upvalues: Shared (ref), u30 (copy)
                                            Shared.repfire({
                                                Effect = "Camshake",
                                                Last = 1.2 * (u30.camshake[3] or 1),
                                                Intensity = 12 * (u30.camshake[3] or 1)
                                            });
                                        end);
                                    end;
                                end;

                                local v72 = 1;

                                for i = 1, u30.stronger and (3 - (u30.stronger.minus or 0) or 1) or 1 do
                                    local v73 = {
                                        ground = u35,
                                        cframe = CFrame.new(v36),
                                        amount = (u30.amount or (v68 and 7 or 10)) / 1.25,
                                        normal = v37
                                    };
                                    local v74 = u30.throughtrees and math.abs(v37.Y) < 0.6;
                                    v73.onwall = v74;
                                    v73.sand = v68;
                                    v73.add = {
                                        sounds = true
                                    };
                                    v73.Seed = (u30.Seed or 0) + i;
                                    v73.new = { v58 * 5, v58 * 5.5 };
                                    v73.sizemult = v72;
                                    v73.notiles = u30.notiles;
                                    v73.nosound = u30.nosound;
                                    grounddebris(v73);
                                    local v75;

                                    if u30.stronger then
                                        v58 = v58 * 3;
                                        v72 = v72 + 1.6;
                                        v75 = i;
                                    else
                                        v75 = i;
                                    end;
                                end;
                            end;
                        end;

                        return CONTINUE;
                    end;
                end;
            end,

            TweenSfx = function(p76, p77, p78, p79) -- Line: 594, Name: TweenSfx
                -- upvalues: CONTINUE (copy)
                game:GetService("TweenService"):Create(p76.Sound, TweenInfo.new(p76.Time, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Volume = p76.Volume
                }):Play();

                return CONTINUE;
            end,

            Adjustgamma = function(p80, p81, p82, p83) -- Line: 604, Name: Adjustgamma
                -- upvalues: CONTINUE (copy)
                p80.sfx.RollOffMaxDistance = 600;
                p80.sfx.RollOffMode = Enum.RollOffMode.LinearSquare;

                return CONTINUE;
            end,

            Fixtransparency = function(p84, p85, p86, p87) -- Line: 613, Name: Fixtransparency
                -- upvalues: CONTINUE (copy)
                local TransparencyData = p84.TransparencyData;

                if p84.Character and TransparencyData then
                    for i, v in pairs(TransparencyData) do
                        if i and i.Parent then
                            i.Transparency = v;
                        end;
                    end;

                    return CONTINUE;
                end;
            end,

            Preloadcosmic = function(p88, p89, u90, p91) -- Line: 632, Name: Preloadcosmic
                -- upvalues: plr (copy), CONTINUE (copy)
                if not plr:GetAttribute("Loadedcosmic") then
                    plr:SetAttribute("Loadedcosmic", true);
                    local Cosmic = game.ReplicatedStorage.Resources.Cosmic;
                    local CosmicTransformation = game.ReplicatedStorage.Emotes.VFX.VfxMods.CosmicTransformation;
                    local shared_friends = shared.friends;
                    local v92;

                    if shared_friends and #shared_friends > 0 then
                        v92 = shared_friends[math.random(1, #shared_friends)];
                    else
                        v92 = nil;
                    end;

                    if v92 then
                        local HumanoidDescriptionFromUserId = game.Players:GetHumanoidDescriptionFromUserId(v92);
                        local v93 = Cosmic.GOD:Clone();
                        v93:PivotTo(CFrame.new(40000, 40000, 40000));
                        v93.Parent = workspace.Thrown;
                        v93.Humanoid:ApplyDescription(HumanoidDescriptionFromUserId);
                        v93.Humanoid:LoadAnimation(game.ReplicatedStorage.Emotes.VFX.VfxMods.CosmicTransformation["1st Sequence"].GOD):Play(0);
                        v93:ScaleTo(1.6);
                        (function(p94) -- Line: 653, Name: rebaseScale
                            if p94:GetScale() == 1 then
                                return;
                            end;

                            local Pivot = p94:GetPivot();
                            local v95 = {};

                            for _, descendant in ipairs(p94:GetDescendants()) do
                                if descendant:IsA("BasePart") then
                                    v95[descendant] = {
                                        Size = descendant.Size,
                                        CFrame = descendant.CFrame
                                    };
                                elseif descendant:IsA("SpecialMesh") then
                                    v95[descendant] = {
                                        Scale = descendant.Scale,
                                        Offset = descendant.Offset
                                    };
                                elseif descendant:IsA("Attachment") then
                                    v95[descendant] = {
                                        CFrame = descendant.CFrame
                                    };
                                elseif descendant:IsA("Motor6D") or descendant:IsA("Weld") then
                                    v95[descendant] = {
                                        C0 = descendant.C0,
                                        C1 = descendant.C1
                                    };
                                elseif descendant:IsA("ParticleEmitter") then
                                    v95[descendant] = {
                                        Size = descendant.Size,
                                        Acceleration = descendant.Acceleration
                                    };
                                elseif descendant:IsA("Beam") then
                                    v95[descendant] = {
                                        Width0 = descendant.Width0,
                                        Width1 = descendant.Width1
                                    };
                                elseif descendant:IsA("Fire") or descendant:IsA("Smoke") then
                                    v95[descendant] = {
                                        Size = descendant.Size
                                    };
                                elseif descendant:IsA("PointLight") or (descendant:IsA("SpotLight") or descendant:IsA("SurfaceLight")) then
                                    v95[descendant] = {
                                        Range = descendant.Range
                                    };
                                end;
                            end;

                            p94:ScaleTo(1);

                            for i, v in pairs(v95) do
                                local v96 = i;

                                for i2, v2 in pairs(v) do
                                    v96[i2] = v2;
                                end;
                            end;

                            p94:PivotTo(Pivot);
                        end)(v93);
                        local u97 = Cosmic.SceneRig:Clone();
                        u97:PivotTo(CFrame.new(40000, 40000, 40000));
                        u97.Parent = workspace.Thrown;
                        u97.AnimationController:LoadAnimation(CosmicTransformation.FallSequence.Scene):Play(0);
                        task.delay(7, function() -- Line: 696
                            -- upvalues: u97 (copy)
                            u97:Destroy();
                        end);
                        local v98 = { "Cam", "AccurateCam", "SecondCamera" };

                        for _, v in pairs({ Cosmic.Camrig }) do
                            local u99 = v:Clone();
                            u99.Parent = workspace.Thrown;
                            u99:PivotTo(CFrame.new(50000, 500000, 500000));
                            task.delay(10, function() -- Line: 705
                                -- upvalues: u99 (ref)
                                if u99 then
                                    u99:Destroy();
                                end;
                            end);
                            local v100 = CosmicTransformation["1st Sequence"];
                            local FallSequence = CosmicTransformation.FallSequence;

                            for _, v2 in ipairs(v98) do
                                local v101 = v100 and v100:FindFirstChild(v2);

                                if not v101 then
                                    if FallSequence then
                                        v101 = FallSequence:FindFirstChild(v2);
                                    else
                                        v101 = FallSequence;
                                    end;
                                end;

                                if v101 then
                                    u99.AnimationController:LoadAnimation(v101):Play(0);
                                end;
                            end;
                        end;

                        Cosmic.GOD:Destroy();
                        v93.Parent = Cosmic;
                    end;

                    local ids = require(Cosmic.ids);
                    local ContentProvider = game:GetService("ContentProvider");
                    local v102 = {};
                    local u103 = {};

                    for _, v in pairs(ids) do
                        if not v102[v] then
                            v102[v] = true;
                            table.insert(u103, v);
                        end;
                    end;

                    task.spawn(function() -- Line: 732
                        -- upvalues: u103 (copy), ContentProvider (copy)
                        tick();

                        for i = 1, #u103, 25 do
                            local _ = i;
                            local v104 = {};

                            for i2 = i, math.min(i + 25 - 1, #u103) do
                                v104[#v104 + 1] = u103[i2];
                                local _ = i2;
                            end;

                            ContentProvider:PreloadAsync(v104);
                            task.wait();
                        end;
                    end);
                    task.spawn(function() -- Line: 745
                        -- upvalues: plr (ref), u103 (copy)
                        local PlayerGui = plr:WaitForChild("PlayerGui");
                        local v105 = PlayerGui:FindFirstChild("MobileJunk") or PlayerGui:WaitForChild("MobileJunk");
                        local ImageLabel = Instance.new("ImageLabel");
                        ImageLabel.Name = "CosmicImagePreload";
                        ImageLabel.Size = UDim2.new(0, 1, 0, 1);
                        ImageLabel.BackgroundTransparency = 1;
                        ImageLabel.Parent = v105;
                        game.Debris:AddItem(ImageLabel, 15);
                        tick();

                        for i, v in ipairs(u103) do
                            ImageLabel.Image = v;

                            if i % 4 == 0 then
                                task.wait();
                            end;
                        end;
                    end);
                    task.spawn(function() -- Line: 765
                        -- upvalues: u90 (copy), u103 (copy)
                        local Part = Instance.new("Part");
                        Part.Name = "CosmicDecalPreload";
                        Part.Anchored = true;
                        Part.Transparency = 1;
                        Part.CanCollide = false;
                        Part.CanQuery = false;
                        Part.CanTouch = false;
                        Part.Size = Vector3.new(4, 4, 0.1);
                        Part.CFrame = u90.PrimaryPart.CFrame * CFrame.new(0, 7, 0);
                        Part.Parent = workspace.Thrown;
                        game.Debris:AddItem(Part, 15);
                        local Decal = Instance.new("Decal");
                        Decal.Parent = Part;
                        tick();

                        for i, v in ipairs(u103) do
                            Decal.Texture = v;

                            if i % 4 == 0 then
                                task.wait();
                            end;
                        end;
                    end);

                    return CONTINUE;
                end;
            end,

            Morerolloff = function(p106, p107, p108, p109) -- Line: 793, Name: Morerolloff
                -- upvalues: CONTINUE (copy)
                p106.sound.RollOffMaxDistance = p106.maxdistance;
                p106.sound.Parent = workspace;
                p106.sound.Volume = 9;
                game:GetService("TweenService"):Create(p106.sound, TweenInfo.new(2.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Volume = 4
                }):Play();

                return CONTINUE;
            end,

            GodSlayerSlow = function(p110, p111, p112, p113) -- Line: 806, Name: GodSlayerSlow
                -- upvalues: ray (copy), Shared (copy), CONTINUE (copy)
                local v114, v115 = ray({
                    dir = Vector3.new(0, -37.5, 0),
                    orig = p110.Char.PrimaryPart.Position
                });

                if v114 then
                    Shared.repfire({
                        Effect = "Ground Crater",
                        Seed = math.random(1, 2000000000),
                        start = v115 + Vector3.new(0, 0.1, 0),
                        ["end"] = Vector3.new(0, -24, 0),
                        amount = 6,
                        nosound = true,
                        size = 0.3
                    });
                end;

                return CONTINUE;
            end,

            GodSlayerVicUp = function(u116, p117, p118, p119) -- Line: 833, Name: GodSlayerVicUp
                -- upvalues: plr (copy), Shared (copy), CONTINUE (copy)
                local Char = u116.Char;
                local Victim = u116.Victim;
                local Anchor = u116.Anchor;
                local Back = u116.Back;
                local Up = u116.Up;
                local Forward = u116.Forward;

                if not u116.Involved or table.find(u116.Involved, plr.Character) then
                    shared.originallighting();
                end;

                local u120 = {};
                local u121 = {};
                local Destruction = require(game.ReplicatedStorage.Destruction);

                local function lift(p122, p123, p124, p125) -- Line: 849
                    -- upvalues: Destruction (copy), Shared (ref), u116 (copy)
                    local PrimaryPart = p122.PrimaryPart;

                    if not (PrimaryPart and Destruction.RideOf(p122)) then
                        local v126 = game:GetService("TweenService"):Create(PrimaryPart, p123, {
                            CFrame = p124
                        });
                        v126:Play();

                        return v126;
                    end;

                    local CFrameValue = Instance.new("CFrameValue");
                    CFrameValue.Value = PrimaryPart.CFrame;
                    local v127 = game:GetService("TweenService"):Create(CFrameValue, p123, {
                        Value = p124
                    });
                    v127:Play();
                    Shared.repfire({
                        Effect = "Tween Root",
                        KeepRotation = true,
                        Root = PrimaryPart,
                        Given = CFrameValue,
                        CFrame = p124,
                        Time = p123.Time + p125,
                        bind = u116.Hold or u116.bind
                    });

                    return v127;
                end;

                u116.bind:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 872
                    -- upvalues: u121 (copy), u120 (copy)
                    for _, v in pairs(u121) do
                        v:Destroy();
                    end;

                    for _, v in pairs(u120) do
                        v:Pause();
                        v:Destroy();
                    end;
                end);

                if Back then
                    if Victim then
                        Victim:PivotTo(Anchor);
                        local v128 = lift(Victim, TweenInfo.new(1, Enum.EasingStyle.Quad), Anchor * CFrame.new(0, 0, Forward), 0.5);
                        table.insert(u120, v128);
                    elseif Char then
                        Char:PivotTo(Anchor);
                        lift(Char, TweenInfo.new(0.5, Enum.EasingStyle.Sine), Anchor * CFrame.new(0, 0, -Forward), 0.5);
                    end;
                elseif Victim then
                    Victim:PivotTo(Anchor);
                    local v129 = lift(Victim, TweenInfo.new(4.5, Enum.EasingStyle.Exponential), Anchor * CFrame.new(0, Up, 0), 0.5);
                    table.insert(u120, v129);
                elseif Char then
                    Char:PivotTo(Anchor);
                    local v130 = lift(Char, TweenInfo.new(3.5, Enum.EasingStyle.Exponential), u116.CFrame, 0.5);
                    table.insert(u120, v130);
                    local CFrameValue = Instance.new("CFrameValue");
                    table.insert(u121, CFrameValue);
                    CFrameValue.Value = u116.CFrame;
                    local v131, v132 = Destruction.RideOf(Char);

                    if v131 and v132 then
                        CFrameValue:SetAttribute("RideLocal", v132:ToObjectSpace(u116.CFrame));
                    end;

                    CFrameValue.Parent = Char;
                    CFrameValue.Name = "NewUp";
                    game.Debris:AddItem(CFrameValue, 7);
                end;

                return CONTINUE;
            end,

            GodSlayerCam = function(u133, p134, p135, p136) -- Line: 920, Name: GodSlayerCam
                -- upvalues: CONTINUE (copy)
                local Char = u133.Char;
                local Victim = u133.Victim;
                local PrimaryPart = Char.PrimaryPart;
                local u137 = CFrame.new(0, -1.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1):Inverse();
                local _, u138, _, u139 = shared.CutsceneEvent({
                    Anim = 123096450034447,
                    ActualPart = "Cam",
                    EnableShakeAfter = 0.3,
                    smooth = true,
                    NoLerp = true,
                    SpecificStart = 163,
                    smoothin = true,
                    Time = true,
                    Char = Char,
                    Offset = u137,
                    SpoofedCFrame = PrimaryPart.CFrame,
                    Fov = game.ReplicatedStorage.Resources.GodSlayer3,
                    SpecificRig = game.ReplicatedStorage.Resources.monsterfourth,
                    TimePosition = workspace:GetServerTimeNow() - u133.st
                });
                local u140 = nil;
                u140 = u139:GetMarkerReachedSignal("pause"):Connect(function() -- Line: 947
                    -- upvalues: u140 (ref)
                    game.Players.LocalPlayer.Character:SetAttribute("PausedCutscene", true);
                    u140:Disconnect();
                    u140 = nil;
                end);
                task.delay(4, function() -- Line: 954
                    -- upvalues: u140 (ref)
                    if u140 then
                        u140:Disconnect();
                    end;
                end);
                local u141 = false;
                local NumberValue = Instance.new("NumberValue");
                NumberValue.Value = 1;
                game.Debris:AddItem(NumberValue, 10);
                local ObjectValue = Instance.new("ObjectValue");
                ObjectValue.Value = u138;
                ObjectValue.Name = "CamRig";
                ObjectValue.Parent = Char;
                game.Debris:AddItem(ObjectValue, 15);
                local u142 = {};
                local u143 = nil;
                u143 = u133.bind:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 975
                    -- upvalues: u133 (copy), u142 (copy), NumberValue (copy), u138 (copy), ObjectValue (copy), u143 (ref)
                    if not u133.bind.Parent then
                        task.delay(1.5, function() -- Line: 978
                            shared.originallighting();
                        end);

                        for _, v in pairs(u142) do
                            v:Destroy();
                        end;

                        game.Players.LocalPlayer.Character:SetAttribute("PausedCutscene", nil);

                        if NumberValue.Parent then
                            NumberValue:Destroy();
                        end;

                        if u138.Parent then
                            u138:Destroy();
                        end;

                        if ObjectValue.Parent then
                            ObjectValue:Destroy();
                        end;

                        return u143:Disconnect();
                    end;
                end);
                task.spawn(function() -- Line: 1007
                    -- upvalues: u138 (copy), u133 (copy), NumberValue (copy), ObjectValue (copy), Char (copy), u141 (ref), PrimaryPart (copy), u137 (copy)
                    local v144 = tick();
                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local v145 = nil;
                    local v146 = nil;

                    while tick() - v144 < 18 and u138.Parent do
                        if not u133.bind.Parent then
                            if NumberValue.Parent then
                                NumberValue:Destroy();
                            end;

                            if u138.Parent then
                                u138:Destroy();
                            end;

                            if ObjectValue.Parent then
                                ObjectValue:Destroy();

                                return;
                            end;

                            break;
                        end;

                        local v147, v148 = Destruction.RideOf(Char);

                        if v147 and (v148 and (v145 and v146 == v147)) then
                            u138:PivotTo(v148 * v145:Inverse() * u138:GetPivot());
                        end;

                        if not u141 then
                            u138:PivotTo(u138:GetPivot():lerp(PrimaryPart.CFrame * u137, NumberValue.Value));
                        end;

                        game:GetService("RunService").RenderStepped:Wait();
                        v146 = v147;
                        v145 = v148;
                    end;
                end);
                task.delay(1.25, function() -- Line: 1039
                    -- upvalues: u133 (copy), u139 (copy), u141 (ref), Char (copy), u138 (copy), u137 (copy), Victim (copy), NumberValue (copy)
                    if not u133.bind.Parent then
                        return;
                    end;

                    task.wait(4);

                    if not u133.bind.Parent then
                        return;
                    end;

                    u139.TimePosition = 5;
                    u141 = true;
                    local NewUp = Char:FindFirstChild("NewUp");

                    if NewUp then
                        if not u133.bind.Parent then
                            return;
                        end;

                        local Value = NewUp.Value;
                        local Attribute = NewUp:GetAttribute("RideLocal");
                        local v149, v150 = require(game.ReplicatedStorage.Destruction).RideOf(Char);

                        if typeof(Attribute) == "CFrame" and (v149 and v150) then
                            Value = v150 * Attribute;
                        end;

                        u138:PivotTo(Value * u137);
                        task.spawn(function() -- Line: 1072
                            -- upvalues: Char (ref), Victim (ref), u138 (ref), u133 (ref)
                            shared.repfire({
                                Effect = "JustMod",
                                Mod = "GodAdditions",
                                Event = "CamEvent",
                                Char = Char,
                                Victim = Victim,
                                Cam = u138,
                                bind = u133.bind
                            });
                        end);
                        task.spawn(function() -- Line: 1084
                            -- upvalues: Char (ref), u138 (ref), u133 (ref)
                            shared.repfire({
                                Effect = "JustMod",
                                Mod = "GodAdditions",
                                Event = "AuraEvent",
                                Char = Char,
                                Cam = u138,
                                bind = u133.bind
                            });
                        end);
                    end;

                    task.wait(2);

                    if not u133.bind.Parent then
                        return;
                    end;

                    NumberValue.Value = 0;
                    u141 = nil;
                    game:GetService("TweenService"):Create(NumberValue, TweenInfo.new(5, Enum.EasingStyle.Sine), {
                        Value = 1
                    }):Play();
                end);

                if not u133.bind.Parent then
                    return;
                end;

                local ScreenGui = Instance.new("ScreenGui");
                table.insert(u142, ScreenGui);
                ScreenGui.IgnoreGuiInset = true;
                local Frame = Instance.new("Frame");
                Frame.Parent = ScreenGui;
                Frame.Size = UDim2.new(1, 0, 1, 0);
                Frame.BackgroundColor3 = Color3.new(0, 0, 0);
                Frame.BackgroundTransparency = 1;
                ScreenGui.Parent = game.Players.LocalPlayer.PlayerGui;
                game.Debris:AddItem(ScreenGui, 7);
                task.wait(1.2);

                if not u133.bind.Parent then
                    return;
                end;

                game:GetService("TweenService"):Create(Frame, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                    BackgroundTransparency = 0
                }):Play();
                task.wait(0.2);

                if not u133.bind.Parent then
                    return;
                end;

                task.spawn(function() -- Line: 1143
                    -- upvalues: u133 (copy), Frame (copy), u142 (copy), Char (copy), Victim (copy)
                    task.wait(0.1);

                    if not u133.bind.Parent then
                        return;
                    end;

                    local CurrentCamera = game.Workspace.CurrentCamera;
                    Frame.BackgroundTransparency = 1;
                    local v151 = game.ReplicatedStorage.Resources.Sphere1:Clone();
                    table.insert(u142, v151);
                    v151.Parent = game.Workspace.Thrown;
                    game.Debris:AddItem(v151, 10);
                    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
                    table.insert(u142, ColorCorrectionEffect);
                    ColorCorrectionEffect.Brightness = -0.02;
                    ColorCorrectionEffect.Contrast = 0.15;
                    ColorCorrectionEffect.Saturation = 0.1;
                    ColorCorrectionEffect.Parent = game.Lighting;
                    ColorCorrectionEffect.Name = "GodCC";
                    game.Debris:AddItem(ColorCorrectionEffect, 20);
                    local ObjectValue2 = Instance.new("ObjectValue");
                    table.insert(u142, ObjectValue2);
                    ObjectValue2.Value = v151;
                    ObjectValue2.Name = "Sphere";
                    ObjectValue2.Parent = Char;
                    game.Debris:AddItem(ObjectValue2, 6);
                    task.delay(0.1, function() -- Line: 1177
                        -- upvalues: u133 (ref), Char (ref), Victim (ref)
                        if not u133.bind.Parent then
                            return;
                        end;

                        shared.repfire({
                            Effect = "JustMod",
                            Mod = "GodAdditions",
                            Event = "StarEvent",
                            Char = Char,
                            Victim = Victim,
                            bind = u133.bind
                        });
                    end);
                    local v152 = tick();

                    while tick() - v152 < 1 and u133.bind.Parent do
                        CurrentCamera.CFrame = CFrame.new(0, 10000, 0);
                        v151:PivotTo(CurrentCamera.CFrame * v151:GetAttribute("Offset"):Inverse());
                        game:GetService("RunService").RenderStepped:Wait();
                    end;
                end);
                task.wait(4);

                if not u133.bind.Parent then
                    return;
                end;

                game.Players.LocalPlayer.Character:SetAttribute("PausedCutscene", nil);
                Frame.BackgroundTransparency = 0;
                task.delay(3.4, function() -- Line: 1214
                end);

                if u133.bind.Parent then
                    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
                    game.Debris:AddItem(ColorCorrectionEffect, 4);
                    table.insert(u142, ColorCorrectionEffect);
                    ColorCorrectionEffect.Parent = game.Lighting;
                    ColorCorrectionEffect.Brightness = 1;
                    game:GetService("TweenService"):Create(ColorCorrectionEffect, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                        Brightness = 0
                    }):Play();
                    game:GetService("TweenService"):Create(Frame, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        BackgroundTransparency = 1
                    }):Play();

                    return CONTINUE;
                end;
            end,

            RipChargeCam = function(p153, p154, p155, p156) -- Line: 1258, Name: RipChargeCam
                -- upvalues: Shared (copy), CONTINUE (copy)
                local Char = p153.Char;
                local PrimaryPart = Char.PrimaryPart;
                shared.CutsceneEvent({
                    Anim = 106633427611258,
                    ActualPart = "camera",
                    EnableShakeAfter = 0.3,
                    smooth = true,
                    smoothin = true,
                    NoLerp = true,
                    Char = Char,
                    Offset = CFrame.new(0, -3, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1),
                    From = PrimaryPart,
                    SpecificRig = game.ReplicatedStorage.Resources.ripcam
                });
                task.delay(1, function() -- Line: 1290
                    -- upvalues: Shared (ref)
                    Shared.repfire({
                        Effect = "Camshake",
                        Intensity = 0.3
                    });
                end);

                return CONTINUE;
            end,

            RipChargeCamHit = function(p157, p158, p159, p160) -- Line: 1306, Name: RipChargeCamHit
                -- upvalues: Shared (copy), CONTINUE (copy)
                local Char = p157.Char;
                local PrimaryPart = Char.PrimaryPart;
                shared.CutsceneEvent({
                    Anim = 104567343370253,
                    ActualPart = "camera",
                    TweenFovBack = 0.25,
                    EnableShakeAfter = 0.3,
                    smoothin = true,
                    smoothinTime = 0.2,
                    smooth = true,
                    Char = Char,
                    Offset = CFrame.new(0, -3, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1),
                    From = PrimaryPart,
                    SpecificRig = game.ReplicatedStorage.Resources.ripcam,
                    Fov = game.ReplicatedStorage.Emotes.VFX.Fovs.RipEnd
                });
                task.delay(0.315, function() -- Line: 1332
                    -- upvalues: Shared (ref)
                    Shared.repfire({
                        Effect = "Camshake",
                        Last = 2,
                        Intensity = 1
                    });
                end);

                return CONTINUE;
            end,

            RipperWhiffLand = function(p161, p162, p163, p164) -- Line: 1345, Name: RipperWhiffLand
                -- upvalues: Shared (copy), CONTINUE (copy)
                local PrimaryPart = p161.Char.PrimaryPart;
                local v165 = PrimaryPart.Position + PrimaryPart.CFrame.lookVector * 1;
                Shared.repfire({
                    Effect = "Ground Crater",
                    Seed = math.random(1, 2000000000),
                    start = v165,
                    ["end"] = Vector3.new(0, -24, 0),
                    amount = 4,
                    size = Random.new():NextNumber(0.185, 0.225),
                    sizemult = 0.94,
                    nosound = true
                });
                Shared.repfire({
                    Effect = "Ground Crater",
                    Seed = math.random(1, 2000000000),
                    start = v165,
                    ["end"] = Vector3.new(0, -24, 0),
                    amount = 6,
                    size = 0.8,
                    sizemult = 1.25,
                    nosound = true
                });

                return CONTINUE;
            end,

            RipperWhiffSlam = function(p166, p167, p168, p169) -- Line: 1377, Name: RipperWhiffSlam
                -- upvalues: Shared (copy), CONTINUE (copy)
                local PrimaryPart = p166.Char.PrimaryPart;
                local v170 = PrimaryPart.Position + PrimaryPart.CFrame.lookVector * 5;
                Shared.repfire({
                    Effect = "Ground Crater",
                    Seed = math.random(1, 2000000000),
                    start = v170,
                    ["end"] = Vector3.new(0, -24, 0),
                    amount = 2,
                    size = Random.new():NextNumber(0.3, 0.065),
                    sizemult = 0.34,
                    nosound = true
                });
                Shared.repfire({
                    Effect = "Ground Crater",
                    Seed = math.random(1, 2000000000),
                    start = v170,
                    ["end"] = Vector3.new(0, -24, 0),
                    amount = 4,
                    size = 0.6,
                    sizemult = 0.45,
                    nosound = true
                });

                return CONTINUE;
            end,

            Ult1PreTP = function(p171, p172, p173, p174) -- Line: 1409, Name: Ult1PreTP
                -- upvalues: CONTINUE (copy)
                local Char = p171.Char;
                local u175;

                if Char then
                    u175 = Char:FindFirstChild("Ult1Bind");
                else
                    u175 = Char;
                end;

                if not u175 then
                    return CONTINUE;
                end;

                local u176 = nil;
                (function(p177, p178) -- Line: 1418, Name: TP
                    -- upvalues: Char (copy), u175 (copy), u176 (ref)
                    for i = 1, 4 do
                        if Char:FindFirstChild("RestoreVisibility") or not u175.Parent then
                            return;
                        end;

                        local v179 = i;
                        local v180 = {};
                        local v181 = {};

                        for _, descendant in pairs(p177:GetDescendants()) do
                            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                v180[descendant] = descendant:GetAttribute("HiddenTransparency") or descendant.Transparency;
                                descendant.Transparency = 1;
                                descendant:SetAttribute("restore", true);
                            end;

                            if descendant:IsA("ParticleEmitter") then
                                v181[descendant] = descendant.Enabled;
                                descendant.Enabled = false;
                            end;
                        end;

                        if not u176 then
                            u176 = v180;
                        end;

                        if v179 < 4 then
                            task.wait(0.0425);
                        end;

                        if Char:FindFirstChild("RestoreVisibility") or not u175.Parent then
                            return;
                        end;

                        if v179 ~= 4 then
                            for i2, v in pairs(v181) do
                                i2.Enabled = v;
                            end;

                            for _, descendant in pairs(p177:GetDescendants()) do
                                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                    descendant.Transparency = v180[descendant];
                                end;
                            end;
                        end;

                        task.wait(0.05);
                    end;
                end)(Char);
                local u182 = false;

                local function restore() -- Line: 1465
                    -- upvalues: u182 (ref), u176 (ref)
                    if u182 then
                        return;
                    end;

                    u182 = true;

                    for i, v in pairs(u176) do
                        if i.Parent then
                            i.Transparency = v;
                        end;
                    end;
                end;

                local u183 = nil;
                u183 = Char.ChildAdded:Connect(function(p184) -- Line: 1476
                    -- upvalues: u182 (ref), u176 (ref), u183 (ref)
                    if p184.Name == "RestoreVisibility" then
                        if not u182 then
                            u182 = true;

                            for i, v in pairs(u176) do
                                if i.Parent then
                                    i.Transparency = v;
                                end;
                            end;
                        end;

                        u183:Disconnect();
                    end;
                end);

                if (Char:FindFirstChild("RestoreVisibility") or not u175.Parent) and (u176 and not u182) then
                    u182 = true;

                    for i, v in pairs(u176) do
                        if i.Parent then
                            i.Transparency = v;
                        end;
                    end;
                end;

                task.delay(2, function() -- Line: 1485
                    -- upvalues: u183 (ref)
                    if u183 then
                        u183:Disconnect();
                    end;
                end);

                return CONTINUE;
            end,

            ChangeTransparency = function(p185, p186, p187, p188) -- Line: 1494, Name: ChangeTransparency
                -- upvalues: restorations (copy), CONTINUE (copy)
                local char = p185.char;

                if char then
                    local v189 = restorations[char];

                    if p185.transparency == 1 then
                        if not v189 then
                            local v190 = {};
                            restorations[char] = v190;

                            for _, descendant in pairs(char:GetDescendants()) do
                                if descendant:IsA("BasePart") or descendant:IsA("Decal") and not descendant.Parent:IsA("Accessory") then
                                    if descendant:IsA("BasePart") then
                                        descendant.CollisionGroup = "nocol";
                                    end;

                                    local v191 = {};
                                    local v192;

                                    if descendant.Transparency < 1 then
                                        v192 = descendant.Transparency or nil;
                                    else
                                        v192 = nil;
                                    end;

                                    v191[1], v191[2] = descendant, v192;
                                    table.insert(v190, v191);
                                    descendant.Transparency = 1;
                                end;
                            end;
                        end;
                    elseif v189 then
                        restorations[char] = nil;

                        for _, v in pairs(v189) do
                            if v[1]:IsA("BasePart") then
                                v[1].CollisionGroup = "playercol";
                            end;

                            if v[2] then
                                v[1].Transparency = v[2];
                            end;
                        end;
                    end;
                end;

                return CONTINUE;
            end,

            Specialknockback = function(p193, p194, p195, p196) -- Line: 1530, Name: Specialknockback
                -- upvalues: CONTINUE (copy)
                local PrimaryPart = p193.hit.PrimaryPart;

                if PrimaryPart then
                    for _, child in PrimaryPart:GetChildren() do
                        if child:IsA("BodyMover") then
                            child:Destroy();
                        end;
                    end;

                    local BodyVelocity = Instance.new("BodyVelocity");
                    BodyVelocity.Velocity = p193.velocity;
                    BodyVelocity.MaxForce = p193.maxforce or Vector3.new(60000, 60000, 60000);
                    BodyVelocity.Parent = PrimaryPart;

                    if p193.power then
                        BodyVelocity.P = p193.power;
                    end;

                    if p193.tween then
                        game:GetService("TweenService"):Create(BodyVelocity, TweenInfo.new(p193.tween, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            velocity = Vector3.new(0, 0, 0)
                        }):Play();
                    end;

                    task.delay(p193.lifetime or 0.2, function() -- Line: 1560
                        -- upvalues: BodyVelocity (copy)
                        if BodyVelocity then
                            BodyVelocity:Destroy();
                        end;
                    end);
                end;

                return CONTINUE;
            end,

            Replicateimages = function(p197, p198, p199, p200) -- Line: 1571, Name: Replicateimages
                -- upvalues: cs (copy), plr (copy), smartEmit (copy), CONTINUE (copy)
                local char = p197.char;
                local u201 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://125939352094096" then
                        u201 = v;
                        break;
                    end;
                end;

                if u201 then
                    local u202 = false;
                    local u203 = {};

                    local function transp(p204, u205, p206) -- Line: 1587
                        -- upvalues: u203 (copy), char (copy)
                        local u207 = {};
                        local u208 = 0;

                        if #u203 > 0 and u205 == 0 then
                            for i, v in pairs(u203) do
                                i.Enabled = v;
                            end;
                        end;

                        for _, descendant in ipairs((p206 or char):GetDescendants()) do
                            if descendant:IsA("BasePart") and (descendant.Name ~= "HumanoidRootPart" and (descendant.Transparency < 1 and not descendant.Name:find("Hitbox"))) then
                                u208 = u208 + 1;
                                u207[u208] = descendant;
                            end;

                            if descendant:IsA("Particle") then
                                u203[descendant] = descendant.Enabled;
                                descendant.Enabled = false;
                            end;
                        end;

                        local u209 = p204 / 6;
                        task.spawn(function() -- Line: 1614
                            -- upvalues: u209 (copy), u205 (copy), u208 (ref), u207 (copy)
                            for i = 1, 6 do
                                task.wait(u209);
                                local v210 = i * 0.16666666666666666;
                                local v211 = u205 == 1 and v210 and v210 or 1 - v210;
                                local _ = i;

                                for i2 = 1, u208 do
                                    local v212 = u207[i2];
                                    local v213;

                                    if v212 and v212.Parent then
                                        v212.LocalTransparencyModifier = v211;
                                        v213 = i2;
                                    else
                                        v213 = i2;
                                    end;
                                end;
                            end;
                        end);
                    end;

                    local u214 = nil;
                    local u215 = nil;

                    local function otherclen(p216, p217) -- Line: 1633
                        -- upvalues: u214 (ref), cs (ref), plr (ref), u215 (ref), u201 (ref), char (copy), transp (copy)
                        if p217 == 1 then
                            task.wait(0.035);
                        end;

                        local u218;

                        if u214 then
                            u218 = u214:Clone();
                            task.delay(2, function() -- Line: 1643
                                -- upvalues: u218 (ref)
                                if u218 then
                                    u218:Destroy();
                                end;
                            end);
                        else
                            u218 = game.ReplicatedStorage.Resources.NinjaUlt.Clone_Rig:Clone();
                            u218.Name = "Afterimage_Clone";
                            task.delay(2, function() -- Line: 1654
                                -- upvalues: u218 (ref)
                                if u218 then
                                    u218:Destroy();
                                end;
                            end);
                            local v219 = game.ReplicatedStorage.Resources.BladeKatana:Clone();
                            v219.Name = "#KATANAWEAPON";
                            v219.Parent = u218;
                            cs:AddTag(v219, "WeaponModel" .. plr.Name);
                            local v220 = game.ReplicatedStorage.Resources.BladeSheathe:Clone();
                            local Motor6D = Instance.new("Motor6D");
                            Motor6D.Part0 = u218.Torso;
                            Motor6D.Part1 = v220.Main;
                            Motor6D.C0 = CFrame.new(
                                -1.01858521,
                                -1.38519287,
                                1.17900085,
                                -1.89991653e-7,
                                0.0000277756626,
                                1,
                                1,
                                4.09797742e-8,
                                1.89990516e-7,
                                -4.09744949e-8,
                                1,
                                -0.0000277756626
                            );
                            Motor6D.Parent = Motor6D.Part0;
                            v220.Parent = u218;
                            local WeaponHold = u218["Right Arm"]:FindFirstChild("WeaponHold");
                            WeaponHold.C0 = CFrame.new(
                                0.00293731689,
                                -1.02682793,
                                -0.0126781464,
                                -2.55794382e-13,
                                1.87752119e-6,
                                1,
                                -1,
                                1.27903195e-13,
                                -2.55794572e-13,
                                -1.27903642e-13,
                                -1,
                                1.87752073e-6
                            );
                            WeaponHold.C1 = CFrame.new();
                            WeaponHold.Part0 = WeaponHold.Parent;
                            WeaponHold.Part1 = v219.WeaponHold;

                            for _, descendant in pairs(u218:GetDescendants()) do
                                if descendant:IsA("Decal") or (descendant:IsA("Shirt") or (descendant:IsA("Pants") or descendant:IsA("Accessory"))) then
                                    descendant:Destroy();
                                end;

                                if descendant:IsA("BasePart") then
                                    descendant.Color = Color3.fromRGB(0, 0, 0);
                                    descendant.Anchored = false;
                                    descendant.CanCollide = false;
                                    descendant.CollisionGroup = "untouchable";

                                    if descendant.Name ~= "HumanoidRootPart" and descendant.Transparency == 0 then
                                        descendant.Transparency = 0.35;
                                    end;
                                end;
                            end;

                            u214 = u218;
                        end;

                        u218.Name = "Afterimage_Clone";
                        u218.Parent = workspace.Thrown;
                        local Animation = Instance.new("Animation");
                        Animation.AnimationId = u215 or u201.Animation.AnimationId;
                        u215 = Animation.AnimationId;
                        local v221 = u218.Humanoid.Animator:LoadAnimation(Animation);
                        v221:Play(0);
                        v221.TimePosition = u201.TimePosition;
                        v221:AdjustSpeed(0);
                        u218.PrimaryPart = u218:FindFirstChild("Torso");
                        u218.PrimaryPart.Anchored = true;
                        u218:PivotTo(p216 or char.Torso.CFrame);
                        local Pivot = char:GetPivot();
                        local Position = u218:GetPivot().Position;
                        u218:PivotTo(CFrame.new(Position) * Pivot.Rotation);
                        transp(p216 and 0.125 or 0.2, 1, u218);
                    end;

                    local RaycastParams_new_ret = RaycastParams.new();
                    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                    RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };

                    local function funcfire(p222) -- Line: 1728
                        -- upvalues: char (copy), RaycastParams_new_ret (copy), otherclen (copy), smartEmit (ref)
                        local _ = p222 == 1;
                        local v223 = -Random.new():NextNumber(1.25, 2.5);
                        local v224;

                        if p222 == 2 then
                            v223 = -9;
                            v224 = -3;
                        else
                            v224 = 0;
                        end;

                        if p222 == 3 then
                            v223 = 10;
                            v224 = -2;
                        end;

                        if p222 == 4 then
                            v223 = 0;
                            v224 = 3;
                        end;

                        local v225 = game.ReplicatedStorage.Resources.FlashStep:Clone();
                        v225.CFrame = char.PrimaryPart.CFrame * CFrame.new(v223, 0, v224);
                        v225.Parent = workspace.Thrown;
                        game.Debris:AddItem(v225, 3);
                        local v226 = workspace:Raycast(char.PrimaryPart.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);

                        if p222 ~= 4 then
                            otherclen(v225.CFrame, p222);
                        end;

                        if p222 % 2 == 0 then
                            shared.sfx({
                                SoundId = "rbxassetid://18511552404",
                                Volume = 1,
                                RollOffMaxDistance = 155,
                                PlaybackSpeed = 1.265,
                                Parent = char.PrimaryPart
                            }):Play();
                        else
                            shared.sfx({
                                SoundId = "rbxassetid://18511594630",
                                Volume = 1,
                                RollOffMaxDistance = 155,
                                PlaybackSpeed = 1.265,
                                Parent = char.PrimaryPart
                            }):Play();
                        end;

                        for _, descendant in pairs(v225:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                if tostring(descendant) == "smoke" and v226 then
                                    descendant.Color = ColorSequence.new(v226.Instance.Color);
                                end;

                                smartEmit(descendant, descendant:GetAttribute("EmitCount") / 1.5);
                            end;
                        end;

                        if char == game.Players.LocalPlayer.Character then
                            shared.repfire({
                                Effect = "Camshake",
                                Intensity = 1 + p222 / 8
                            });
                        end;
                    end;

                    local u227 = nil;
                    u201.Stopped:Once(function() -- Line: 1801
                        -- upvalues: u202 (ref), u227 (ref), transp (copy)
                        if u202 then
                            return;
                        end;

                        u202 = true;

                        if u227 and u227.Parent then
                            u227:Destroy();
                        end;

                        transp(0, 0);
                    end);
                    u201:GetMarkerReachedSignal("return"):Once(function() -- Line: 1812
                        -- upvalues: u202 (ref), funcfire (copy), transp (copy)
                        if u202 then
                            return;
                        end;

                        task.wait(0.01);
                        u202 = true;
                        funcfire(4);
                        transp(0.08, 0);
                    end);
                    u201:GetMarkerReachedSignal("step"):Once(function() -- Line: 1825
                        -- upvalues: u202 (ref), transp (copy), char (copy), u227 (ref), funcfire (copy)
                        if u202 then
                            return;
                        end;

                        transp(0.0135, 1);
                        local v228 = char:FindFirstChild("#KATANAWEAPON");

                        for _, v in ipairs(v228 and v228:GetDescendants() or {}) do
                            if v:IsA("ParticleEmitter") then
                                v:Clear();
                            end;
                        end;

                        if char == game.Players.LocalPlayer.Character then
                            u227 = Instance.new("Vector3Value");
                            u227.Name = "cameraoffsetadjustment";
                            u227.Parent = char;
                            game.Debris:AddItem(u227, 2);
                            task.delay(0.01, function() -- Line: 1848
                                -- upvalues: u202 (ref), u227 (ref)
                                if u202 then
                                    return;
                                end;

                                local function twen(p229, p230) -- Line: 1852
                                    -- upvalues: u227 (ref)
                                    game:GetService("TweenService"):Create(u227, TweenInfo.new(p230 and 0.065 or 0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Value = Vector3.new(p229, 0, 0)
                                    }):Play();
                                end;

                                if u202 then
                                    return;
                                end;

                                twen(-19, true);
                                task.wait(0.08);

                                if u202 then
                                    return;
                                end;

                                twen(22);
                                wait(0.115);

                                if u202 then
                                    return;
                                end;

                                twen(0);
                                wait(0.05);

                                if u202 then
                                    return;
                                end;

                                u227:Destroy();
                            end);
                        end;

                        if u202 then
                            return;
                        end;

                        funcfire(1);
                        task.wait(0.06);

                        if u202 then
                            return;
                        end;

                        funcfire(2);
                        task.wait(0.08);

                        if u202 then
                            return;
                        end;

                        funcfire(3);
                        task.wait(0.1);
                    end);
                end;

                return CONTINUE;
            end,

            Replicatecollisions = function(p231, p232, p233, p234) -- Line: 1895, Name: Replicatecollisions
                -- upvalues: CONTINUE (copy)
                for _, v in pairs(p231.data) do
                    if v.part and v.part:IsA("BasePart") then
                        v.part.CollisionGroup = v.collgroup;
                        v.part.CanCollide = v.collide;
                    end;
                end;

                return CONTINUE;
            end,

            Bruhhaveto = function(p235, p236, p237, p238) -- Line: 1909, Name: Bruhhaveto
                -- upvalues: CONTINUE (copy)
                local item = p235.item;
                local u239 = nil;

                for _, v in pairs(p235.char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://76676838298555" then
                        u239 = v;
                    end;
                end;

                local u240 = false;
                task.delay(0.74, function() -- Line: 1921
                    -- upvalues: u240 (ref)
                    u240 = true;
                end);

                if u239 then
                    u239:GetMarkerReachedSignal("start"):Once(function() -- Line: 1926
                        -- upvalues: u239 (ref), u240 (ref), item (copy)
                        spawn(function() -- Line: 1928
                            -- upvalues: u239 (ref), u240 (ref), item (ref)
                            local v241 = tick();
                            local v242 = 0.06;

                            while task.wait(v242) and (tick() - v241 < 1 and (u239 and (not u239 or u239.IsPlaying))) and not u240 do
                                local v243 = (tick() - v241 <= 0.15 or tick() - v241 >= 0.5) and 0.045 or 0.0515;
                                v242 = tick() - v241 >= 0.6 and 0.0425 or v243;
                                item.Name = math.random(1, 2000000000);
                            end;
                        end);
                    end);
                end;

                return CONTINUE;
            end,

            ElectricM1s = function(p244, p245, p246, p247) -- Line: 1957, Name: ElectricM1s
                -- upvalues: rng (copy), CONTINUE (copy)
                local PrimaryPart = p244.Victim.PrimaryPart;
                local Color3_fromRGB_ret = Color3.fromRGB(255, 216, 61);
                local Color3_fromRGB_ret2 = Color3.fromRGB(25, 148, 255);
                local ColorSequence_new_ret = ColorSequence.new(Color3_fromRGB_ret, Color3_fromRGB_ret2);
                local LightningModuleV2 = require(game.ReplicatedStorage.Resources.LightningModuleV2);

                local function trackFor(p248, p249) -- Line: 1966
                end;

                (function() -- Line: 1978, Name: staticAura
                    -- upvalues: rng (ref), PrimaryPart (copy), LightningModuleV2 (copy), ColorSequence_new_ret (copy)
                    local u250 = {};

                    local function makeAttachment(p251, p252) -- Line: 1981
                        return {
                            WorldPosition = p251,
                            WorldAxis = p252 or Vector3.new(0, 1, 0)
                        };
                    end;

                    local function spawnArc() -- Line: 1988
                        -- upvalues: rng (ref), PrimaryPart (ref), LightningModuleV2 (ref), ColorSequence_new_ret (ref), u250 (copy)
                        local v253 = rng:NextUnitVector() * rng:NextNumber(3, 5);
                        local v254 = rng:NextNumber(-2, 2);
                        local v255 = v253 + Vector3.new(0, v254, 1);
                        local v256 = rng:NextUnitVector() * rng:NextNumber(3, 5);
                        local v257 = rng:NextNumber(-2, 2);
                        local v258 = v256 + Vector3.new(0, v257, 1);
                        local v259, v260 = PrimaryPart.CFrame:PointToWorldSpace(v255);
                        local v261 = {
                            WorldPosition = v259,
                            WorldAxis = v260 or Vector3.new(0, 1, 0)
                        };
                        local v262, v263 = PrimaryPart.CFrame:PointToWorldSpace(v258);
                        local v264 = {
                            WorldPosition = v262,
                            WorldAxis = v263 or Vector3.new(0, 1, 0)
                        };
                        local v265 = LightningModuleV2.new(v261, v264, 8);
                        v265.Thickness = Random.new():NextNumber(0.35, 0.5);
                        local v266 = Random.new():NextNumber(0.5, 0.75);
                        local v267 = Random.new():NextNumber(0.8, 1.45);
                        v265.MinRadius = v266;
                        v265.MaxRadius = v267;
                        v265.AnimationSpeed = Random.new():NextNumber(0, 3);
                        v265.PulseSpeed = rng:NextNumber(6.5, 7.5);
                        v265.PulseLength = 1;
                        v265.FadeLength = 0.6;
                        v265.ContractFrom = 1.1;
                        v265.Color = ColorSequence_new_ret;
                        v265.ColorOffsetSpeed = 1;
                        u250[#u250 + 1] = {
                            attach = v261,
                            offset = v255
                        };
                        u250[#u250 + 1] = {
                            attach = v264,
                            offset = v258
                        };
                    end;

                    for i = 1, math.random(1, 3) do
                        spawnArc();
                        local _ = i;
                    end;

                    task.spawn(function() -- Line: 2014
                        -- upvalues: PrimaryPart (ref), spawnArc (copy)
                        for i = 1, math.random(1, 2) do
                            local v268;

                            if PrimaryPart.Parent then
                                spawnArc();
                                v268 = i;
                            else
                                v268 = i;
                            end;
                        end;
                    end);
                end)();

                return CONTINUE;
            end,

            Adsjddsd = function(p269, p270, p271, p272) -- Line: 2033, Name: Adsjddsd
                -- upvalues: CONTINUE (copy)
                for _, v in pairs(p269.tbl) do
                    v.RollOffMaxDistance = 2;
                end;

                return CONTINUE;
            end,

            LineWork = function(u273, p274, p275, p276) -- Line: 2043, Name: LineWork
                -- upvalues: TS (copy), CONTINUE (copy)
                local u277 = {
                    Color3.fromRGB(167, 94, 155),
                    Color3.fromRGB(255, 152, 220),
                    Color3.fromRGB(255, 152, 220),
                    Color3.fromRGB(255, 89, 89),
                    Color3.fromRGB(13, 105, 172),
                    Color3.fromRGB(255, 102, 204),
                    Color3.fromRGB(150, 85, 85),
                    Color3.fromRGB(170, 170, 255),
                    Color3.fromRGB(85, 85, 255)
                };

                local function createLine() -- Line: 2057
                    -- upvalues: u273 (copy), u277 (copy), TS (ref)
                    local v278 = u273.Position.CFrame * CFrame.new(math.random(-750, 750) / 10, math.random(-750, 750) / 10, 300);
                    local v279 = math.random(50, 250) / 100;
                    local v280 = math.random(750, 3500) / 10;
                    local v281 = game.ReplicatedStorage.Resources:FindFirstChild("Line"):Clone();
                    v281.Color = u277[math.random(1, #u277)];
                    v281.CFrame = v278;
                    v281.Size = Vector3.new(v279, v279, v280);
                    v281.Parent = workspace.Thrown;
                    game.Debris:AddItem(v281, 0.175);
                    TS:Create(v281, TweenInfo.new(0.175), {
                        CFrame = v281.CFrame * CFrame.new(0, 0, -500)
                    }):Play();
                end;

                return CONTINUE;
            end,

            VariantSetup = function(u282, p283, p284, p285) -- Line: 2082, Name: VariantSetup
                -- upvalues: smartEmit (copy), CONTINUE (copy)
                local Char = u282.Char;
                local Enemy = u282.Enemy;
                local TimePosition = u282.TimePosition;
                local u286 = game.Players.LocalPlayer.Character == Char and true or game.Players.LocalPlayer.Character == Enemy;
                local u287 = nil;
                local u288 = {};
                local Variants = game.ReplicatedStorage.Resources.Variants;
                local APIUtils = require(game.ReplicatedStorage.Resources.APIUtils);
                local VFXCoreEmitter = require(game.ReplicatedStorage.Resources.VFXCoreEmitter);
                local u289 = game.ReplicatedStorage.Resources:WaitForChild("TESTSUPERTEST2 MeshEmitter"):Clone();
                u289.Parent = workspace.Thrown;
                table.insert(u288, u289);
                local u290 = VFXCoreEmitter.new(u289);

                local function Stop() -- Line: 2106
                    -- upvalues: u287 (ref), u290 (copy), u289 (copy), u288 (copy), u286 (ref)
                    if u287 then
                        return;
                    end;

                    u287 = true;
                    u290:Destroy();
                    u289:Destroy();

                    for _, v in pairs(u288) do
                        if v.Parent then
                            v:Destroy();
                        end;
                    end;

                    if u286 then
                        task.delay(1, function() -- Line: 2118
                            shared.originallighting();
                        end);
                        local Accessory = Instance.new("Accessory");
                        Accessory.Name = "StopOthers";
                        Accessory.Parent = game.Players.LocalPlayer.Character;
                        game.Debris:AddItem(Accessory, 2);

                        for _, v in pairs(game.Players.LocalPlayer.Character.Humanoid:GetPlayingAnimationTracks()) do
                            if v.Animation.AnimationId == "rbxassetid://82385414927647" then
                                v:Stop();
                            end;
                        end;

                        for _, child in pairs(game.Players.LocalPlayer.PlayerGui:GetChildren()) do
                            if child:IsA("Sound") and child.SoundId == "rbxassetid://104766918098768" then
                                child:Destroy();
                            end;
                        end;
                    end;
                end;

                u282.bind:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 2142
                    -- upvalues: Stop (copy)
                    Stop();
                end);
                task.delay(18, function() -- Line: 2146
                    -- upvalues: Stop (copy)
                    Stop();
                end);
                task.spawn(function() -- Line: 2150
                    -- upvalues: u290 (copy), Char (copy)
                    local v291 = tick();

                    while tick() - v291 < 0.05 do
                        u290:SetAnchor(Char.PrimaryPart.CFrame * CFrame.new(0, 1.5, 0));
                        game:GetService("RunService").RenderStepped:Wait();
                    end;

                    if Char:WaitForChild("Realigngodvfx", 5) then
                        u290:SetAnchor(Char.PrimaryPart.CFrame * CFrame.new(0, 1.5, 0));
                    end;
                end);
                task.spawn(function() -- Line: 2162
                    -- upvalues: Char (copy), u287 (ref), u290 (copy)
                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local v292, v293 = Destruction.RideOf(Char);

                    if not (v292 and (v293 and Char.PrimaryPart)) then
                        return;
                    end;

                    local v294 = v293:ToObjectSpace(Char.PrimaryPart.CFrame * CFrame.new(0, 1.5, 0));
                    local v295 = tick();
                    local v296 = false;

                    while not u287 and tick() - v295 < 18 do
                        game:GetService("RunService").Heartbeat:Wait();
                        local v297 = Destruction.RideFrame(v292);
                        local PrimaryPart = Char.PrimaryPart;

                        if u287 or not (v297 and PrimaryPart) then
                            break;
                        end;

                        if tick() - v295 >= 0.05 then
                            if not (v296 or (tick() - v295 > 5.05 or not Char:FindFirstChild("Realigngodvfx"))) then
                                v294 = v297:ToObjectSpace(PrimaryPart.CFrame * CFrame.new(0, 1.5, 0));
                                v296 = true;
                            end;

                            u290:SetAnchor(v297 * v294);
                        end;
                    end;
                end);
                local u298 = { "Ambient", "Brightness", "ClockTime", "OutdoorAmbient" };
                local u299 = {};

                for _, v in pairs(u298) do
                    u299[v] = game.Lighting[v];
                end;

                local function CleanForOutsiders(p300) -- Line: 2198
                    -- upvalues: u286 (ref), u290 (copy), u298 (copy), u299 (copy)
                    if p300 then
                        u286 = nil;
                    end;

                    if not u286 then
                        for _, child in pairs(u290.Model:GetChildren()) do
                            if child:GetAttribute("playeronly") == true then
                                child:Destroy();
                            else
                                local _ = child.Name == "bc flat speedlines";
                            end;
                        end;

                        u290.Model.Above.AboveLight:Destroy();
                    end;

                    for _, v in pairs(u298) do
                        local v301 = {
                            [v] = u299[v]
                        };
                        game:GetService("TweenService"):Create(game.Lighting, TweenInfo.new(1, Enum.EasingStyle.Sine), v301):Play(false);
                    end;

                    u290:AssignExternal("Lighting", game.Workspace);
                end;

                if game.Players.LocalPlayer.Character == Enemy then
                    local u302 = nil;
                    u302 = Enemy.ChildAdded:Connect(function(p303) -- Line: 2224
                        -- upvalues: u302 (ref), CleanForOutsiders (copy)
                        if p303.Name == "Done" then
                            u302:Disconnect();
                            u302 = nil;
                            CleanForOutsiders(true);
                        end;
                    end);
                    task.delay(20, function() -- Line: 2232
                        -- upvalues: u302 (ref)
                        if u302 then
                            u302:Disconnect();
                            u302 = nil;
                        end;
                    end);
                end;

                CleanForOutsiders();

                if u286 then
                    task.delay(3, function() -- Line: 2245
                        -- upvalues: u290 (copy)
                        u290:AssignExternal("Lighting", game.Lighting);
                    end);
                end;

                u290:Play();
                u290:StopTime();
                u290:SetTime(TimePosition);
                task.spawn(function() -- Line: 2255
                    -- upvalues: Enemy (copy), APIUtils (copy), u289 (copy), Char (copy)
                    local v304 = nil;
                    local v305 = nil;

                    for _, child in pairs(Enemy:GetChildren()) do
                        if child:IsA("Accessory") and child.AccessoryType == Enum.AccessoryType.Hair then
                            v305 = child;
                        elseif child:IsA("Accessory") and child.AccessoryType == Enum.AccessoryType.Hat then
                            v304 = child;
                        end;
                    end;

                    local v306;

                    if v304 then
                        v306 = APIUtils.getClothingColor(v304);
                    elseif v305 then
                        v306 = APIUtils.getClothingColor(v305);
                    else
                        v306 = Enemy.Head.Color;
                    end;

                    local v307 = Enemy:FindFirstChildOfClass("Shirt");
                    local v308;

                    if v307 then
                        v308 = APIUtils.getClothingColor(v307);
                    else
                        v308 = Enemy.Torso.Color;
                    end;

                    local v309 = Enemy:FindFirstChildOfClass("Pants");
                    local v310;

                    if v309 then
                        v310 = APIUtils.getClothingColor(v309);
                    else
                        v310 = Enemy.Torso.Color;
                    end;

                    if v308 then
                        u289.Smear10.Color = v308;
                        u289.Smear11.Color = Enemy.Torso.Color;
                    end;

                    if v310 then
                        u289.legsmear1.Color = v310;
                    end;

                    if v306 then
                        u289.armsmear1.Color = v306;
                    end;

                    local v311 = Char:FindFirstChildOfClass("Shirt");
                    local v312;

                    if v311 then
                        v312 = APIUtils.getClothingColor(v311);
                    else
                        v312 = Char.Torso.Color;
                    end;

                    if v311 and v312 then
                        u289.DashSmear.Color = Color3.new(v312.R * 0.7, v312.G * 0.7, v312.B * 0.7);
                    end;

                    local function GetBrightness(p313) -- Line: 2320
                        return math.clamp((0.2126 * (p313.R * 255) + 0.7152 * (p313.G * 255) + 0.0722 * (p313.B * 255)) / 255, 0, 1);
                    end;

                    local RaycastParams_new_ret = RaycastParams.new();
                    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                    RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map };
                    local v314 = game.Workspace:Raycast(Char.PrimaryPart.Position, Vector3.new(0, -100, 0), RaycastParams_new_ret);

                    if v314 then
                        local Color = v314.Instance.Color;
                        local Color3_new_ret = Color3.new(Color.R * 2, Color.G * 2, Color.B * 2);

                        for _, v in pairs({ "part1", "part2", "part3", "partfull", "OuterSmoke", "Explosion5", "Explosion6", "Explosion7", "Explosion8", "Explosion", "Explosion2", "Explosion3", "Explosion4" }) do
                            local v315 = u289.FirstBoom:FindFirstChild(v) or u289:FindFirstChild(v);

                            if v315 then
                                local Color2 = v315.Color;
                                local math_clamp_ret = math.clamp((0.2126 * (Color2.R * 255) + 0.7152 * (Color2.G * 255) + 0.0722 * (Color2.B * 255)) / 255, 0, 1);

                                if string.match(string.lower(v), "explosion") then
                                    local v316 = math_clamp_ret * 0.7;
                                    v315.Color = Color3.new(Color3_new_ret.R * v316, Color3_new_ret.G * v316, Color3_new_ret.B * v316);
                                else
                                    v315.Color = Color3.new(Color3_new_ret.R * math_clamp_ret, Color3_new_ret.G * math_clamp_ret, Color3_new_ret.B * math_clamp_ret);
                                end;
                            end;
                        end;

                        for _, child in pairs(u289:GetChildren()) do
                            if child:IsA("Model") then
                                for _, child2 in pairs(child:GetChildren()) do
                                    if string.match(string.lower(child2.Name), "smoke") and child2:IsA("BasePart") then
                                        local Color2 = child2.Color;
                                        local v317 = math.clamp((0.2126 * (Color2.R * 255) + 0.7152 * (Color2.G * 255) + 0.0722 * (Color2.B * 255)) / 255, 0, 1) * 0.5;
                                        child2.Color = Color3.new(Color3_new_ret.R * v317, Color3_new_ret.G * v317, Color3_new_ret.B * v317);
                                    end;
                                end;
                            end;
                        end;
                    end;
                end);

                local function Visible() -- Line: 2369
                    -- upvalues: Char (copy)
                    for _, descendant in pairs(Char:GetDescendants()) do
                        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                            local Attribute = descendant:GetAttribute("OGT");

                            if Attribute then
                                descendant.Transparency = Attribute;
                            end;
                        end;
                    end;
                end;

                local function Invisible() -- Line: 2380
                    -- upvalues: Char (copy)
                    for _, descendant in pairs(Char:GetDescendants()) do
                        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                            if not descendant:GetAttribute("OGT") then
                                descendant:SetAttribute("OGT", descendant:GetAttribute("HiddenTransparency") or descendant.Transparency);
                            end;

                            descendant.Transparency = 1;
                        end;
                    end;
                end;

                local function EnemyVisible() -- Line: 2392
                    -- upvalues: Enemy (copy)
                    for _, descendant in pairs(Enemy:GetDescendants()) do
                        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                            local Attribute = descendant:GetAttribute("OGT");

                            if Attribute then
                                descendant.Transparency = Attribute;
                            end;
                        end;
                    end;
                end;

                local function EnemyInvisible() -- Line: 2403
                    -- upvalues: Enemy (copy)
                    for _, descendant in pairs(Enemy:GetDescendants()) do
                        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                            if not descendant:GetAttribute("OGT") then
                                descendant:SetAttribute("OGT", descendant:GetAttribute("HiddenTransparency") or descendant.Transparency);
                            end;

                            descendant.Transparency = 1;
                        end;
                    end;
                end;

                EnemyInvisible();
                EnemyVisible();
                u290:AddFrameEvent(function() -- Line: 2417
                    -- upvalues: Invisible (copy)
                    Invisible();
                end, 601);
                u290:AddFrameEvent(function() -- Line: 2421
                    -- upvalues: Visible (copy)
                    Visible();
                end, 612);
                u290:AddFrameEvent(function() -- Line: 2425
                    -- upvalues: Invisible (copy)
                    Invisible();
                end, 621);
                u290:AddFrameEvent(function() -- Line: 2429
                    -- upvalues: Visible (copy)
                    Visible();
                end, 634);
                u290:AddFrameEvent(function() -- Line: 2433
                    -- upvalues: Invisible (copy)
                    Invisible();
                end, 651);
                u290:AddFrameEvent(function() -- Line: 2437
                    -- upvalues: Visible (copy)
                    Visible();
                end, 657);
                u290:AddFrameEvent(function() -- Line: 2441
                    -- upvalues: Invisible (copy)
                    Invisible();
                end, 676);
                u290:AddFrameEvent(function() -- Line: 2445
                    -- upvalues: Visible (copy)
                    Visible();
                end, 682);
                u290:AddFrameEvent(function() -- Line: 2449
                    -- upvalues: Invisible (copy)
                    Invisible();
                end, 691);
                u290:AddFrameEvent(function() -- Line: 2453
                    -- upvalues: Visible (copy)
                    Visible();
                end, 696);
                local u318 = Variants.Part:Clone();
                u318:PivotTo(Char:GetPivot() * u318:GetAttribute("Offset"):Inverse());
                u318.Parent = game.Workspace;
                game.Debris:AddItem(u318, 16);
                table.insert(u288, u318);
                local v319, v320 = require(game.ReplicatedStorage.Destruction).RideOf(Char);

                if v319 and (v320 and u318:IsA("BasePart")) then
                    local CFrameValue = Instance.new("CFrameValue");
                    CFrameValue.Value = u318.CFrame;
                    table.insert(u288, CFrameValue);
                    require(game.ReplicatedStorage.Destruction).RideFollow(u318, CFrameValue, v319, v320:Inverse(), 16);
                end;

                u290:AddFrameEvent(function() -- Line: 2470
                    -- upvalues: u318 (copy)
                    for _, descendant in pairs(u318:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = true;
                        end;
                    end;
                end, 472);
                u290:AddFrameEvent(function() -- Line: 2478
                    -- upvalues: u318 (copy)
                    for _, descendant in pairs(u318:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;
                end, 504);
                u290:AddFrameEvent(function() -- Line: 2486
                    -- upvalues: EnemyInvisible (copy)
                    EnemyInvisible();
                end, 296);
                u290:AddFrameEvent(function() -- Line: 2490
                    -- upvalues: EnemyVisible (copy)
                    EnemyVisible();
                end, 302);
                u290:AddFrameEvent(function() -- Line: 2494
                    -- upvalues: EnemyInvisible (copy)
                    EnemyInvisible();
                end, 305);
                u290:AddFrameEvent(function() -- Line: 2498
                    -- upvalues: EnemyVisible (copy)
                    EnemyVisible();
                end, 310);
                u290:AddFrameEvent(function() -- Line: 2502
                    -- upvalues: u282 (copy), Stop (copy), u289 (copy)
                    if not (u282.bind and u282.bind.Parent) then
                        return Stop();
                    end;

                    local v321 = u289.LandPart.LandLight:Clone();
                    v321.Name = "LandLight2";
                    v321.Parent = u289.LandPart;
                    v321.Enabled = true;
                end, 394);
                u290:AddFrameEvent(function() -- Line: 2513
                    -- upvalues: u289 (copy)
                    u289.LandPart.LandLight2:Destroy();
                end, 440);
                u290:AddFrameEvent(function() -- Line: 2520
                    -- upvalues: Variants (copy), Char (copy)
                    local u322 = Variants.Smoke:Clone();
                    u322.Parent = Char["Right Arm"];

                    for _, descendant in pairs(u322:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = true;
                        end;
                    end;

                    task.delay(6, function() -- Line: 2529
                        -- upvalues: u322 (copy)
                        for _, descendant in pairs(u322:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end);
                    game.Debris:AddItem(u322, 12);
                end, 885);
                u290:AddFrameEvent(function() -- Line: 2540
                    -- upvalues: Variants (copy), Char (copy), smartEmit (ref)
                    local v323 = Variants.BRO:Clone();
                    v323.Parent = Char["Right Arm"];
                    game.Debris:AddItem(v323, 3);

                    for _, descendant in pairs(v323:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;
                end, 793);
                u290:AddFrameEvent(function() -- Line: 2552
                    -- upvalues: u290 (copy), u289 (copy)
                    u290:AddOffset({
                        Anchor = CFrame.new(50, 13, 75),
                        Parts = { "Rock1", "Rock2", "Rock3", "Rock4", "Rock5", "Union", "End", "Circle.004", "Circle.003", "Shock", "ScreenShock", "MeshPart", "MeshPart2", "Slash_Skill1", "Beam", "BallGl", "Light3", "Smear5", "SuperWind1", "Shockwave2", "RedShock", "Shockwave1", "Explosion5", "Explosion6", "Explosion7", "Explosion8", "BlueShock", "windah", "Wave", "Shockwaves4", "IDLcam", "ShockwaveDD", "ShockwaveDD2", "SuperWind1", "Wind", "Windaround", "Windaround2", "circleWind", "wind", "windah", "Light2", "Ring2" }
                    });
                    u289.Sphere.Highlight.FillColor = Color3.fromRGB(255, 21, 0);
                end, 819);
                u290:AddFrameEvent(function() -- Line: 2603
                    -- upvalues: u288 (copy), Char (copy), u286 (ref), u298 (copy), u299 (copy), u290 (copy)
                    local PointLight = Instance.new("PointLight");
                    PointLight.Range = 0;
                    PointLight.Brightness = 4;
                    PointLight.Color = Color3.new(1, 0.647059, 0.243137);
                    game:GetService("TweenService"):Create(PointLight, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        Range = 10
                    }):Play();
                    table.insert(u288, PointLight);
                    PointLight.Parent = Char.Torso;
                    task.delay(3, function() -- Line: 2612
                        -- upvalues: PointLight (copy), u286 (ref), u298 (ref), u299 (ref)
                        game:GetService("TweenService"):Create(PointLight, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                            Range = 0
                        }):Play();

                        if u286 then
                            for _, v in pairs(u298) do
                                local v324 = {
                                    [v] = u299[v]
                                };
                                game:GetService("TweenService"):Create(game.Lighting, TweenInfo.new(1, Enum.EasingStyle.Sine), v324):Play(false);
                            end;
                        end;
                    end);
                    task.wait(2);

                    if u286 then
                        u290:AssignExternal("Lighting", nil);
                    end;
                end, 920);
                local Highlight = Instance.new("Highlight");
                Highlight.FillTransparency = 1;
                Highlight.Name = "CharLight";
                Highlight.OutlineTransparency = 1;
                Highlight.Parent = Char;
                u290:AssignExternal("CharLight", Highlight);
                table.insert(u288, Highlight);
                local Highlight2 = Instance.new("Highlight");
                Highlight2.FillTransparency = 1;
                Highlight2.Name = "VictimLight";
                Highlight2.OutlineTransparency = 1;
                Highlight2.Parent = Enemy;
                Highlight2.FillTransparency = -50;
                Highlight2.FillColor = Color3.fromRGB(11, 0, 0);
                u290:AssignExternal("VictimLight", Highlight2);
                table.insert(u288, Highlight2);
                local Highlight3 = Instance.new("Highlight");
                Highlight3.FillTransparency = 1;
                Highlight3.Name = "ArmLight";
                Highlight.OutlineTransparency = 1;
                Highlight3.Parent = Char["Right Arm"];
                Highlight.FillTransparency = 1;
                u290:AssignExternal("ArmLight", Highlight3);
                table.insert(u288, Highlight3);
                local Ball = u289.Ball;
                local Highlight4 = Instance.new("Highlight");
                Highlight4.FillTransparency = 1;
                Highlight4.Name = "BallLight";
                Highlight4.FillTransparency = -10;
                Highlight4.OutlineTransparency = 1;
                Highlight4.FillColor = Color3.fromRGB(216, 17, 17);
                Highlight4.Parent = Ball;
                u290:AssignExternal("BallLight", Highlight4);
                table.insert(u288, Highlight4);

                if u286 then
                    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
                    ColorCorrectionEffect.Parent = game.Lighting;
                    u290:AssignExternal("ColorCorrection", ColorCorrectionEffect);
                    table.insert(u288, ColorCorrectionEffect);
                    local BlurEffect = Instance.new("BlurEffect");
                    BlurEffect.Parent = game.Lighting;
                    u290:AssignExternal("Blur", BlurEffect);
                    table.insert(u288, BlurEffect);
                end;

                return CONTINUE;
            end,

            HunterInteraction = function(p325, p326, p327, p328) -- Line: 2692, Name: HunterInteraction
                -- upvalues: CONTINUE (copy)
                require(game.ReplicatedStorage.Resources.Clash2).Engage({
                    Char = p325.char,
                    Other = p325.otherchar,
                    bind = p325.bind
                });

                return CONTINUE;
            end
        };
    end)(),
    (function(...) -- Line: 2706
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local RNG = Shared.RNG;
        local smartEmit = Shared.smartEmit;
        local uis__1063 = Shared.uis__1063;
        local PlayMesh = Shared.PlayMesh;
        local RaiseZIndex = Shared.RaiseZIndex;
        local LifeScale = Shared.LifeScale;
        local QuickFX = Shared.QuickFX;
        local PlayAttachment = Shared.PlayAttachment;

        return {
            MissileStart = function(p329, p330, u331, p332) -- Line: 2725, Name: MissileStart
                -- upvalues: plr (copy), uis__1063 (copy), RNG (copy), LifeScale (copy), PlayAttachment (copy), RaiseZIndex (copy), CONTINUE (copy)
                local realchar = p329.realchar;
                local u333;

                if realchar == nil then
                    u333 = false;
                else
                    u333 = realchar == plr.Character;
                end;

                local RunService = game:GetService("RunService");
                local Debris = game:GetService("Debris");
                local ShotFolder = p329.ShotFolder;

                if ShotFolder then
                    local math_clamp = math.clamp;
                    local math_floor = math.floor;
                    local math_max = math.max;
                    local math_random = math.random;
                    local CFrame_new = CFrame.new;
                    local Random_new_ret = Random.new();
                    local v334 = 0;
                    local Live = workspace:FindFirstChild("Live");

                    if Live then
                        local shared_OnScreen = shared.OnScreen;
                        local Children = Live:GetChildren();

                        for i = 1, #Children do
                            local v335 = Children[i];
                            local v336;

                            if v335 == u331 or not (v335:FindFirstChild("Mech") and (v335.PrimaryPart and (shared_OnScreen(v335.PrimaryPart.Position) and v335:FindFirstChild("missileusage")))) then
                                v336 = i;
                            else
                                v334 = v334 + 1;
                                v336 = i;
                            end;
                        end;
                    end;

                    local v337 = u333 and 1 or (v334 == 0 and 1 or (v334 == 1 and 0.75 or (v334 == 2 and 0.55 or (v334 == 3 and 0.4 or 0.3))));

                    if not u333 then
                        local _ = v334 >= 3;
                    end;

                    local v338 = 1 / (uis__1063.TouchEnabled and 39 or 43);
                    local u339 = ((plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 0.02857142857142857 or v338) / v337;
                    local v340 = (plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 0.09 or 0.055;
                    local v341 = (plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 0.28 or 0.16;
                    local u342 = v340 / v337;
                    local u343 = v341 / v337;
                    local math_ceil_ret = math.ceil(3 / v337);
                    local math_floor_ret = math.floor(24 * v337);
                    local math_max_ret = math.max(8, math_floor_ret);
                    local _ = 0.55 * v337;
                    local u344 = (plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 1.6 or 2.15;
                    local _ = ((plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 0.35 or 0.5) * v337;
                    local _ = plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode");
                    local _ = plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode");
                    local u345 = ((plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 0 or 0.25) * v337;
                    local _ = ((plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 0.35 or 0.55) * v337;
                    local _ = plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode");
                    local workspace_Thrown = workspace.Thrown;
                    local Resources = game.ReplicatedStorage.Resources;
                    local Missile = Resources.Missile;
                    local MissileGround = Resources:FindFirstChild("MissileGround");
                    local missileboom = Resources:FindFirstChild("missileboom");

                    if u331 then
                        u331 = u331.PrimaryPart;
                    end;

                    local workspace_CurrentCamera = workspace.CurrentCamera;

                    local function cheapenMissileFx(p346) -- Line: 2841
                    end;

                    local function cheapenBoomFx(p347) -- Line: 2857
                    end;

                    local function cheapenGroundFx(p348) -- Line: 2882
                    end;

                    local function cubicBezier(p349, p350, p351, p352, p353) -- Line: 2902
                        local v354 = 1 - p353;

                        return v354 * v354 * v354 * p349 + 3 * v354 * v354 * p353 * p350 + 3 * v354 * p353 * p353 * p351 + p353 * p353 * p353 * p352;
                    end;

                    local function writeMotionSample(p355, p356, p357, p358, p359, p360, p361, p362, p363) -- Line: 2910
                        local v364 = 1 - p363;
                        local v365 = v364 * v364;
                        local v366 = p363 * p363;
                        p355[p359] = v365 * v364 * p360 + 3 * v365 * p363 * p361 + 3 * v364 * v366 * p362;
                        p356[p359] = v366 * p363;
                        p358[p359] = 3 * v366;
                        p357[p359] = 3 * v365 * (p361 - p360) + 6 * v364 * p363 * (p362 - p361) - p358[p359] * p362;
                    end;

                    local u367 = { 84980462009704, 139843708563413, 110122818383610, 75674312413277, 107958950319611 };
                    local table_clone_ret = table.clone(u367);
                    local u368 = { 120812638069654, 92476027978255, 127803688090157, 116832474815189, 123284366181119, 91219160725394, 91718776776143 };
                    local table_clone_ret2 = table.clone(u368);
                    local RaycastParams_new_ret = RaycastParams.new();
                    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                    local v369 = {
                        Trees = true,
                        Benchs = true,
                        Trash = true,
                        Walls = true
                    };
                    local v370 = {};

                    local function inViewWithPad(p371, p372) -- Line: 2831
                        -- upvalues: workspace_CurrentCamera (copy)
                        if not workspace_CurrentCamera then
                            return true;
                        end;

                        local v373 = workspace_CurrentCamera:WorldToViewportPoint(p371);

                        if v373.Z < 0 then
                            return false;
                        end;

                        local ViewportSize = workspace_CurrentCamera.ViewportSize;
                        local v374 = ViewportSize.X * p372;
                        local v375 = ViewportSize.Y * p372;
                        local v376;

                        if v373.X >= -v374 and (v373.X <= ViewportSize.X + v374 and v373.Y >= -v375) then
                            v376 = v373.Y <= ViewportSize.Y + v375;
                        else
                            v376 = false;
                        end;

                        return v376;
                    end;

                    local function buildBezierMotionMap(p377, p378, p379, p380) -- Line: 2921
                        -- upvalues: writeMotionSample (copy)
                        local table_create_ret = table.create(16);
                        local table_create_ret2 = table.create(16);
                        local v381 = 1 * p377 + 0 * p378 + 0 * p379 + 0 * p380;
                        table_create_ret[1] = 0;
                        table_create_ret2[1] = 0;
                        local v382 = 0;

                        for i = 1, 15 do
                            local v383 = i / 15;
                            local v384 = 1 - v383;
                            local v385 = v384 * v384 * v384 * p377 + 3 * v384 * v384 * v383 * p378 + 3 * v384 * v383 * v383 * p379 + v383 * v383 * v383 * p380;
                            v382 = v382 + (v385 - v381).Magnitude;
                            table_create_ret[i + 1] = v383;
                            table_create_ret2[i + 1] = v382;
                            v381 = v385;
                            local _ = i;
                        end;

                        local table_create_ret3 = table.create(26);
                        local table_create_ret4 = table.create(26);
                        local table_create_ret5 = table.create(26);
                        local table_create_ret6 = table.create(26);
                        table_create_ret3[1] = 1 * p377 + 0 * p378 + 0 * p379;
                        table_create_ret4[1] = 0;
                        table_create_ret6[1] = 0;
                        table_create_ret5[1] = 3 * (p378 - p377) + 0 * (p379 - p378) - table_create_ret6[1] * p379;
                        table_create_ret3[26] = 0 * p377 + 0 * p378 + 0 * p379;
                        table_create_ret4[26] = 1;
                        table_create_ret6[26] = 3;
                        table_create_ret5[26] = 0 * (p378 - p377) + 0 * (p379 - p378) - table_create_ret6[26] * p379;

                        if v382 > 0 then
                            local v386 = 2;

                            for i = 1, 24 do
                                local v387 = v382 * (i / 25);

                                while v386 <= 15 and table_create_ret2[v386] < v387 do
                                    v386 = v386 + 1;
                                end;

                                local v388 = table_create_ret2[v386 - 1];
                                local v389 = table_create_ret2[v386] - v388;
                                local v390 = table_create_ret[v386];

                                if v389 > 0 then
                                    v390 = table_create_ret[v386 - 1] + (table_create_ret[v386] - table_create_ret[v386 - 1]) * ((v387 - v388) / v389);
                                end;

                                writeMotionSample(table_create_ret3, table_create_ret4, table_create_ret5, table_create_ret6, i + 1, p377, p378, p379, v390);
                            end;
                        else
                            for i = 1, 24 do
                                table_create_ret3[i + 1] = table_create_ret3[1];
                                table_create_ret4[i + 1] = table_create_ret4[1];
                                table_create_ret5[i + 1] = table_create_ret5[1];
                                table_create_ret6[i + 1] = table_create_ret6[1];
                                local _ = i;
                            end;
                        end;

                        return {
                            ProgressSteps = 25,
                            PosBases = table_create_ret3,
                            PosEndWeights = table_create_ret4,
                            DerBases = table_create_ret5,
                            DerEndWeights = table_create_ret6
                        };
                    end;

                    for _, child in ipairs(workspace.Map:GetChildren()) do
                        if not v369[child.Name] then
                            table.insert(v370, child);
                        end;
                    end;

                    table.insert(v370, workspace.Built);
                    RaycastParams_new_ret.FilterDescendantsInstances = v370;
                    local u391 = {};
                    local u392 = 0;
                    local u393 = nil;
                    local u394 = 0;
                    local u395 = (-1 / 0);
                    local u396 = (-1 / 0);
                    local u397 = (-1 / 0);
                    local u398 = (-1 / 0);
                    local table_create_ret = table.create(math_max_ret);
                    local table_create_ret2 = table.create(math_max_ret);
                    local u399 = 0;
                    local u400 = 1;

                    local function shouldSpawnGroundMark(p401) -- Line: 3019
                        -- upvalues: u399 (ref), table_create_ret (copy), table_create_ret2 (copy), math_ceil_ret (copy), math_max_ret (copy), u400 (ref)
                        for i = 1, u399 do
                            local v402 = table_create_ret[i];
                            local v403;

                            if v402 then
                                local v404 = v402 - p401;

                                if v404:Dot(v404) <= 169 then
                                    local v405 = (table_create_ret2[i] or 0) + 1;
                                    table_create_ret2[i] = v405;

                                    if v405 <= math_ceil_ret then
                                        return false;
                                    end;

                                    table_create_ret2[i] = 0;
                                    table_create_ret[i] = p401;

                                    return true;
                                end;

                                v403 = i;
                            else
                                v403 = i;
                            end;
                        end;

                        if u399 < math_max_ret then
                            u399 = u399 + 1;
                            table_create_ret[u399] = p401;
                            table_create_ret2[u399] = 0;
                        else
                            table_create_ret[u400] = p401;
                            table_create_ret2[u400] = 0;
                            u400 = u400 % math_max_ret + 1;
                        end;

                        return true;
                    end;

                    local function removeActiveMissile(p406) -- Line: 3051
                        -- upvalues: u391 (copy), u392 (ref), u393 (ref)
                        local ActiveIndex = p406.ActiveIndex;

                        if not ActiveIndex then
                            return;
                        end;

                        local v407 = u391[u392];
                        u391[ActiveIndex] = v407;

                        if v407 then
                            v407.ActiveIndex = ActiveIndex;
                        end;

                        u391[u392] = nil;
                        u392 = u392 - 1;
                        p406.ActiveIndex = nil;

                        if u392 <= 0 and u393 then
                            u393:Disconnect();
                            u393 = nil;
                        end;
                    end;

                    local function addActiveMissile(p408) -- Line: 3071
                        -- upvalues: u392 (ref), u391 (copy), u393 (ref), RunService (copy), u394 (ref), u339 (ref)
                        u392 = u392 + 1;
                        u391[u392] = p408;
                        p408.ActiveIndex = u392;

                        if u393 then
                            return;
                        end;

                        u393 = RunService.Heartbeat:Connect(function(p409) -- Line: 3078
                            -- upvalues: u394 (ref), u339 (ref), u392 (ref), u391 (ref)
                            u394 = u394 + p409;

                            if u394 < u339 then
                                return;
                            end;

                            u394 = u394 % u339;
                            local v410 = tick();

                            for i = u392, 1, -1 do
                                local v411 = u391[i];
                                local v412;

                                if v411 then
                                    v411.Update(v410);
                                    v412 = i;
                                else
                                    v412 = i;
                                end;
                            end;
                        end);
                    end;

                    local function playImpact(p413) -- Line: 3096
                        -- upvalues: u396 (ref), missileboom (copy), u397 (ref), u342 (ref), MissileGround (copy), u398 (ref), u343 (ref), RaycastParams_new_ret (copy), u333 (copy), inViewWithPad (copy), u367 (ref), table_clone_ret (copy), math_random (copy), u331 (copy), math_clamp (copy), Random_new_ret (copy), math_max (copy), CFrame_new (copy), shouldSpawnGroundMark (copy), workspace_Thrown (copy), RNG (ref), LifeScale (ref), PlayAttachment (ref), Debris (copy), RaiseZIndex (ref), u344 (copy), u345 (copy)
                        local v414 = tick();
                        local v415 = v414 - u396 >= 0.04;
                        local v416 = missileboom and u342 <= v414 - u397;
                        local v417 = MissileGround and u343 <= v414 - u398;
                        local v418;

                        if v415 or (v416 or v417) then
                            v418 = workspace:Raycast(p413, Vector3.new(0, -15, 0), RaycastParams_new_ret);
                        else
                            v418 = nil;
                        end;

                        if v418 then
                            p413 = v418.Position or p413;
                        end;

                        local v419;

                        if v417 or v416 then
                            v419 = u333 or inViewWithPad(p413, 0.25);
                        else
                            v419 = nil;
                        end;

                        if v415 then
                            u396 = v414;

                            if #u367 == 0 then
                                u367 = table.clone(table_clone_ret);
                            end;

                            local v420 = math_random(1, #u367);
                            local v421 = u367[v420];
                            table.remove(u367, v420);
                            local v422 = p413 + Vector3.new(0, 0.15, 0);
                            local v423 = u331 and ((v422 - u331.Position).Magnitude or 0) or 0;
                            local v424 = math_clamp(80 + v423 * 3, 50, 400);
                            local v425 = math_clamp(8 + v423 * 0.7, 8, 60);
                            local v426 = math_max(1, Random_new_ret:NextNumber(5.65, 7.5) - v423 * 0.018) / (math_max(1, 1 + v423 / 380) * 1.2);
                            shared.sfx({
                                SoundId = "rbxassetid://" .. tostring(v421),
                                CFrame = CFrame_new(v422 + Vector3.new(0, 0.1, 0)),
                                Volume = v426,
                                PlaybackSpeed = Random_new_ret:NextNumber(0.95, 1.1),
                                RollOffMaxDistance = v424,
                                RollOffMinDistance = v425,
                                RollOffMode = Enum.RollOffMode.Inverse
                            }):Play();
                        end;

                        if v418 and (v417 and v419) then
                            u398 = v414;

                            if shouldSpawnGroundMark(p413) then
                                local v427 = MissileGround:Clone();
                                v427:PivotTo(CFrame_new(p413 + Vector3.new(0, 0.05, 0)));
                                v427.Parent = workspace_Thrown;
                                v427:ScaleTo(RNG:NextNumber(0.8, 1.05));
                                LifeScale({
                                    Scale = 1.15,
                                    FX = v427
                                });
                                PlayAttachment(v427);
                                Debris:AddItem(v427, 10);
                            end;
                        end;

                        if v416 and v419 then
                            u397 = v414;
                            local v428 = missileboom:Clone();
                            Debris:AddItem(v428, 6);
                            v428:PivotTo(CFrame_new(p413 + Vector3.new(0, 0.05, 0)));
                            v428.Parent = workspace_Thrown;
                            RaiseZIndex({
                                Count = 3,
                                FX = v428
                            });
                            LifeScale({
                                FX = v428,
                                Scale = u344
                            });

                            if u345 > 0 and (math_random() < u345 and v428.PrimaryPart) then
                                local PointLight = Instance.new("PointLight");
                                PointLight.Parent = v428.PrimaryPart;
                                PointLight.Brightness = 5;
                                PointLight.Color = Color3.new(1, 0.584314, 0);
                                PointLight.Range = 22;
                                Debris:AddItem(PointLight, 0.18);
                            end;

                            shared.vfx.emit(v428);
                        end;
                    end;

                    local function spawnMissile(u429) -- Line: 3184
                        -- upvalues: workspace_CurrentCamera (copy), u333 (copy), inViewWithPad (copy), playImpact (copy), Missile (copy), workspace_Thrown (copy), buildBezierMotionMap (copy), u391 (copy), u392 (ref), u393 (ref), Debris (copy), u368 (ref), table_clone_ret2 (copy), u395 (ref), math_random (copy), Random_new_ret (copy), math_clamp (copy), math_floor (copy), CFrame_new (copy), RunService (copy), u394 (ref), u339 (ref)
                        local Start = u429.Start;
                        local End = u429.End;

                        if not (Start and End) then
                            return;
                        end;

                        local u430 = u429.Time or 0.8;
                        local Position = Start.Position;
                        local u431 = End;
                        local v432 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position;

                        if not u333 and (v432 and ((Position - v432).Magnitude > 150 and ((u431 - v432).Magnitude > 150 and not (inViewWithPad(Position, 0.1) or inViewWithPad(u431, 0.1))))) then
                            task.delay(u430, function() -- Line: 3212
                                -- upvalues: u431 (ref), u429 (copy), playImpact (ref)
                                local v433 = u431;

                                if u429.Target and u429.Target.Parent then
                                    local v434 = u429.Target:FindFirstChild("HumanoidRootPart") or u429.Target.PrimaryPart;

                                    if v434 then
                                        v433 = v434.Position;
                                    end;
                                end;

                                playImpact(v433);
                            end);

                            return;
                        end;

                        local v435 = u429.Height or 22;
                        local v436 = u429.Side or 10;
                        local Random_new_ret2 = Random.new(u429.Seed or 1);

                        if not (Missile and Missile:IsA("BasePart")) then
                            return;
                        end;

                        local u437 = Missile:Clone();
                        u437.Anchored = true;
                        u437.CanCollide = false;
                        u437.Massless = true;
                        u437.CFrame = Start;
                        u437.Parent = workspace_Thrown;
                        local v438 = u431 - Position;
                        local Vector3_new_ret = Vector3.new(v438.X, 0, v438.Z);
                        local v439 = Vector3_new_ret.Magnitude > 0 and (Vector3_new_ret.Unit or Vector3.new(0, 0, -1)) or Vector3.new(0, 0, -1);
                        local Vector3_new_ret2 = Vector3.new(-v439.Z, 0, v439.X);
                        local v440 = Random_new_ret2:NextNumber(-v436, v436);
                        local v441 = Random_new_ret2:NextNumber(-v436, v436);
                        local v442 = v435 * Random_new_ret2:NextNumber(0.85, 1.2);
                        local v443 = v435 * Random_new_ret2:NextNumber(0.35, 0.85);
                        local v444 = Position + v439 * (Vector3_new_ret.Magnitude * 0.66) + Vector3.new(0, v443, 0) + Vector3_new_ret2 * v441;
                        local v445 = buildBezierMotionMap(Position, Position + v439 * (Vector3_new_ret.Magnitude * 0.33) + Vector3.new(0, v442, 0) + Vector3_new_ret2 * v440, v444, u431);
                        local ProgressSteps = v445.ProgressSteps;
                        local PosBases = v445.PosBases;
                        local PosEndWeights = v445.PosEndWeights;
                        local DerBases = v445.DerBases;
                        local DerEndWeights = v445.DerEndWeights;
                        local u446 = u429.TrackPct or 0.35;
                        local u447;

                        if u429.Target and u429.Target.Parent then
                            u447 = u429.Target:FindFirstChild("HumanoidRootPart") or u429.Target.PrimaryPart;
                        else
                            u447 = nil;
                        end;

                        local Destruction = require(game.ReplicatedStorage.Destruction);
                        local u448, u449 = Destruction.RidePart(u431);

                        if not u448 and u447 then
                            u448, u449 = Destruction.RideOf(u447);
                        end;

                        local u450 = nil;
                        local u451 = nil;

                        if u448 and u449 then
                            u450 = Instance.new("CFrameValue");
                            u450.Value = u437.CFrame;
                            u450.Parent = u437;

                            if not Destruction.RideFollow(u437, u450, u448, u449:Inverse(), 8) then
                                u450:Destroy();
                                u450 = nil;
                            end;
                        elseif Destruction.RidePart(Position) then
                            u437:SetAttribute("RideOwn", true);
                        end;

                        local u452 = true;
                        local u453 = nil;

                        local function cleanup() -- Line: 3282
                            -- upvalues: u452 (ref), u453 (ref), u391 (ref), u392 (ref), u393 (ref), u437 (copy)
                            if not u452 then
                                return;
                            end;

                            u452 = false;

                            if u453 then
                                local v454 = u453;
                                local ActiveIndex = v454.ActiveIndex;

                                if ActiveIndex then
                                    local v455 = u391[u392];
                                    u391[ActiveIndex] = v455;

                                    if v455 then
                                        v455.ActiveIndex = ActiveIndex;
                                    end;

                                    u391[u392] = nil;
                                    u392 = u392 - 1;
                                    v454.ActiveIndex = nil;

                                    if u392 <= 0 and u393 then
                                        u393:Disconnect();
                                        u393 = nil;
                                    end;
                                end;

                                u453 = nil;
                            end;

                            if u437 and u437.Parent then
                                u437:Destroy();
                            end;
                        end;

                        u437.AncestryChanged:Connect(function(p456, p457) -- Line: 3292
                            -- upvalues: u452 (ref), u453 (ref), u391 (ref), u392 (ref), u393 (ref), u437 (copy)
                            if p457 == nil then
                                if not u452 then
                                    return;
                                end;

                                u452 = false;

                                if u453 then
                                    local v458 = u453;
                                    local ActiveIndex = v458.ActiveIndex;

                                    if ActiveIndex then
                                        local v459 = u391[u392];
                                        u391[ActiveIndex] = v459;

                                        if v459 then
                                            v459.ActiveIndex = ActiveIndex;
                                        end;

                                        u391[u392] = nil;
                                        u392 = u392 - 1;
                                        v458.ActiveIndex = nil;

                                        if u392 <= 0 and u393 then
                                            u393:Disconnect();
                                            u393 = nil;
                                        end;
                                    end;

                                    u453 = nil;
                                end;

                                if u437 and u437.Parent then
                                    u437:Destroy();
                                end;
                            end;
                        end);
                        Debris:AddItem(u437, 8);
                        local u460 = tick();
                        local u461 = false;

                        if #u368 == 0 then
                            u368 = table.clone(table_clone_ret2);
                        end;

                        local v462 = tick();

                        if v462 - u395 >= 0.025 then
                            u395 = v462;
                            local v463 = math_random(1, #u368);
                            local v464 = u368[v463];
                            table.remove(u368, v463);
                            shared.sfx({
                                SoundId = "rbxassetid://" .. tostring(v464),
                                Parent = u437,
                                Volume = Random_new_ret:NextNumber(2, 2.5),
                                PlaybackSpeed = Random_new_ret:NextNumber(0.9, 1.1),
                                RollOffMode = Enum.RollOffMode.Inverse
                            }):Play();
                        end;

                        u453 = {
                            Update = function(p465) -- Line: 3322, Name: updateMissile
                                -- upvalues: u452 (ref), u437 (copy), cleanup (copy), u461 (ref), u429 (copy), Position (ref), u450 (ref), u431 (ref), Destruction (copy), u451 (ref), u449 (ref), u448 (ref), u430 (ref), u446 (ref), u447 (ref), buildBezierMotionMap (ref), ProgressSteps (ref), PosBases (ref), PosEndWeights (ref), DerBases (ref), DerEndWeights (ref), u460 (ref), u368 (ref), table_clone_ret2 (ref), math_random (ref), Random_new_ret (ref), math_clamp (ref), math_floor (ref), Start (copy), CFrame_new (ref), u333 (ref), inViewWithPad (ref), playImpact (ref), u453 (ref), u391 (ref), u392 (ref), u393 (ref)
                                if not u452 then
                                    return;
                                end;

                                if not (u437 and u437.Parent) then
                                    return cleanup();
                                end;

                                local v466 = (not u461 and (u429.bind and u429.bind:GetAttribute("Redirected")) and true or false) and u429.bind:GetAttribute("RedirectEnd");

                                if v466 then
                                    u461 = true;
                                    Position = u450 and u450.Value.Position or u437.Position;
                                    u431 = Destruction.RideMap({
                                        End = v466
                                    }).End;

                                    if u450 then
                                        local v467;

                                        if Destruction.RidePart(u431) then
                                            v467 = nil;
                                        else
                                            v467 = u431 or nil;
                                        end;

                                        u451 = v467;
                                        u431 = u449 * (Destruction.RideFrame(u448) or u449):PointToObjectSpace(u431);
                                    end;

                                    u430 = u429.bind:GetAttribute("RedirectTime") or 0.6;
                                    u446 = u429.bind:GetAttribute("RedirectTrackPct") or 0.7;
                                    local v468 = u429.bind:GetAttribute("RedirectSeed") or 1;
                                    local v469 = u429.bind:GetAttribute("RedirectHeight") or 6;
                                    local v470 = u429.bind:GetAttribute("RedirectSide") or 3;
                                    local RedirectTarget = u429.bind:FindFirstChild("RedirectTarget");

                                    if RedirectTarget and (RedirectTarget.Value and RedirectTarget.Value.Parent) then
                                        u447 = RedirectTarget.Value:FindFirstChild("HumanoidRootPart") or RedirectTarget.Value.PrimaryPart;
                                    else
                                        u447 = nil;
                                    end;

                                    local Random_new_ret3 = Random.new(v468);
                                    local v471 = u431 - Position;
                                    local Vector3_new_ret3 = Vector3.new(v471.X, 0, v471.Z);
                                    local v472 = Vector3_new_ret3.Magnitude > 0 and (Vector3_new_ret3.Unit or Vector3.new(0, 0, -1)) or Vector3.new(0, 0, -1);
                                    local Vector3_new_ret4 = Vector3.new(-v472.Z, 0, v472.X);
                                    local v473 = Random_new_ret3:NextNumber(-v470, v470);
                                    local v474 = Random_new_ret3:NextNumber(-v470, v470);
                                    local v475 = v469 * Random_new_ret3:NextNumber(0.85, 1.2);
                                    local v476 = v469 * Random_new_ret3:NextNumber(0.35, 0.85);
                                    local v477 = buildBezierMotionMap(Position, Position + v472 * (Vector3_new_ret3.Magnitude * 0.33) + Vector3.new(0, v475, 0) + Vector3_new_ret4 * v473, Position + v472 * (Vector3_new_ret3.Magnitude * 0.66) + Vector3.new(0, v476, 0) + Vector3_new_ret4 * v474, u431);
                                    ProgressSteps = v477.ProgressSteps;
                                    PosBases = v477.PosBases;
                                    PosEndWeights = v477.PosEndWeights;
                                    DerBases = v477.DerBases;
                                    DerEndWeights = v477.DerEndWeights;
                                    u460 = tick();

                                    if #u368 == 0 then
                                        u368 = table.clone(table_clone_ret2);
                                    end;

                                    local v478 = math_random(1, #u368);
                                    local v479 = u368[v478];
                                    table.remove(u368, v478);
                                    shared.sfx({
                                        SoundId = "rbxassetid://" .. tostring(v479),
                                        Parent = u437,
                                        Volume = Random_new_ret:NextNumber(2, 2.5),
                                        PlaybackSpeed = Random_new_ret:NextNumber(0.9, 1.1),
                                        RollOffMode = Enum.RollOffMode.Inverse
                                    }):Play();
                                end;

                                if u447 and not u447.Parent then
                                    u447 = nil;
                                end;

                                local v480 = math_clamp((p465 - u460) / u430, 0, 1);

                                if u447 and u446 <= v480 then
                                    u447 = nil;
                                end;

                                local v481 = u447 and u447.Position or (u451 or u431);

                                if u450 and (u447 or u451) then
                                    v481 = u449 * (Destruction.RideFrame(u448) or u449):PointToObjectSpace(v481);
                                end;

                                local v482, v483, v484;

                                if v480 <= 0 then
                                    v482 = 1;
                                    v483 = 1;
                                    v484 = 0;
                                elseif v480 >= 1 then
                                    v482 = ProgressSteps + 1;
                                    v483 = v482;
                                    v484 = 0;
                                else
                                    local v485 = v480 * ProgressSteps;
                                    local v486 = math_floor(v485);
                                    v484 = v485 - v486;
                                    v482 = v486 + 1;
                                    v483 = v486 + 2;
                                end;

                                local v487 = PosBases[v482] + PosEndWeights[v482] * v481;
                                local v488 = DerBases[v482] + DerEndWeights[v482] * v481;
                                local v489 = v487 + (PosBases[v483] + PosEndWeights[v483] * v481 - v487) * v484;
                                local v490 = v488 + (DerBases[v483] + DerEndWeights[v483] * v481 - v488) * v484;

                                if v490:Dot(v490) <= 1e-6 then
                                    v490 = Start.LookVector;
                                end;

                                if u450 then
                                    u450.Value = CFrame_new(v489, v489 + v490);
                                elseif u333 or inViewWithPad(v489, 0.15) then
                                    u437.CFrame = CFrame_new(v489, v489 + v490);
                                end;

                                if v480 >= 1 then
                                    playImpact(u447 and u447.Position or (u451 or u450 and (Destruction.RideFrame(u448) or u449) * u449:PointToObjectSpace(u431) or u431));

                                    if not u452 then
                                        return;
                                    end;

                                    u452 = false;

                                    if u453 then
                                        local v491 = u453;
                                        local ActiveIndex = v491.ActiveIndex;

                                        if ActiveIndex then
                                            local v492 = u391[u392];
                                            u391[ActiveIndex] = v492;

                                            if v492 then
                                                v492.ActiveIndex = ActiveIndex;
                                            end;

                                            u391[u392] = nil;
                                            u392 = u392 - 1;
                                            v491.ActiveIndex = nil;

                                            if u392 <= 0 and u393 then
                                                u393:Disconnect();
                                                u393 = nil;
                                            end;
                                        end;

                                        u453 = nil;
                                    end;

                                    if u437 and u437.Parent then
                                        u437:Destroy();
                                    end;
                                end;
                            end
                        };
                        local v493 = u453;
                        u392 = u392 + 1;
                        u391[u392] = v493;
                        v493.ActiveIndex = u392;

                        if not u393 then
                            u393 = RunService.Heartbeat:Connect(function(p494) -- Line: 3078
                                -- upvalues: u394 (ref), u339 (ref), u392 (ref), u391 (ref)
                                u394 = u394 + p494;

                                if u394 < u339 then
                                    return;
                                end;

                                u394 = u394 % u339;
                                local v495 = tick();

                                for i = u392, 1, -1 do
                                    local v496 = u391[i];
                                    local v497;

                                    if v496 then
                                        v496.Update(v495);
                                        v497 = i;
                                    else
                                        v497 = i;
                                    end;
                                end;
                            end);
                        end;
                    end;

                    local function handleBind(p498) -- Line: 3451
                        -- upvalues: spawnMissile (copy)
                        local Attribute = p498:GetAttribute("Start");
                        local Attribute2 = p498:GetAttribute("End");

                        if typeof(Attribute) ~= "CFrame" or typeof(Attribute2) ~= "Vector3" then
                            return;
                        end;

                        local v499;

                        if p498:GetAttribute("HasTarget") then
                            v499 = p498:FindFirstChild("Target");
                        else
                            v499 = nil;
                        end;

                        local Destruction = require(game.ReplicatedStorage.Destruction);
                        local Start = Destruction.RideMap({
                            Start = Attribute
                        }).Start;
                        local End = Destruction.RideMap({
                            End = Attribute2
                        }).End;

                        if End == Attribute2 and (v499 and v499.Value) then
                            local v500 = Destruction.RideShift(Destruction.RideOf(v499.Value));

                            if v500 then
                                End = v500 * Attribute2;
                            end;
                        end;

                        local Attachment = p498:FindFirstChild("Attachment");

                        if Attachment and (Attachment.Value and Attachment.Value.Parent) then
                            Attachment.Value.Parent.Transparency = 1;
                        end;

                        local v501 = {
                            Start = Start,
                            End = End,
                            bind = p498,
                            Time = p498:GetAttribute("Time"),
                            Height = p498:GetAttribute("Height"),
                            Side = p498:GetAttribute("Side"),
                            Seed = p498:GetAttribute("Seed"),
                            TrackPct = p498:GetAttribute("TrackPct"),
                            Count = p498:GetAttribute("Count")
                        };

                        if v499 then
                            v499 = v499.Value;
                        end;

                        v501.Target = v499;
                        spawnMissile(v501);
                    end;

                    local u502 = {};
                    local u503 = 1;
                    local u504 = 0;
                    local u505 = false;

                    local function queueBind(p506) -- Line: 3494
                        -- upvalues: u504 (ref), u502 (copy), u505 (ref), u503 (ref), handleBind (copy), RunService (copy)
                        u504 = u504 + 1;
                        u502[u504] = p506;

                        if u505 then
                            return;
                        end;

                        u505 = true;
                        task.defer(function() -- Line: 3500
                            -- upvalues: u503 (ref), u504 (ref), u502 (ref), handleBind (ref), RunService (ref), u505 (ref)
                            while true do
                                if u503 > u504 then
                                    u503 = 1;
                                    u504 = 0;
                                    u505 = false;

                                    return;
                                end;

                                for i = 1, 12 do
                                    if u504 < u503 then
                                        break;
                                    end;

                                    local v507 = u502[u503];
                                    u502[u503] = nil;
                                    u503 = u503 + 1;
                                    local v508;

                                    if v507 and v507.Parent then
                                        handleBind(v507);
                                        v508 = i;
                                    else
                                        v508 = i;
                                    end;
                                end;

                                if u503 <= u504 then
                                    RunService.Heartbeat:Wait();
                                end;
                            end;
                        end);
                    end;

                    for _, child in ipairs(ShotFolder:GetChildren()) do
                        u504 = u504 + 1;
                        u502[u504] = child;

                        if not u505 then
                            u505 = true;
                            task.defer(function() -- Line: 3500
                                -- upvalues: u503 (ref), u504 (ref), u502 (copy), handleBind (copy), RunService (copy), u505 (ref)
                                while true do
                                    if u503 > u504 then
                                        u503 = 1;
                                        u504 = 0;
                                        u505 = false;

                                        return;
                                    end;

                                    for i = 1, 12 do
                                        if u504 < u503 then
                                            break;
                                        end;

                                        local v509 = u502[u503];
                                        u502[u503] = nil;
                                        u503 = u503 + 1;
                                        local v510;

                                        if v509 and v509.Parent then
                                            handleBind(v509);
                                            v510 = i;
                                        else
                                            v510 = i;
                                        end;
                                    end;

                                    if u503 <= u504 then
                                        RunService.Heartbeat:Wait();
                                    end;
                                end;
                            end);
                        end;
                    end;

                    local u514 = ShotFolder.ChildAdded:Connect(function(p511) -- Line: 3530
                        -- upvalues: u504 (ref), u502 (copy), u505 (ref), u503 (ref), handleBind (copy), RunService (copy)
                        u504 = u504 + 1;
                        u502[u504] = p511;

                        if u505 then
                            return;
                        end;

                        u505 = true;
                        task.defer(function() -- Line: 3500
                            -- upvalues: u503 (ref), u504 (ref), u502 (ref), handleBind (ref), RunService (ref), u505 (ref)
                            while true do
                                if u503 > u504 then
                                    u503 = 1;
                                    u504 = 0;
                                    u505 = false;

                                    return;
                                end;

                                for i = 1, 12 do
                                    if u504 < u503 then
                                        break;
                                    end;

                                    local v512 = u502[u503];
                                    u502[u503] = nil;
                                    u503 = u503 + 1;
                                    local v513;

                                    if v512 and v512.Parent then
                                        handleBind(v512);
                                        v513 = i;
                                    else
                                        v513 = i;
                                    end;
                                end;

                                if u503 <= u504 then
                                    RunService.Heartbeat:Wait();
                                end;
                            end;
                        end);
                    end);
                    task.delay(8, function() -- Line: 3532
                        -- upvalues: u514 (ref)
                        if u514 then
                            return u514:Disconnect();
                        end;
                    end);

                    return CONTINUE;
                end;
            end,

            Shotgunblast = function(p515, p516, p517, p518) -- Line: 3538, Name: Shotgunblast
                -- upvalues: CONTINUE (copy)
                local _ = p515.char;
                local bullettip = p515.shotgun.muz.bullettip;
                local TweenService = game:GetService("TweenService");

                local function rnum(p519, p520) -- Line: 3546
                    return Random.new():NextNumber(p519, p520);
                end;

                local Part = Instance.new("Part");
                Part.Size = Vector3.new(1.2, 1.2, 0.1);
                Part.CFrame = bullettip.CFrame;
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.Material = Enum.Material.Neon;
                Part.Color = Color3.fromRGB(255, 200, 100);
                Part.Transparency = 0.3;
                Part.Parent = workspace.Thrown;
                TweenService:Create(Part, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Size = Vector3.new(2, 2, 0.1),
                    Transparency = 1
                }):Play();
                game:GetService("Debris"):AddItem(Part, 0.2);
                local v521 = game.ReplicatedStorage.Resources.Ring:Clone();
                v521.Size = Vector3.new(1.5, 0.3, 1.5);
                v521.CFrame = bullettip.CFrame * CFrame.Angles(1.5707963267948966, 0, 0);
                v521.Transparency = 0.4;
                v521.Color = Color3.fromRGB(255, 220, 150);
                v521.Parent = workspace.Thrown;
                TweenService:Create(v521, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Size = Vector3.new(3.5, 0.1, 3.5),
                    Transparency = 1
                }):Play();
                game:GetService("Debris"):AddItem(v521, 0.25);

                for i = 1, 8 do
                    local Part2 = Instance.new("Part");
                    Part2.Size = Vector3.new(0.2, 0.2, 1.5);
                    local CFrame2 = bullettip.CFrame;
                    local CFrame_Angles = CFrame.Angles;
                    local v522 = Random.new():NextNumber(-15, 15);
                    local v523 = CFrame2 * CFrame_Angles(0, 0, (math.rad(v522)));
                    local CFrame_Angles2 = CFrame.Angles;
                    local v524 = Random.new():NextNumber(-8, 8);
                    Part2.CFrame = v523 * CFrame_Angles2(math.rad(v524), 0, 0);
                    Part2.Anchored = true;
                    Part2.CanCollide = false;
                    Part2.Material = Enum.Material.Neon;
                    Part2.Color = Color3.fromRGB(255, 230, 180);
                    Part2.Transparency = 0.2;
                    Part2.Parent = workspace;
                    local CFrame3 = Part2.CFrame;
                    local v525 = CFrame3 + CFrame3.lookVector * Random.new():NextNumber(80, 120);
                    TweenService:Create(Part2, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                        CFrame = v525
                    }):Play();
                    task.delay(0.08, function() -- Line: 3599
                        -- upvalues: TweenService (copy), Part2 (copy)
                        TweenService:Create(Part2, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Transparency = 1,
                            Size = Vector3.new(0.05, 0.05, Part2.Size.Z)
                        }):Play();
                    end);
                    game:GetService("Debris"):AddItem(Part2, 0.3);
                    local _ = i;
                end;

                local Part2 = Instance.new("Part");
                Part2.Size = Vector3.new(1, 1, 1);
                Part2.CFrame = bullettip.CFrame + bullettip.CFrame.lookVector * 2;
                Part2.Anchored = true;
                Part2.CanCollide = false;
                Part2.Material = Enum.Material.Neon;
                Part2.Color = Color3.fromRGB(180, 180, 180);
                Part2.Transparency = 0.6;
                Part2.Parent = workspace;
                local SpecialMesh = Instance.new("SpecialMesh");
                SpecialMesh.MeshType = Enum.MeshType.Sphere;
                SpecialMesh.Parent = Part2;
                TweenService:Create(Part2, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Size = Vector3.new(4, 4, 4),
                    Transparency = 1,
                    CFrame = Part2.CFrame + bullettip.CFrame.lookVector * 3
                }):Play();
                game:GetService("Debris"):AddItem(Part2, 0.5);

                return CONTINUE;
            end,

            GunBarrageHit = function(u526, p527, p528, p529) -- Line: 3635, Name: GunBarrageHit
                -- upvalues: RNG (copy), PlayMesh (copy), smartEmit (copy), QuickFX (copy), PlayAttachment (copy), CONTINUE (copy)
                local BlastBreaker = game.ReplicatedStorage.Resources.BlastBreaker;
                local Libraryyyy2 = require(game.ReplicatedStorage.Resources.Libraryyyy2);
                local Crater = require(game.ReplicatedStorage.Resources.Libraryyyy2.Crater);
                local u530 = u526.Final == true;
                local u531 = u530;
                local y = u526.y;
                (function(p532) -- Line: 3646, Name: explode
                    -- upvalues: u530 (ref), u526 (copy), BlastBreaker (copy), y (copy), RNG (ref), PlayMesh (ref), u531 (copy), smartEmit (ref), Libraryyyy2 (copy), Crater (copy), QuickFX (ref), PlayAttachment (ref)
                    if u526.hitsomebody then
                        u530 = false;
                    end;

                    local v533 = u530 and BlastBreaker.ExplosionFX:Clone() or BlastBreaker.BulletHit:Clone();
                    v533:PivotTo(CFrame.new(p532) * CFrame.Angles(0, y, 0));
                    v533.Parent = workspace.Thrown;
                    game.Debris:AddItem(v533, 3);

                    if u530 then
                        local v534 = BlastBreaker.boom:Clone();
                        v534:ScaleTo(RNG:NextNumber(1, 1.12) * 2);

                        if u526.hitsomebody then
                            PlayMesh({
                                Model = v534,
                                Anchor = v533:GetPivot(),
                                Info = TweenInfo.new(0.55, Enum.EasingStyle.Quint),
                                Rider = v533.PrimaryPart
                            });
                        else
                            PlayMesh({
                                Model = v534,
                                Anchor = v533:GetPivot() * CFrame.new(0, -2, -6.5),
                                Info = TweenInfo.new(0.55, Enum.EasingStyle.Quint),
                                Rider = v533.PrimaryPart
                            });
                        end;

                        v533:ScaleTo(0.375);
                    else
                        v533:ScaleTo(RNG:NextNumber(2, 3));
                        local v535 = BlastBreaker.boom:Clone();
                        v535:ScaleTo(RNG:NextNumber(1, 1.12) * 1.5);

                        if u526.hitsomebody then
                            PlayMesh({
                                Model = v535,
                                Anchor = v533:GetPivot(),
                                Info = TweenInfo.new(0.25, Enum.EasingStyle.Quint),
                                Rider = v533.PrimaryPart
                            });
                        else
                            PlayMesh({
                                Model = v535,
                                Anchor = v533:GetPivot() * CFrame.new(0, -2, -6.5),
                                Info = TweenInfo.new(0.25, Enum.EasingStyle.Quint),
                                Rider = v533.PrimaryPart
                            });
                        end;
                    end;

                    if u526.hitsomebody then
                        v533:ScaleTo(u531 and 1.8 or 1.5);
                    end;

                    for _, descendant in pairs(v533:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount") * (u526.hitsomebody and (u531 and 2.35 or 1.75) or 1));
                        end;
                    end;

                    if not u530 or u526.hitsomebody then
                        return;
                    end;

                    Libraryyyy2.Lighting.PointLight({
                        Duration = 1.3,
                        InitialRange = 6,
                        EndRange = 12,
                        InitalBrightness = 8,
                        Parent = v533.PrimaryPart,
                        Color = Color3.fromRGB(255, 132, 24)
                    });
                    Crater.FlyingRocks({
                        Direction = "Up",
                        Amount = 6,
                        MinSize = Vector3.new(0.84000003, 0.84000003, 0.84000003),
                        MaxSize = Vector3.new(1.9200001, 1.9200001, 1.9200001),
                        SpeedMin = 79.19999999999999,
                        SpeedMax = 160.2,
                        SpreadAngle = 43,
                        Lifetime = 0,
                        Drag = 0.2,
                        Bounciness = 0.5,
                        Friction = 0.4,
                        MaxBounces = 4,
                        MinSpeed = 5,
                        FadeTime = 0.5,
                        LandSide = "up",
                        Origin = CFrame.new(p532),
                        Gravity = workspace.Gravity,
                        Parent = workspace:FindFirstChild("Thrown"),

                        done = function(p536) -- Line: 3765, Name: done
                            -- upvalues: QuickFX (ref), BlastBreaker (ref), PlayAttachment (ref)
                            PlayAttachment((QuickFX({
                                FX = BlastBreaker.SmokeBoom,
                                Maid = self._maid,
                                Anchor = p536
                            })));
                        end
                    });
                end)(u526.Origin);

                return CONTINUE;
            end,

            BlastBreakerStart = function(p537, p538, p539, p540) -- Line: 3783, Name: BlastBreakerStart
                -- upvalues: PlayAttachment (copy), RNG (copy), CONTINUE (copy)
                shared._BBActive = (shared._BBActive or 0) + 1;
                local Libraryyyy2 = require(game.ReplicatedStorage.Resources.Libraryyyy2);
                local BlastBreaker = game.ReplicatedStorage.Resources.BlastBreaker;
                local u541 = p537.Char or p537.char;
                local ShotFolder = p537.ShotFolder;

                if not (u541 and (u541.Parent and ShotFolder)) then
                    return;
                end;

                local u542 = {};
                local u543 = {};
                local u544 = nil;
                local RunService = game:GetService("RunService");

                local function ensureGlobalRender() -- Line: 3798
                    -- upvalues: u544 (ref), RunService (copy), u543 (copy)
                    if u544 then
                        return;
                    end;

                    u544 = RunService.RenderStepped:Connect(function(p545) -- Line: 3800
                        -- upvalues: u543 (ref), u544 (ref)
                        for i in pairs(u543) do
                            if i.bind.Parent then
                                i.place(i.predict(), p545);
                            else
                                u543[i] = nil;
                                i.cleanup();
                            end;
                        end;

                        if next(u543) == nil then
                            u544:Disconnect();
                            u544 = nil;
                        end;
                    end);
                end;

                local TweenService = game:GetService("TweenService");
                local Debris = game:GetService("Debris");

                local function _(p546, p547) -- Line: 3818
                    return Random.new():NextNumber(p546, p547);
                end;

                local _ = tonumber(p537.Radius) or 1.6;
                local _ = tonumber(p537.FallForward) or 2.4;
                local u548 = {
                    normal = {
                        dist = tonumber(p537.NormalDistance) or 42.0525,
                        forwardtime = tonumber(p537.NormalForwardTime) or 0.12,
                        falltime = tonumber(p537.NormalFallTime) or 0.19,
                        falldown = tonumber(p537.NormalFallDown) or 4.4
                    },
                    final = {
                        dist = tonumber(p537.FinalDistance) or 49.394999999999996,
                        forwardtime = tonumber(p537.FinalForwardTime) or 0.1,
                        falltime = tonumber(p537.FinalFallTime) or 0.22,
                        falldown = tonumber(p537.FinalFallDown) or 6
                    }
                };
                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, workspace.Built };
                local v549 = nil;

                for _, v in pairs(u541.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://124962465789551" then
                        v549 = v;
                        break;
                    end;
                end;

                local shared__BBThrowFinal = shared._BBThrowFinal;
                local shared__BBThrowNormal = shared._BBThrowNormal;

                if not shared__BBThrowFinal then
                    shared__BBThrowFinal = BlastBreaker.Throw:Clone();

                    for _, child in pairs(shared__BBThrowFinal:GetChildren()) do
                        if child.Name == "WindSmol" then
                            child:SetAttribute("Lifetime", (child:GetAttribute("Lifetime") or 1) * 0.4);
                        end;
                    end;

                    shared._BBThrowFinal = shared__BBThrowFinal;
                end;

                if not shared__BBThrowNormal then
                    shared__BBThrowNormal = BlastBreaker.Throw:Clone();

                    for _, child in pairs(shared__BBThrowNormal:GetChildren()) do
                        child:SetAttribute("Lifetime", (child:GetAttribute("Lifetime") or 1) * 0.4);
                    end;

                    shared._BBThrowNormal = shared__BBThrowNormal;
                end;

                local function u594(u550, u551) -- Line: 3865
                    -- upvalues: u548 (copy), TweenService (copy), Debris (copy), BlastBreaker (copy), u541 (copy), PlayAttachment (ref), RaycastParams_new_ret (copy), shared__BBThrowFinal (ref), shared__BBThrowNormal (ref), Libraryyyy2 (copy), RNG (ref), u543 (copy), u544 (ref), RunService (copy)
                    if not (u550 and u550:IsA("BasePart")) then
                        return;
                    end;

                    local v552 = u550:GetAttribute("Final") == true;

                    if not (v552 and u548.final) then
                        local _ = u548.normal;
                    end;

                    local RideMap = require(game.ReplicatedStorage.Destruction).RideMap;
                    local V = RideMap({
                        V = u550:GetAttribute("Origin")
                    }).V;
                    local Attribute = u550:GetAttribute("Direction");

                    if typeof(V) ~= "Vector3" then
                        V = u550.CFrame.Position;
                    end;

                    if typeof(Attribute) ~= "Vector3" or Attribute.Magnitude <= 0.001 then
                        Attribute = u550.CFrame.LookVector;
                    end;

                    local Unit = Attribute.Unit;

                    if not (v552 and Color3.fromRGB(255, 226, 110)) then
                        Color3.fromRGB(255, 217, 74);
                    end;

                    if not (v552 and Color3.fromRGB(255, 170, 72)) then
                        Color3.fromRGB(255, 156, 58);
                    end;

                    if not (v552 and Color3.fromRGB(255, 232, 130)) then
                        Color3.fromRGB(255, 220, 102);
                    end;

                    local v553 = v552 and 0.7 or 0.58;
                    local v554 = u551 and (u550.CFrame.RightVector * 1.2 or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
                    local v555 = CFrame.new(V + v554 - Unit * v553, V + v554 - Unit * v553 + Unit) * CFrame.new(0, v552 and -0.22 or -0.18, v552 and -0.92 or -0.8);
                    local v556 = game.ReplicatedStorage.Resources.Ring:Clone();
                    v556.Size = v552 and Vector3.new(1.55, 0.9, 1.55) or Vector3.new(1.2, 0.9, 1.2);
                    local CFrame_Angles = CFrame.Angles;
                    local v557 = Random.new():NextNumber(-360, 360);
                    v556.CFrame = v555 * CFrame_Angles(1.5707963267948966, math.rad(v557), 0);
                    v556.Transparency = 0.4;
                    v556.Color = Color3.fromRGB(255, 255, 255);
                    v556.Parent = workspace.Thrown;
                    TweenService:Create(v556, TweenInfo.new(v552 and 0.145 or 0.125, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Transparency = 1,
                        Size = v552 and Vector3.new(3.6, 0.1, 3.6) or Vector3.new(2.5, 0.1, 2.5)
                    }):Play();
                    Debris:AddItem(v556, 0.25);
                    local v558 = BlastBreaker.Shot:Clone();
                    game.Debris:AddItem(v558, 3);
                    v558.Parent = u541.PrimaryPart;
                    v558.WorldCFrame = v556:GetPivot();
                    PlayAttachment(v558);
                    local v559 = game.Workspace:Raycast(u541:GetPivot().Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);

                    if v559 then
                        local _, v560, _ = u541.PrimaryPart.CFrame:ToOrientation();
                        local v561 = CFrame.new(v559.Position) * CFrame.Angles(0, v560, 0);
                        local Position = (v561 * CFrame.new(0, 3, 0)).Position;
                        local workspace_CurrentCamera = workspace.CurrentCamera;

                        if workspace_CurrentCamera then
                            workspace_CurrentCamera = (Position - workspace_CurrentCamera.CFrame.Position).Magnitude > 250;
                        end;

                        if not workspace_CurrentCamera then
                            local v562 = (v552 and shared__BBThrowFinal or shared__BBThrowNormal):Clone();
                            Debris:AddItem(v562, 3);

                            if v552 then
                                Libraryyyy2.MeshEmit:GroupEmit(v562, v561 * CFrame.new(0, 3, 0));
                            else
                                Libraryyyy2.MeshEmit:GroupEmit(v562, v561 * CFrame.new(0, 3, 0) * CFrame.Angles(0, RNG:NextNumber(-4, 4), 0));
                            end;
                        end;
                    end;

                    local PointLight = Instance.new("PointLight");
                    Debris:AddItem(PointLight, 0.2);
                    PointLight.Range = 9;
                    PointLight.Brightness = 6;
                    PointLight.Color = Color3.fromRGB(255, 132, 25);
                    PointLight.Parent = u541.PrimaryPart;
                    TweenService:Create(PointLight, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                        Range = 0,
                        Brightness = 0
                    }):Play();
                    local Color3_fromRGB_ret = Color3.fromRGB(255, 184, 134);
                    local workspace_Thrown = workspace.Thrown;
                    local u563 = {};
                    local v564 = {};
                    local u565 = {};

                    for i = 1, 1 do
                        u563[i] = {};
                        local v566 = 1 - (i - 1) * 0.25;
                        local Color3_new_ret = Color3.new(Color3_fromRGB_ret.R * v566, Color3_fromRGB_ret.G * v566, Color3_fromRGB_ret.B * v566);
                        local v567 = i;

                        for i2 = 1, 1 do
                            local u568 = BlastBreaker.BubbleSphere:Clone();
                            u568.Anchored = true;
                            u568.CanCollide = false;
                            u568.CanQuery = false;
                            u568.CanTouch = false;
                            u568.Material = Enum.Material.Neon;
                            task.delay(1.5, function() -- Line: 3961
                                -- upvalues: u568 (copy)
                                if u568 and u568.Parent then
                                    u568:Destroy();
                                end;
                            end);
                            u568.Color = Color3_new_ret;
                            u568.Size = Vector3.new(1, 1, 1);
                            u568.Transparency = (i2 - 1) / 1;
                            u568.Parent = workspace_Thrown;
                            local v569 = BlastBreaker.Lastwind1:Clone();
                            game.Debris:AddItem(v569, 3);
                            v569:ScaleTo(0.07);
                            v569.Parent = workspace.Thrown;
                            table.insert(v564, v569);
                            local v570 = BlastBreaker.Bullet:Clone();
                            game.Debris:AddItem(v570, 3);
                            v570:ScaleTo(1);
                            table.insert(v564, v570);
                            u563[v567][i2] = {
                                tp = u568,
                                Bullet = v570,
                                LastWind1 = v569
                            };
                            local v571;

                            if v567 == 1 then
                                local PointLight2 = Instance.new("PointLight");
                                PointLight2.Brightness = 1.5;
                                PointLight2.Range = 4;
                                PointLight2.Color = Color3.fromRGB(255, 204, 19);
                                PointLight2.Parent = u568;
                                v571 = i2;
                            else
                                v571 = i2;
                            end;
                        end;
                    end;

                    local u572 = 0;

                    local function updateTrailVisuals(p573) -- Line: 3992
                        -- upvalues: u565 (copy), u563 (copy), RNG (ref)
                        for i = 1, 1 do
                            local v574 = (i - 1) * 0;
                            local v575 = i;

                            for i2 = 1, 1 do
                                local v576 = u565[i2 + v574];
                                local v577 = u565[i2 + v574 + 1] or v576;
                                local v578;

                                if v576 and (v577 and (v576 - v577).Magnitude > 0.01) then
                                    local v579 = (v576 + v577) / 2;
                                    local Magnitude = (v576 - v577).Magnitude;
                                    local v580 = u563[v575][i2];
                                    local tp = v580.tp;

                                    if tp and tp.Parent then
                                        local Vector3_new_ret = Vector3.new(1, 1, Magnitude * 1);
                                        local CFrame_lookAt_ret = CFrame.lookAt(v579, v576);

                                        if not v580.Bullet.Parent then
                                            v580.Bullet.Parent = game.Workspace.Thrown;
                                        end;

                                        local v581 = p573 or CFrame_lookAt_ret;
                                        v580.Bullet:PivotTo(v581 * CFrame.Angles(0, 0, 0));
                                        local LastWind1 = v580.LastWind1;
                                        local v582 = v581 * CFrame.Angles(0, -1.5707963267948966, 0);
                                        local CFrame_Angles2 = CFrame.Angles;
                                        local v583 = RNG:NextNumber(-360, 360);
                                        LastWind1:PivotTo(v582 * CFrame_Angles2(math.rad(v583), 0, 0));
                                        tp.Size = Vector3_new_ret;
                                        tp.CFrame = CFrame_lookAt_ret;
                                        v578 = i2;
                                    else
                                        v578 = i2;
                                    end;
                                else
                                    v578 = i2;
                                end;
                            end;
                        end;
                    end;

                    local function getLiveCF() -- Line: 4022
                        -- upvalues: RideMap (copy), u550 (copy), V (ref), Unit (ref)
                        local V2 = RideMap({
                            V = u550:GetAttribute("CFrame")
                        }).V;

                        if typeof(V2) ~= "CFrame" then
                            V2 = u550.CFrame;
                        end;

                        if typeof(V2) == "CFrame" then
                            return V2;
                        end;

                        return CFrame.new(V, V + Unit);
                    end;

                    local u584 = nil;

                    local function place(p585, p586) -- Line: 4034
                        -- upvalues: u572 (ref), u584 (ref), u565 (copy), updateTrailVisuals (copy)
                        if typeof(p585) ~= "CFrame" then
                            return;
                        end;

                        u572 = u572 + 1;

                        if u584 then
                            if (p585.Position - u584.Position).Magnitude > 7 then
                                u584 = p585;
                            else
                                local v587 = 1 - math.exp(-60 * (p586 or 0.016666666666666666));
                                u584 = u584:Lerp(p585, (math.clamp(v587, 0, 1)));
                            end;
                        else
                            u584 = p585;
                        end;

                        local v588 = u584.Position + u584.LookVector * 0;
                        table.insert(u565, 1, v588);

                        if #u565 == 1 then
                            table.insert(u565, v588 - u584.LookVector * 0.15);
                        end;

                        if #u565 > 2 then
                            table.remove(u565);
                        end;

                        updateTrailVisuals(u584);
                    end;

                    place(getLiveCF());
                    local u589 = nil;
                    local u590 = false;

                    local function cleanvisual() -- Line: 4070
                        -- upvalues: u590 (ref), u589 (ref), u543 (ref), u563 (copy), TweenService (ref)
                        if u590 then
                            return;
                        end;

                        u590 = true;

                        if u589 then
                            u543[u589] = nil;
                        end;

                        for i = 1, 1 do
                            local _ = i;

                            for _, v in ipairs(u563[i]) do
                                local tp = v.tp;

                                if tp and tp.Parent then
                                    tp:Destroy();
                                end;

                                local TweenInfo_new_ret = TweenInfo.new(0.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

                                local function fadeMeshes(p591) -- Line: 4083
                                    -- upvalues: TweenService (ref), TweenInfo_new_ret (copy)
                                    if p591:IsA("BasePart") then
                                        TweenService:Create(p591, TweenInfo_new_ret, {
                                            Transparency = 1
                                        }):Play();
                                    end;

                                    for _, descendant in pairs(p591:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            descendant.Enabled = false;
                                            descendant.TimeScale = 2.5;
                                        elseif descendant:IsA("BasePart") then
                                            TweenService:Create(descendant, TweenInfo_new_ret, {
                                                Transparency = 1
                                            }):Play();
                                        elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
                                            TweenService:Create(descendant, TweenInfo_new_ret, {
                                                Transparency = 1
                                            }):Play();
                                        elseif descendant:IsA("Trail") then
                                            descendant.Enabled = false;
                                            descendant.Lifetime = 0.05;
                                        elseif descendant:IsA("Beam") then
                                            descendant.Enabled = false;
                                        end;
                                    end;
                                end;

                                fadeMeshes(v.LastWind1);
                                fadeMeshes(v.Bullet);
                            end;
                        end;
                    end;

                    u589 = {
                        bind = u550,
                        place = place,
                        cleanup = cleanvisual,
                        predict = getLiveCF
                    };
                    u543[u589] = true;

                    if not u544 then
                        u544 = RunService.RenderStepped:Connect(function(p592) -- Line: 3800
                            -- upvalues: u543 (ref), u544 (ref)
                            for i in pairs(u543) do
                                if i.bind.Parent then
                                    i.place(i.predict(), p592);
                                else
                                    u543[i] = nil;
                                    i.cleanup();
                                end;
                            end;

                            if next(u543) == nil then
                                u544:Disconnect();
                                u544 = nil;
                            end;
                        end);
                    end;

                    task.delay(3, cleanvisual);

                    local function onDone() -- Line: 4116
                        -- upvalues: cleanvisual (copy), u551 (copy), u550 (copy), RideMap (copy)
                        cleanvisual();

                        if u551 then
                            return;
                        end;

                        if not u550:GetAttribute("HitOrigin") then
                            return;
                        end;

                        shared.repfire({
                            Effect = "Gun Barrage Hit",
                            Final = u550:GetAttribute("Final") == true,
                            Origin = RideMap({
                                V = u550:GetAttribute("HitOrigin")
                            }).V,
                            hitsomebody = u550:GetAttribute("HitSomebody") == true,
                            y = u550:GetAttribute("HitY")
                        });
                    end;

                    if u550:GetAttribute("Done") then
                        task.defer(onDone);
                    else
                        local u593 = u550:GetAttributeChangedSignal("Done"):Once(onDone);
                        task.delay(2, function() -- Line: 4134
                            -- upvalues: u593 (ref)
                            if u593 then
                                u593:Disconnect();
                            end;
                        end);
                    end;
                end;

                for _, child in pairs(ShotFolder:GetChildren()) do
                    task.spawn(u594, child, false);
                end;

                local v596 = ShotFolder.ChildAdded:Connect(function(p595) -- Line: 4142
                    -- upvalues: u594 (copy)
                    task.spawn(u594, p595, false);
                end);
                table.insert(u542, v596);
                v549.Stopped:Once(function() -- Line: 4147
                    -- upvalues: u542 (copy), u544 (ref), u543 (copy)
                    for _, v in pairs(u542) do
                        v:Disconnect();
                    end;

                    if u544 then
                        u544:Disconnect();
                        u544 = nil;
                    end;

                    for i in pairs(u543) do
                        i.cleanup();
                    end;

                    table.clear(u543);
                    shared._BBActive = math.max(0, (shared._BBActive or 1) - 1);
                end);

                return CONTINUE;
            end,

            ArmFling = function(u597, p598, p599, p600) -- Line: 4167, Name: ArmFling
                -- upvalues: RNG (copy), CONTINUE (copy)
                local Char = u597.Char;
                local u601 = u597.Delay or 0.3;
                local Dir = u597.Dir;
                local u602 = Char:FindFirstChild(u597.Arms);
                (function() -- Line: 4189, Name: eff
                    -- upvalues: u602 (ref), Char (copy), Dir (copy), u597 (copy), RNG (ref), u601 (copy)
                    if u602 then
                        local Model = Instance.new("Model");
                        game.Debris:AddItem(Model, 6);
                        Model.Parent = workspace.Thrown;
                        Instance.new("Humanoid").Parent = Model;
                        Char:FindFirstChildOfClass("Shirt"):Clone().Parent = Model;
                        u602.Transparency = 1;
                        local u603 = u602:Clone();
                        u603:ClearAllChildren();
                        u603.Transparency = 0;
                        u603.Parent = Model;
                        u603.CanCollide = true;
                        u603.CollisionGroup = "nocol";
                        u603.Anchored = false;
                        u603.CFrame = u602.CFrame;
                        local lookVector = Char.Torso.CFrame.lookVector;

                        if Dir then
                            lookVector = Dir;
                        end;

                        local math_random_ret = math.random(-15, -2);
                        local math_random_ret2 = math.random(-3, 4);
                        Vector3.new(math_random_ret, math_random_ret2, math.random(-3, 4));
                        local BodyVelocity = Instance.new("BodyVelocity");
                        BodyVelocity.MaxForce = Vector3.new(400000, 400000, 400000);
                        local v604 = lookVector * math.random(20, 30);
                        local math_random_ret3 = math.random(8, 15);
                        BodyVelocity.Velocity = v604 + Vector3.new(0, math_random_ret3, 0);
                        BodyVelocity.Parent = u603;
                        local BodyAngularVelocity = Instance.new("BodyAngularVelocity");
                        BodyAngularVelocity.MaxTorque = Vector3.new(40000, 40000, 40000);
                        local math_random_ret4 = math.random(-8, 8);
                        local math_random_ret5 = math.random(-8, 8);
                        BodyAngularVelocity.AngularVelocity = Vector3.new(math_random_ret4, math_random_ret5, math.random(-8, 8));
                        BodyAngularVelocity.Parent = u603;
                        game.Debris:AddItem(BodyAngularVelocity, 0.15);
                        game.Debris:AddItem(BodyVelocity, 0.15);

                        if u597.Model then
                            local v605 = u597.Model:FindFirstChild("Weapon") or u597.Model:FindFirstChild("Weapon2");
                            local v606 = v605:GetPivot():ToObjectSpace(u602:GetPivot());
                            u597.Model.Parent = Model;
                            u597.Motor:Destroy("");
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = v605;
                            Weld.Part1 = u603;
                            Weld.C0 = v606;
                            Weld.Parent = v605;
                        end;

                        task.delay(3, function() -- Line: 4263
                            -- upvalues: u603 (copy), u597 (ref)
                            game:GetService("TweenService"):Create(u603, TweenInfo.new(0.5), {
                                Transparency = 1
                            }):Play();

                            if u597.Model then
                                u597.Model:Destroy();
                            end;
                        end);

                        local function arm(p607) -- Line: 4274
                            -- upvalues: Char (ref), RNG (ref), u602 (ref)
                            local v608 = {};
                            p607.Transparency = 1;
                            local u609 = game.ReplicatedStorage.Resources.ArmRegen:Clone();
                            table.insert(v608, u609);
                            game.Debris:AddItem(u609, 5);
                            u609.Parent = Char;
                            local v610 = u609:FindFirstChildOfClass("Motor6D");
                            table.insert(v608, v610);
                            v610.Part0 = p607;
                            v610.Part1 = u609.PrimaryPart;
                            v610.Parent = p607;
                            local Animation = Instance.new("Animation");
                            Animation.AnimationId = "rbxassetid://137861991348293";
                            local v611 = Char.Humanoid:LoadAnimation(Animation);
                            v611:Play();
                            v611:AdjustSpeed(RNG:NextNumber(0.9, 1.2));
                            local u612 = nil;
                            u612 = v611:GetMarkerReachedSignal("done"):Connect(function() -- Line: 4303
                                -- upvalues: u612 (ref), u609 (copy), u602 (ref)
                                u612:Disconnect();

                                for _, descendant in pairs(u609:GetDescendants()) do
                                    if descendant:IsA("BasePart") then
                                        game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                            Transparency = 1
                                        }):Play();
                                    end;
                                end;

                                game:GetService("TweenService"):Create(u602, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
                                    Transparency = 0
                                }):Play();
                                game.Debris:AddItem(ongbind, 0.11);
                            end);
                            shared.sfx({
                                SoundId = "rbxassetid://71793661471749",
                                Volume = 1.35,
                                Parent = p607,
                                PlaybackSpeed = Random.new():NextNumber(0.6, 1.375)
                            }):Play();
                            task.delay(3, function() -- Line: 4326
                                -- upvalues: u612 (ref)
                                u612:Disconnect();
                            end);
                        end;

                        task.delay(u601, function() -- Line: 4333
                            -- upvalues: arm (copy), u602 (ref)
                            arm(u602);
                        end);
                    end;
                end)();

                return CONTINUE;
            end,

            Tweenroll = function(p613, p614, p615, p616) -- Line: 4346, Name: Tweenroll
                -- upvalues: CONTINUE (copy)
                game:GetService("TweenService"):Create(p613.sfx, TweenInfo.new(p613.time, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    RollOffMaxDistance = p613.dist
                }):Play();

                if p613.sfx.Parent:IsA("Attachment") then
                    game:GetService("TweenService"):Create(p613.sfx.Parent, TweenInfo.new(p613.time, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        CFrame = p613.sfx.Parent.CFrame * CFrame.new(0, 25, 0)
                    }):Play();
                end;

                return CONTINUE;
            end,

            Animbindmovement = function(p617, p618, u619, p620) -- Line: 4363, Name: Animbindmovement
                -- upvalues: CONTINUE (copy)
                local custom = p617.custom;
                local v621 = tick();
                local u625 = {
                    mechfourthmove = function() -- Line: 4367
                        -- upvalues: u619 (copy)
                        local BodyVelocity = Instance.new("BodyVelocity");
                        BodyVelocity.Velocity = Vector3.new(0, 600, 0);
                        BodyVelocity.MaxForce = Vector3.new(0, 90000, 0);
                        BodyVelocity.Parent = u619.Torso;
                        game.Debris:AddItem(BodyVelocity, 5);
                        local u622 = tick();
                        local u623 = 0.985;
                        task.delay(0.8, function() -- Line: 4377
                            -- upvalues: u623 (ref)
                            u623 = 0.9725;
                        end);
                        local u624 = nil;
                        u624 = shared.loop(function() -- Line: 4381
                            -- upvalues: BodyVelocity (copy), u622 (copy), u624 (ref), u623 (ref)
                            if not (BodyVelocity and (BodyVelocity.Parent and tick() - u622 <= 5)) then
                                return u624();
                            end;

                            local math_clamp_ret = math.clamp(BodyVelocity.Velocity.Y * u623, -100, 600);
                            BodyVelocity.Velocity = Vector3.new(0, math_clamp_ret, 0);
                        end);
                    end
                };
                local v626 = false;

                while true do
                    task.wait();

                    for _, v in pairs(p617.controller:GetPlayingAnimationTracks()) do
                        if v.Animation.AnimationId == p617.Animation then
                            v:GetMarkerReachedSignal(p617.keyframe):Once(function() -- Line: 4399
                                -- upvalues: u625 (copy), custom (copy)
                                return u625[custom]();
                            end);
                            v626 = true;
                        end;
                    end;

                    if tick() - v621 >= 0.35 or v626 then
                        return CONTINUE;
                    end;
                end;
            end
        };
    end)(),
    (function(...) -- Line: 4413
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local ts = Shared.ts;
        local smartEmit = Shared.smartEmit;
        local PlayTween = Shared.PlayTween;
        local PlayMesh = Shared.PlayMesh;
        local LifeScale = Shared.LifeScale;
        local QuickFX = Shared.QuickFX;
        local PlayAttachment = Shared.PlayAttachment;
        local Able = Shared.Able;
        local emulateEnvironment = Shared.emulateEnvironment;

        return {
            CyborgInteraction = function(u627, p628, p629, p630) -- Line: 4433, Name: CyborgInteraction
                -- upvalues: smartEmit (copy), Shared (copy), CONTINUE (copy)
                local char = u627.char;
                local otherchar = u627.otherchar;
                local math_rad = math.rad;
                local CFrame_new = CFrame.new;
                local CFrame_Angles = CFrame.Angles;
                local Vector3_new = Vector3.new;
                local CollectionService = game:GetService("CollectionService");
                local TweenService = game:GetService("TweenService");
                local Debris = game:GetService("Debris");
                local workspace_Thrown = workspace.Thrown;
                local CyborgClash = game.ReplicatedStorage.Resources.CyborgClash;
                local Resources = game.ReplicatedStorage.Resources;
                local Threads = require(Resources.Threads);
                local Connections = require(Resources.Connections);
                local u631 = {};
                local u632 = {};
                TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                local u633 = {};

                local function getTI(p634, p635, p636) -- Line: 4462
                    -- upvalues: u633 (copy)
                    local v637 = p634 .. "_" .. tostring(p635) .. "_" .. tostring(p636);
                    local v638 = u633[v637];

                    if not v638 then
                        v638 = TweenInfo.new(p634 / 60, p635, p636);
                        u633[v637] = v638;
                    end;

                    return v638;
                end;

                local function toSeconds(p639: number) -- Line: 4474
                    return p639 / 60;
                end;

                local function getRelativeCFrame(p640, p641, p642) -- Line: 4478
                    -- upvalues: CFrame_new (copy), CFrame_Angles (copy), math_rad (copy)
                    return p640 * CFrame_new(p641) * CFrame_Angles(math_rad(p642.X), math_rad(p642.Y), (math_rad(p642.Z)));
                end;

                local function toggleVisuals(p643: any, p644: boolean) -- Line: 4482
                    if not p643 then
                        return;
                    end;

                    for _, descendant in ipairs(p643:GetDescendants()) do
                        local ClassName = descendant.ClassName;

                        if ClassName == "ParticleEmitter" or ClassName == "Trail" then
                            descendant.Enabled = p644;
                        end;
                    end;
                end;

                local function emitAll(p645) -- Line: 4490
                    -- upvalues: smartEmit (ref)
                    if not p645 then
                        return;
                    end;

                    for _, descendant in ipairs(p645:GetDescendants()) do
                        if descendant.ClassName == "ParticleEmitter" then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                        end;
                    end;
                end;

                local function getAnimationTrack() -- Line: 4497
                    -- upvalues: char (copy), u627 (copy)
                    local PlayingAnimationTracks = char.Humanoid:GetPlayingAnimationTracks();
                    local animsent = u627.animsent;

                    for i = 1, #PlayingAnimationTracks do
                        local v646 = PlayingAnimationTracks[i];

                        if v646.Animation.AnimationId == animsent then
                            return v646;
                        end;

                        local _ = i;
                    end;

                    return nil;
                end;

                local function playTween(p647, p648) -- Line: 4509
                    -- upvalues: u632 (copy)
                    local v649 = u632[p647];

                    if not v649 then
                        v649 = {};
                        u632[p647] = v649;
                    end;

                    v649[#v649 + 1] = p648;
                    p648:Play();

                    return p648;
                end;

                local function cancelTweens(p650) -- Line: 4520
                    -- upvalues: u632 (copy)
                    local v651 = u632[p650];

                    if v651 then
                        for i = 1, #v651 do
                            v651[i]:Cancel();
                            local _ = i;
                        end;

                        u632[p650] = nil;
                    end;
                end;

                local HumanoidRootPart = otherchar:FindFirstChild("HumanoidRootPart");
                local HumanoidRootPart2 = char:FindFirstChild("HumanoidRootPart");

                if not (HumanoidRootPart and HumanoidRootPart2) then
                    return;
                end;

                local PlayingAnimationTracks = char.Humanoid:GetPlayingAnimationTracks();
                local animsent = u627.animsent;
                local v652;

                for i = 1, #PlayingAnimationTracks do
                    v652 = PlayingAnimationTracks[i];

                    if v652.Animation.AnimationId == animsent then
                        break;
                    end;

                    local _ = i;
                end;

                v652 = nil;

                if v652 then
                    local Torso = char:FindFirstChild("Torso");
                    local u653 = char:FindFirstChild("Right Arm");
                    local u654 = char:FindFirstChild("Left Arm");
                    local u655 = `{otherchar.Name} - SaitamaVsGenos`;
                    local u656 = `{otherchar.Name}_SaitamaGenos_AttachedFX`;
                    local u657 = `{char.Name} - Genos_GenosUlt1Fx`;
                    local u658 = `{char.Name} - Genos_GenosUlt2Fx`;
                    local u659 = `{char.Name} - Genos_TorsoBoostFx`;
                    local u660 = `{char.Name} - Genos_TrailFx`;
                    local Folder = Instance.new("Folder");
                    Folder.Name = `{otherchar.Name}_RunningVFX`;
                    Folder.Parent = workspace_Thrown;
                    u631[u655] = Folder;
                    local u661 = nil;

                    local function getAimCF() -- Line: 4559
                        -- upvalues: u661 (ref), HumanoidRootPart (copy), HumanoidRootPart2 (copy)
                        if u661 then
                            return u661;
                        end;

                        return CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                    end;

                    local function spawnFx(p662, p663, p664, p665) -- Line: 4566
                        -- upvalues: CyborgClash (copy), u661 (ref), HumanoidRootPart (copy), HumanoidRootPart2 (copy), CFrame_new (copy), CFrame_Angles (copy), math_rad (copy), Folder (copy), emitAll (copy), Debris (copy)
                        local v666 = CyborgClash[p662]:Clone();
                        local v667;

                        if u661 then
                            v667 = u661;
                        else
                            v667 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                        end;

                        local v668 = v667 * CFrame_new(p663) * CFrame_Angles(math_rad(p664.X), math_rad(p664.Y), (math_rad(p664.Z)));

                        if v666:IsA("BasePart") then
                            v666.CFrame = v668;
                        elseif v666:IsA("Model") then
                            v666:PivotTo(v668);
                        end;

                        v666.Parent = Folder;
                        emitAll(v666);

                        if p665 then
                            Debris:AddItem(v666, p665);
                        end;

                        return v666;
                    end;

                    local function attachFx(p669, p670, p671) -- Line: 4580
                        -- upvalues: CyborgClash (copy), CollectionService (copy), u656 (copy), Debris (copy)
                        if not (p670 and p670.Parent) then
                            return nil;
                        end;

                        local v672 = CyborgClash[p669]:Clone();
                        v672.Parent = p670;
                        local Weld = v672:FindFirstChild("Weld");
                        local v673 = Weld or Instance.new("WeldConstraint", v672);

                        if Weld then
                            v673.Part0 = p670;
                            v673.Part1 = v672;
                        else
                            v673.Part0 = p670;
                            v673.Part1 = v672;
                            v672.CFrame = p670.CFrame;
                        end;

                        CollectionService:AddTag(v672, u656);

                        if p671 then
                            Debris:AddItem(v672, p671);
                        end;

                        return v672;
                    end;

                    local function setParticleState(p674, p675) -- Line: 4600
                        if not p674 then
                            return;
                        end;

                        for _, descendant in ipairs(p674:GetDescendants()) do
                            if descendant.ClassName == "ParticleEmitter" then
                                descendant.Enabled = p675;
                            end;
                        end;
                    end;

                    local Character = game.Players.LocalPlayer.Character;

                    local function mutualshake(p676) -- Line: 4634
                        -- upvalues: otherchar (copy), Character (copy), char (copy)
                        if otherchar ~= Character then
                            local _ = char == Character;
                        end;
                    end;

                    local function camshakeIfMe(p677) -- Line: 4640
                        -- upvalues: u627 (copy), Shared (ref)
                        if u627.otherchar == game.Players.LocalPlayer.Character then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = p677
                            });
                        end;
                    end;

                    task.delay(6.3, function() -- Line: 4646
                        -- upvalues: otherchar (copy), Character (copy), char (copy)
                        if otherchar ~= Character then
                            local _ = char == Character;
                        end;
                    end);
                    tick();

                    local function Cancel() -- Line: 4609
                        -- upvalues: Connections (copy), u655 (copy), Threads (copy), u632 (copy), u631 (copy), Debris (copy), CollectionService (copy), u656 (copy)
                        Connections:DisconnectKey(u655);
                        Threads:CancelKey(u655);
                        local v678 = u655;
                        local v679 = u632[v678];

                        if v679 then
                            for i = 1, #v679 do
                                v679[i]:Cancel();
                                local _ = i;
                            end;

                            u632[v678] = nil;
                        end;

                        local v680 = u631[u655];

                        if v680 then
                            for _, descendant in ipairs(v680:GetDescendants()) do
                                local ClassName = descendant.ClassName;

                                if ClassName == "ParticleEmitter" or ClassName == "Trail" then
                                    descendant.Enabled = false;
                                end;
                            end;

                            Debris:AddItem(v680, 3);
                            u631[u655] = nil;
                        end;

                        for _, v in ipairs(CollectionService:GetTagged(u656)) do
                            if v and v.Parent then
                                v:Destroy();
                            end;
                        end;
                    end;

                    local u681 = 0;

                    for i, v in pairs({
                        [7.313977241516113] = function() -- Line: 4654
                            -- upvalues: spawnFx (copy), CollectionService (copy), u657 (copy)
                            spawnFx("GenosUlt1", Vector3.new(0.06, -2.999, 0.167), Vector3.new(179.9, 0, -180), 3);
                            local v682 = spawnFx("GenosUlt1enable", Vector3.new(0.06, -2.999, 0.167), Vector3.new(179.9, 0, -180));

                            if v682 then
                                for _, descendant in ipairs(v682:GetDescendants()) do
                                    if descendant.ClassName == "ParticleEmitter" then
                                        descendant.Enabled = true;
                                    end;
                                end;
                            end;

                            CollectionService:AddTag(v682, u657);
                        end,

                        [8.066577434539795] = function() -- Line: 4661
                            -- upvalues: spawnFx (copy), CollectionService (copy), u658 (copy), u657 (copy), Debris (copy), attachFx (copy), Torso (copy)
                            spawnFx("GenosUlt2", Vector3.new(0.06, -3, -0.301), Vector3.new(179.9, 0, -180), 4);
                            local v683 = spawnFx("GenosUlt2eneble", Vector3.new(0.06, -3, -0.301), Vector3.new(179.9, 0, -180));

                            if v683 then
                                for _, descendant in ipairs(v683:GetDescendants()) do
                                    if descendant.ClassName == "ParticleEmitter" then
                                        descendant.Enabled = true;
                                    end;
                                end;
                            end;

                            CollectionService:AddTag(v683, u658);

                            for _, v in ipairs(CollectionService:GetTagged(u657)) do
                                local v684;

                                if v then
                                    v684 = v;

                                    for _, descendant in ipairs(v:GetDescendants()) do
                                        if descendant.ClassName == "ParticleEmitter" then
                                            descendant.Enabled = false;
                                        end;
                                    end;
                                else
                                    v684 = v;
                                end;

                                Debris:AddItem(v684, 3);
                            end;

                            local v685 = attachFx("jet", Torso);

                            if v685 then
                                if not v685 then
                                    return;
                                end;

                                for _, descendant in ipairs(v685:GetDescendants()) do
                                    if descendant.ClassName == "ParticleEmitter" then
                                        descendant.Enabled = true;
                                    end;
                                end;
                            end;
                        end,

                        [8.26606035232544] = function() -- Line: 4676
                            -- upvalues: spawnFx (copy), u627 (copy), Shared (ref)
                            spawnFx("saitamault1", Vector3.new(0.438, 0.125, -20.772), Vector3.new(179.9, 0, -180), 2);

                            if u627.otherchar == game.Players.LocalPlayer.Character then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 1
                                });
                            end;
                        end,

                        [8.71384572982788] = function() -- Line: 4680
                            -- upvalues: spawnFx (copy), u627 (copy), Shared (ref)
                            spawnFx("saitamault1", Vector3.new(0.438, 0.125, -20.772), Vector3.new(179.9, 0, -180), 2);

                            if u627.otherchar == game.Players.LocalPlayer.Character then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 1
                                });
                            end;
                        end,

                        [9.333889961242676] = function() -- Line: 4684
                            -- upvalues: spawnFx (copy), u627 (copy), Shared (ref)
                            spawnFx("saitamault2", Vector3.new(0.438, 0.125, -20.772), Vector3.new(179.9, 0, -180), 2);

                            if u627.otherchar == game.Players.LocalPlayer.Character then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 4
                                });
                            end;
                        end,

                        [9.81221866607666] = function() -- Line: 4688
                            -- upvalues: spawnFx (copy), CollectionService (copy), u658 (copy), Debris (copy), Torso (copy)
                            spawnFx("GenosUlt3", Vector3.new(0.06, -3, -0.301), Vector3.new(179.9, 0, -180), 5);

                            for _, v in ipairs(CollectionService:GetTagged(u658)) do
                                local v686;

                                if v then
                                    v686 = v;

                                    for _, descendant in ipairs(v:GetDescendants()) do
                                        if descendant.ClassName == "ParticleEmitter" then
                                            descendant.Enabled = false;
                                        end;
                                    end;
                                else
                                    v686 = v;
                                end;

                                Debris:AddItem(v686, 5);
                            end;

                            local v687 = Torso and Torso:FindFirstChild("jet");

                            if v687 then
                                if v687 then
                                    for _, descendant in ipairs(v687:GetDescendants()) do
                                        if descendant.ClassName == "ParticleEmitter" then
                                            descendant.Enabled = false;
                                        end;
                                    end;
                                end;

                                Debris:AddItem(v687, 1);
                            end;
                        end
                    }) do
                        task.delay(i, function() -- Line: 4705
                            -- upvalues: u627 (copy), Cancel (copy), v (copy)
                            if u627.bind and u627.bind.Parent then
                                return v();
                            end;

                            return Cancel();
                        end);
                    end;

                    Connections:Add(u655, v652.KeyframeReached:Connect(function(p688) -- Line: 4713
                        -- upvalues: u681 (ref), u627 (copy), Cancel (copy), spawnFx (copy), otherchar (copy), Character (copy), char (copy), CyborgClash (copy), char (copy), u659 (copy), u660 (copy), CollectionService (copy), u656 (copy), Threads (copy), u655 (copy), u661 (ref), HumanoidRootPart (copy), HumanoidRootPart2 (copy), CFrame_new (copy), CFrame_Angles (copy), TweenService (copy), u633 (copy), u632 (copy), toggleVisuals (copy), Debris (copy), Vector3_new (copy), emitAll (copy), attachFx (copy), Torso (copy), u653 (copy), u654 (copy)
                        u681 = u681 + 1;

                        if not (u627.bind and u627.bind.Parent) then
                            return Cancel();
                        end;

                        if p688 ~= "Event1" then
                            if p688 == "Event2" then
                                spawnFx("impact1", Vector3.new(-0.086, 0.272, -6.663), Vector3.new(179.9, 0, -180), 3);

                                if otherchar ~= Character and char == Character then
                                    return;
                                end;
                            else
                                if p688 == "Event3" then
                                    for _, v in ipairs(CollectionService:GetTagged(u659)) do
                                        for _, descendant in ipairs(v:GetDescendants()) do
                                            if descendant.ClassName == "ParticleEmitter" then
                                                Threads:Run(u655, function() -- Line: 5081
                                                    -- upvalues: descendant (copy)
                                                    task.wait(descendant:GetAttribute("EmitDelay") or 0);
                                                    descendant.Enabled = false;
                                                end);
                                            end;
                                        end;
                                    end;

                                    return;
                                end;

                                if p688 == "Event4" then
                                    local v689 = attachFx("Flash1", Torso);

                                    if v689 then
                                        if not v689 then
                                            return;
                                        end;

                                        for _, descendant in ipairs(v689:GetDescendants()) do
                                            if descendant.ClassName == "ParticleEmitter" then
                                                descendant.Enabled = true;
                                            end;
                                        end;

                                        return;
                                    end;
                                else
                                    if p688 == "Event5" then
                                        for _, v in ipairs(CollectionService:GetTagged(u660)) do
                                            for _, descendant in ipairs(v:GetDescendants()) do
                                                if descendant.ClassName == "Trail" then
                                                    descendant.Enabled = false;
                                                end;
                                            end;
                                        end;

                                        return;
                                    end;

                                    if p688 == "Event6" then
                                        spawnFx("Boost2", Vector3.new(-0.333, -0.122, -23.312), Vector3.new(179.9, 0, -180), 2.5);

                                        return;
                                    end;

                                    if p688 == "Event7" then
                                        local v690 = Torso and Torso:FindFirstChild("Flash1");

                                        if not v690 then
                                            return;
                                        end;

                                        for _, descendant in ipairs(v690:GetDescendants()) do
                                            if descendant.ClassName == "ParticleEmitter" then
                                                descendant.Enabled = false;
                                            end;
                                        end;

                                        return;
                                    end;

                                    if p688 == "Event8" then
                                        spawnFx("Boost1", Vector3.new(0.032, -0.79, -12.287), Vector3.new(179.9, 0, -180), 2.5);
                                        local u691 = spawnFx("speed", Vector3.new(0.187, 0.663, -10.597), Vector3.new(179.9, 0, -180), 2.5);

                                        if u691 then
                                            for _, descendant in ipairs(u691:GetDescendants()) do
                                                if descendant.ClassName == "ParticleEmitter" then
                                                    descendant.Enabled = true;
                                                end;
                                            end;
                                        end;

                                        Threads:Run(u655, function() -- Line: 5110
                                            -- upvalues: u691 (copy)
                                            task.wait(0.11666666666666667);
                                            local v692 = u691;

                                            if not v692 then
                                                return;
                                            end;

                                            for _, descendant in ipairs(v692:GetDescendants()) do
                                                if descendant.ClassName == "ParticleEmitter" then
                                                    descendant.Enabled = false;
                                                end;
                                            end;
                                        end);

                                        return;
                                    end;

                                    if p688 == "Event10" then
                                        spawnFx("Fall1", Vector3.new(-1.091, -2.968, 10.317), Vector3.new(179.9, 0, -180), 2.5);

                                        return;
                                    end;

                                    if p688 == "Event11" then
                                        local v693 = Torso and Torso:FindFirstChild("Flash1");

                                        if v693 then
                                            for _, descendant in ipairs(v693:GetDescendants()) do
                                                if descendant.ClassName == "ParticleEmitter" then
                                                    descendant.Enabled = true;
                                                end;
                                            end;
                                        end;

                                        local v694 = attachFx("PRERIGHTARM", u653);

                                        if v694 then
                                            if not v694 then
                                                return;
                                            end;

                                            for _, descendant in ipairs(v694:GetDescendants()) do
                                                if descendant.ClassName == "ParticleEmitter" then
                                                    descendant.Enabled = true;
                                                end;
                                            end;

                                            return;
                                        end;
                                    elseif p688 == "Event12" then
                                        local v695 = attachFx("PRERIGHTARMFULL", u653, 2);

                                        if v695 then
                                            emitAll(v695);

                                            return;
                                        end;
                                    else
                                        if p688 == "Event13" then
                                            local v696 = u653 and u653:FindFirstChild("PRERIGHTARM");

                                            if v696 then
                                                if v696 then
                                                    for _, descendant in ipairs(v696:GetDescendants()) do
                                                        if descendant.ClassName == "ParticleEmitter" then
                                                            descendant.Enabled = false;
                                                        end;
                                                    end;
                                                end;

                                                Debris:AddItem(v696, 1);
                                            end;

                                            local v697 = Torso and Torso:FindFirstChild("Flash1");

                                            if v697 then
                                                for _, descendant in ipairs(v697:GetDescendants()) do
                                                    if descendant.ClassName == "ParticleEmitter" then
                                                        descendant.Enabled = false;
                                                    end;
                                                end;
                                            end;

                                            spawnFx("Boost3", Vector3.new(0.031, -0.744, 9.945), Vector3.new(-0.1, -8.6, -0), 2);
                                            spawnFx("Boostsmoke", Vector3.new(-1.091, -2.98, 4.922), Vector3.new(179.9, 0, -180), 2);

                                            return;
                                        end;

                                        if p688 == "Event14" then
                                            for _, v in ipairs(CollectionService:GetTagged(u660)) do
                                                for _, descendant in ipairs(v:GetDescendants()) do
                                                    if descendant.ClassName == "Trail" then
                                                        descendant.Enabled = true;
                                                    end;
                                                end;
                                            end;

                                            return;
                                        end;

                                        if p688 == "Event15" then
                                            local v698 = Torso and Torso:FindFirstChild("Flash1");

                                            if not v698 then
                                                return;
                                            end;

                                            for _, descendant in ipairs(v698:GetDescendants()) do
                                                if descendant.ClassName == "ParticleEmitter" then
                                                    descendant.Enabled = true;
                                                end;
                                            end;

                                            return;
                                        end;

                                        if p688 == "Event16" then
                                            spawnFx("kick1", Vector3.new(-0.438, 0.232, 1.57), Vector3.new(179.9, 0, -180), 1);

                                            return;
                                        end;

                                        if p688 == "Event17" then
                                            spawnFx("Boostsmoke2", Vector3.new(-1.091, -2.995, -2.594), Vector3.new(179.9, 0, -180), 2);

                                            return;
                                        end;

                                        if p688 == "Event18" then
                                            spawnFx("Boost4", Vector3.new(0.242, -0.768, -1.655), Vector3.new(-0.1, -1, 0), 2);

                                            return;
                                        end;

                                        if p688 == "Event19" then
                                            local v699 = Torso and Torso:FindFirstChild("Flash1");

                                            if not v699 then
                                                return;
                                            end;

                                            for _, descendant in ipairs(v699:GetDescendants()) do
                                                if descendant.ClassName == "ParticleEmitter" then
                                                    descendant.Enabled = false;
                                                end;
                                            end;

                                            return;
                                        end;

                                        if p688 == "Event20" then
                                            spawnFx("kick2", Vector3.new(-0.009, -2.524, -11.755), Vector3.new(179.9, 0, -180), 1);

                                            return;
                                        end;

                                        if p688 == "Event21" then
                                            spawnFx("legswing", Vector3.new(-0.221, -2.524, -11.562), Vector3.new(179.9, 0, -180), 1);

                                            return;
                                        end;

                                        if p688 == "Event22" then
                                            spawnFx("slap", Vector3.new(-0.166, 1.018, -8.815), Vector3.new(179.9, 0, -180), 2);

                                            return;
                                        end;

                                        if p688 == "Event23" then
                                            spawnFx("slap", Vector3.new(-0.166, 1.018, -8.815), Vector3.new(179.9, 0, -180), 2);

                                            return;
                                        end;

                                        if p688 == "Event24" then
                                            for _, v in ipairs(CollectionService:GetTagged(u660)) do
                                                for _, descendant in ipairs(v:GetDescendants()) do
                                                    if descendant.ClassName == "Trail" then
                                                        descendant.Enabled = false;
                                                    end;
                                                end;
                                            end;

                                            if otherchar ~= Character and char == Character then
                                                return;
                                            end;
                                        elseif p688 == "Event25" then
                                            local v700 = attachFx("LeftArmCharge", u654);

                                            if v700 then
                                                if not v700 then
                                                    return;
                                                end;

                                                for _, descendant in ipairs(v700:GetDescendants()) do
                                                    if descendant.ClassName == "ParticleEmitter" then
                                                        descendant.Enabled = true;
                                                    end;
                                                end;

                                                return;
                                            end;
                                        elseif p688 == "Event26" then
                                            local v701 = u654 and u654:FindFirstChild("LeftArmCharge");

                                            if v701 then
                                                for _, descendant in ipairs(v701:GetDescendants()) do
                                                    if descendant.ClassName == "ParticleEmitter" then
                                                        descendant.Enabled = false;
                                                    end;
                                                end;
                                            end;

                                            spawnFx("shot", Vector3.new(1.295, -0.084, -7.763), Vector3.new(179.9, 0, -180), 1.5);

                                            if otherchar ~= Character and char == Character then
                                                return;
                                            end;
                                        elseif p688 == "Event27" then
                                            local v702 = attachFx("RightArmCharge", u653);

                                            if v702 then
                                                if not v702 then
                                                    return;
                                                end;

                                                for _, descendant in ipairs(v702:GetDescendants()) do
                                                    if descendant.ClassName == "ParticleEmitter" then
                                                        descendant.Enabled = true;
                                                    end;
                                                end;

                                                return;
                                            end;
                                        else
                                            if p688 == "Event28" then
                                                spawnFx("shot2", Vector3.new(0.653, 0.323, -8.059), Vector3.new(179.9, 0, -180), 1.5);

                                                return;
                                            end;

                                            if p688 == "Event29" then
                                                local v703 = u653 and u653:FindFirstChild("RightArmCharge");

                                                if v703 then
                                                    for _, descendant in ipairs(v703:GetDescendants()) do
                                                        if descendant.ClassName == "ParticleEmitter" then
                                                            descendant.Enabled = false;
                                                        end;
                                                    end;
                                                end;

                                                if otherchar ~= Character and char == Character then
                                                    return;
                                                end;
                                            else
                                                if p688 == "Event30" then
                                                    local v704 = u654 and u654:FindFirstChild("LeftArmCharge");

                                                    if v704 then
                                                        for _, descendant in ipairs(v704:GetDescendants()) do
                                                            if descendant.ClassName == "ParticleEmitter" then
                                                                descendant.Enabled = true;
                                                            end;
                                                        end;
                                                    end;

                                                    u661 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);

                                                    return;
                                                end;

                                                if p688 == "Event31" then
                                                    local v705 = u654 and u654:FindFirstChild("LeftArmCharge");

                                                    if v705 then
                                                        if v705 then
                                                            for _, descendant in ipairs(v705:GetDescendants()) do
                                                                if descendant.ClassName == "ParticleEmitter" then
                                                                    descendant.Enabled = false;
                                                                end;
                                                            end;
                                                        end;

                                                        Debris:AddItem(v705, 1);
                                                    end;

                                                    spawnFx("shot3", Vector3.new(2.402, 0.479, -11.785), Vector3.new(179.9, 0, -180), 1.5);

                                                    if otherchar ~= Character and char == Character then
                                                        return;
                                                    end;
                                                else
                                                    if p688 == "Event33" then
                                                        local v706 = u653 and u653:FindFirstChild("RightArmCharge");

                                                        if not v706 then
                                                            return;
                                                        end;

                                                        for _, descendant in ipairs(v706:GetDescendants()) do
                                                            if descendant.ClassName == "ParticleEmitter" then
                                                                descendant.Enabled = true;
                                                            end;
                                                        end;

                                                        return;
                                                    end;

                                                    if p688 == "Event34" then
                                                        local v707 = u653 and u653:FindFirstChild("RightArmCharge");

                                                        if not v707 then
                                                            return;
                                                        end;

                                                        for _, descendant in ipairs(v707:GetDescendants()) do
                                                            if descendant.ClassName == "ParticleEmitter" then
                                                                descendant.Enabled = false;
                                                            end;
                                                        end;

                                                        return;
                                                    end;

                                                    if p688 == "Event36" then
                                                        return;
                                                    end;

                                                    if p688 == "Event37" then
                                                        return;
                                                    end;

                                                    if p688 == "Event38" then
                                                        return;
                                                    end;

                                                    if p688 == "Event39" then
                                                        return;
                                                    end;

                                                    if p688 == "Event40" then
                                                        return;
                                                    end;

                                                    local _ = p688 == "Event41";
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;

                            return;
                        end;

                        spawnFx("Boost1", Vector3.new(0.032, -0.79, -12.287), Vector3.new(179.9, 0, -180));

                        if otherchar ~= Character then
                            local _ = char == Character;
                        end;

                        for _, child in ipairs(CyborgClash.GenosBoost:GetChildren()) do
                            local v708 = char:FindFirstChild(child.Name);

                            if v708 then
                                local v709 = child:Clone();
                                v709.Parent = v708;
                                v709.Weld.Part0 = v708;
                                v709.Weld.Part1 = v709;
                                CollectionService:AddTag(v709, child.Name == "Torso" and u659 or u660);
                                CollectionService:AddTag(v709, u656);

                                for _, descendant in ipairs(v709:GetDescendants()) do
                                    local ClassName = descendant.ClassName;

                                    if ClassName == "ParticleEmitter" then
                                        Threads:Run(u655, function() -- Line: 4738
                                            -- upvalues: descendant (copy)
                                            task.wait(descendant:GetAttribute("EmitDelay") or 0);
                                            descendant.Enabled = true;
                                        end);
                                    elseif ClassName == "Trail" then
                                        descendant.Enabled = true;
                                    end;
                                end;
                            end;
                        end;

                        Threads:Run(u655, function() -- Line: 4748
                            -- upvalues: spawnFx (ref), u661 (ref), HumanoidRootPart (ref), HumanoidRootPart2 (ref), CFrame_new (ref), CFrame_Angles (ref), u655 (ref), TweenService (ref), u633 (ref), u632 (ref)
                            local v710 = spawnFx("E1", Vector3.new(-0.207, -0.279, -2.67), Vector3.new(-90.1, 0, -91.1), 0.16666666666666666);
                            v710.Size = Vector3.new(0.001, 0.001, 0.001);
                            task.wait(0.08333333333333333);
                            local v711;

                            if u661 then
                                v711 = u661;
                            else
                                v711 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v710.CFrame = v711 * CFrame_new(Vector3.new(-0.261, -0.273, 0.267)) * CFrame_Angles(-1.57254162941528, 0, -1.5899949219352234);
                            v710.Size = Vector3.new(14.436, 27.887, 26.808);
                            local v712 = u655;
                            local Quad = Enum.EasingStyle.Quad;
                            local Out = Enum.EasingDirection.Out;
                            local v713 = 2 .. "_" .. tostring(Quad) .. "_" .. tostring(Out);
                            local v714 = u633[v713];

                            if not v714 then
                                v714 = TweenInfo.new(0.03333333333333333, Quad, Out);
                                u633[v713] = v714;
                            end;

                            local v715 = {
                                Size = Vector3.new(30.85, 0.001, 0.001)
                            };
                            local v716;

                            if u661 then
                                v716 = u661;
                            else
                                v716 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v715.CFrame = v716 * CFrame_new(Vector3.new(-0.435, -0.254, 9.733)) * CFrame_Angles(-1.57254162941528, 0, -1.5899949219352234);
                            local v717 = TweenService:Create(v710, v714, v715);
                            local v718 = u632[v712];

                            if not v718 then
                                v718 = {};
                                u632[v712] = v718;
                            end;

                            v718[#v718 + 1] = v717;
                            v717:Play();
                            task.wait(0.05);
                            local v719;

                            if u661 then
                                v719 = u661;
                            else
                                v719 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v710.CFrame = v719 * CFrame_new(Vector3.new(-0.261, -0.273, 0.267)) * CFrame_Angles(-1.57254162941528, 0, -1.5899949219352234);
                            v710.Size = Vector3.new(14.436, 12.31, 11.324);
                            local v720 = u655;
                            local Quad2 = Enum.EasingStyle.Quad;
                            local Out2 = Enum.EasingDirection.Out;
                            local v721 = 2 .. "_" .. tostring(Quad2) .. "_" .. tostring(Out2);
                            local v722 = u633[v721];

                            if not v722 then
                                v722 = TweenInfo.new(0.03333333333333333, Quad2, Out2);
                                u633[v721] = v722;
                            end;

                            local v723 = {
                                Size = Vector3.new(30.85, 0.001, 0.001)
                            };
                            local v724;

                            if u661 then
                                v724 = u661;
                            else
                                v724 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v723.CFrame = v724 * CFrame_new(Vector3.new(-0.207, -0.279, -2.67)) * CFrame_Angles(-1.57254162941528, 0, -1.5899949219352234);
                            local v725 = TweenService:Create(v710, v722, v723);
                            local v726 = u632[v720];

                            if not v726 then
                                v726 = {};
                                u632[v720] = v726;
                            end;

                            v726[#v726 + 1] = v725;
                            v725:Play();
                        end);
                        Threads:Run(u655, function() -- Line: 4769
                            -- upvalues: spawnFx (ref), u661 (ref), HumanoidRootPart (ref), HumanoidRootPart2 (ref), CFrame_new (ref), CFrame_Angles (ref), u633 (ref), u655 (ref), TweenService (ref), u632 (ref)
                            local v727 = spawnFx("orange", Vector3.new(0.164, 0.404, -19.417), Vector3.new(-0.1, 90, 0), 1.4333333333333333);
                            v727.Mesh.Scale = Vector3.new(0, 0, 0);
                            task.wait(0.08333333333333333);
                            local v728;

                            if u661 then
                                v728 = u661;
                            else
                                v728 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v727.CFrame = v728 * CFrame_new(Vector3.new(0.164, 0.411, -15.698)) * CFrame_Angles(-0.0017453292780017621, 1.5707963267948966, 0);
                            v727.Mesh.Scale = Vector3.new(0.456, 0.322, 0.34);
                            local Quad = Enum.EasingStyle.Quad;
                            local Out = Enum.EasingDirection.Out;
                            local v729 = 2 .. "_" .. tostring(Quad) .. "_" .. tostring(Out);
                            local v730 = u633[v729];

                            if not v730 then
                                v730 = TweenInfo.new(0.03333333333333333, Quad, Out);
                                u633[v729] = v730;
                            end;

                            local v731 = u655;
                            local v732 = {};
                            local v733;

                            if u661 then
                                v733 = u661;
                            else
                                v733 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v732.CFrame = v733 * CFrame_new(Vector3.new(0.165, 0.392, -25.276)) * CFrame_Angles(-0.0017453292780017621, 1.5707963267948966, 0);
                            local v734 = TweenService:Create(v727, v730, v732);
                            local v735 = u632[v731];

                            if not v735 then
                                v735 = {};
                                u632[v731] = v735;
                            end;

                            v735[#v735 + 1] = v734;
                            v734:Play();
                            local v736 = u655;
                            local v737 = TweenService:Create(v727.Mesh, v730, {
                                Scale = Vector3.new(0.834, 0, 0)
                            });
                            local v738 = u632[v736];

                            if not v738 then
                                v738 = {};
                                u632[v736] = v738;
                            end;

                            v738[#v738 + 1] = v737;
                            v737:Play();
                            task.wait(0.05);
                            local v739;

                            if u661 then
                                v739 = u661;
                            else
                                v739 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v727.CFrame = v739 * CFrame_new(Vector3.new(0.164, 0.407, -17.81)) * CFrame_Angles(-0.0017453292780017621, 1.5707963267948966, 0);
                            v727.Mesh.Scale = Vector3.new(0.665, 0.204, 0.201);
                            local Quad2 = Enum.EasingStyle.Quad;
                            local Out2 = Enum.EasingDirection.Out;
                            local v740 = 2 .. "_" .. tostring(Quad2) .. "_" .. tostring(Out2);
                            local v741 = u633[v740];

                            if not v741 then
                                v741 = TweenInfo.new(0.03333333333333333, Quad2, Out2);
                                u633[v740] = v741;
                            end;

                            local v742 = u655;
                            local v743 = {};
                            local v744;

                            if u661 then
                                v744 = u661;
                            else
                                v744 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v743.CFrame = v744 * CFrame_new(Vector3.new(0.165, 0.392, -25.276)) * CFrame_Angles(-0.0017453292780017621, 1.5707963267948966, 0);
                            local v745 = TweenService:Create(v727, v741, v743);
                            local v746 = u632[v742];

                            if not v746 then
                                v746 = {};
                                u632[v742] = v746;
                            end;

                            v746[#v746 + 1] = v745;
                            v745:Play();
                            local v747 = u655;
                            local v748 = TweenService:Create(v727.Mesh, v741, {
                                Scale = Vector3.new(0.834, 0, 0)
                            });
                            local v749 = u632[v747];

                            if not v749 then
                                v749 = {};
                                u632[v747] = v749;
                            end;

                            v749[#v749 + 1] = v748;
                            v748:Play();
                            task.wait(1.0333333333333334);
                            local v750;

                            if u661 then
                                v750 = u661;
                            else
                                v750 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v727.CFrame = v750 * CFrame_new(Vector3.new(0.808, 0.391, -1.291)) * CFrame_Angles(-0.0017453292780017621, 1.5707963267948966, 0);
                            v727.Mesh.Scale = Vector3.new(0.225, 0.174, 0.183);
                            local Quad3 = Enum.EasingStyle.Quad;
                            local Out3 = Enum.EasingDirection.Out;
                            local v751 = 16 .. "_" .. tostring(Quad3) .. "_" .. tostring(Out3);
                            local v752 = u633[v751];

                            if not v752 then
                                v752 = TweenInfo.new(0.26666666666666666, Quad3, Out3);
                                u633[v751] = v752;
                            end;

                            local v753 = u655;
                            local v754 = {};
                            local v755;

                            if u661 then
                                v755 = u661;
                            else
                                v755 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v754.CFrame = v755 * CFrame_new(Vector3.new(0.808, 0.729, -7.243)) * CFrame_Angles(-1.57254162941528, 0.13613568498450906, 1.5707963267948966);
                            local v756 = TweenService:Create(v727, v752, v754);
                            local v757 = u632[v753];

                            if not v757 then
                                v757 = {};
                                u632[v753] = v757;
                            end;

                            v757[#v757 + 1] = v756;
                            v756:Play();
                            local v758 = u655;
                            local v759 = TweenService:Create(v727.Mesh, v752, {
                                Scale = Vector3.new(0.415, 0, 0)
                            });
                            local v760 = u632[v758];

                            if not v760 then
                                v760 = {};
                                u632[v758] = v760;
                            end;

                            v760[#v760 + 1] = v759;
                            v759:Play();
                        end);
                        Threads:Run(u655, function() -- Line: 4798
                            -- upvalues: spawnFx (ref), u661 (ref), HumanoidRootPart (ref), HumanoidRootPart2 (ref), CFrame_new (ref), CFrame_Angles (ref), u655 (ref), TweenService (ref), u633 (ref), u632 (ref)
                            local v761 = spawnFx("shock1", Vector3.new(-0.581, -2.82, -12.128), Vector3.new(-0.1, -90, 0), 0.35);
                            v761.Size = Vector3.new(0.001, 0.001, 0.001);
                            task.wait(0.18333333333333332);
                            local v762;

                            if u661 then
                                v762 = u661;
                            else
                                v762 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v761.CFrame = v762 * CFrame_new(Vector3.new(-0.581, 5.625, -6.597)) * CFrame_Angles(-0.0017453292780017621, -1.5707963267948966, 0);
                            v761.Size = Vector3.new(0.838, 4.273, 0.791);
                            local v763 = u655;
                            local Quint = Enum.EasingStyle.Quint;
                            local Out = Enum.EasingDirection.Out;
                            local v764 = 10 .. "_" .. tostring(Quint) .. "_" .. tostring(Out);
                            local v765 = u633[v764];

                            if not v765 then
                                v765 = TweenInfo.new(0.16666666666666666, Quint, Out);
                                u633[v764] = v765;
                            end;

                            local v766 = {
                                Size = Vector3.new(24.728, 0.001, 24.178),
                                Transparency = 1
                            };
                            local v767;

                            if u661 then
                                v767 = u661;
                            else
                                v767 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v766.CFrame = v767 * CFrame_new(Vector3.new(-0.581, -2.516, -6.581)) * CFrame_Angles(-0.0017453292780017621, -1.5707963267948966, 0);
                            local v768 = TweenService:Create(v761, v765, v766);
                            local v769 = u632[v763];

                            if not v769 then
                                v769 = {};
                                u632[v763] = v769;
                            end;

                            v769[#v769 + 1] = v768;
                            v768:Play();
                        end);
                        Threads:Run(u655, function() -- Line: 4812
                            -- upvalues: spawnFx (ref), u661 (ref), HumanoidRootPart (ref), HumanoidRootPart2 (ref), CFrame_new (ref), CFrame_Angles (ref), u655 (ref), TweenService (ref), u633 (ref), u632 (ref)
                            local v770 = spawnFx("wind1", Vector3.new(-0.098, -0.41, -6.561), Vector3.new(89.9, -90, 0), 0.6333333333333333);
                            v770.Size = Vector3.new(0.001, 0.001, 0.001);
                            task.wait(0.18333333333333332);
                            local v771;

                            if u661 then
                                v771 = u661;
                            else
                                v771 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v770.CFrame = v771 * CFrame_new(Vector3.new(-0.098, 3.486, -6.569)) * CFrame_Angles(1.5690510241745133, -1.5707963267948966, 0);
                            v770.Size = Vector3.new(9.624, 2.831, 10.898);
                            local v772 = u655;
                            local Quad = Enum.EasingStyle.Quad;
                            local Out = Enum.EasingDirection.Out;
                            local v773 = 27 .. "_" .. tostring(Quad) .. "_" .. tostring(Out);
                            local v774 = u633[v773];

                            if not v774 then
                                v774 = TweenInfo.new(0.45, Quad, Out);
                                u633[v773] = v774;
                            end;

                            local v775 = {
                                Size = Vector3.new(31.997, 13.359, 30.279),
                                Transparency = 1
                            };
                            local v776;

                            if u661 then
                                v776 = u661;
                            else
                                v776 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v775.CFrame = v776 * CFrame_new(Vector3.new(-0.098, -0.41, -6.561)) * CFrame_Angles(1.5690510241745133, 0.582939996797717, 0);
                            local v777 = TweenService:Create(v770, v774, v775);
                            local v778 = u632[v772];

                            if not v778 then
                                v778 = {};
                                u632[v772] = v778;
                            end;

                            v778[#v778 + 1] = v777;
                            v777:Play();
                        end);
                        Threads:Run(u655, function() -- Line: 4826
                            -- upvalues: spawnFx (ref), toggleVisuals (ref), u661 (ref), HumanoidRootPart (ref), HumanoidRootPart2 (ref), CFrame_new (ref), CFrame_Angles (ref), u655 (ref), TweenService (ref), u633 (ref), u632 (ref), Debris (ref)
                            local v779 = spawnFx("slide", Vector3.new(-0.052, -2.943, -3.828), Vector3.new(179.9, 0, -180));
                            task.wait(0.08333333333333333);
                            toggleVisuals(v779, true);
                            task.wait(0.1);
                            local v780;

                            if u661 then
                                v780 = u661;
                            else
                                v780 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v779.CFrame = v780 * CFrame_new(Vector3.new(-0.052, -2.954, -9.396)) * CFrame_Angles(3.1398472178113552, 0, -3.141592653589793);
                            local v781 = u655;
                            local Cubic = Enum.EasingStyle.Cubic;
                            local Out = Enum.EasingDirection.Out;
                            local v782 = 30 .. "_" .. tostring(Cubic) .. "_" .. tostring(Out);
                            local v783 = u633[v782];

                            if not v783 then
                                v783 = TweenInfo.new(0.5, Cubic, Out);
                                u633[v782] = v783;
                            end;

                            local v784 = {};
                            local v785;

                            if u661 then
                                v785 = u661;
                            else
                                v785 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v784.CFrame = v785 * CFrame_new(Vector3.new(-0.051, -2.982, -22.841)) * CFrame_Angles(3.1398472178113552, 0, -3.141592653589793);
                            local v786 = TweenService:Create(v779, v783, v784);
                            local v787 = u632[v781];

                            if not v787 then
                                v787 = {};
                                u632[v781] = v787;
                            end;

                            v787[#v787 + 1] = v786;
                            v786:Play();
                            task.wait(0.4);
                            toggleVisuals(v779, false);
                            Debris:AddItem(v779, 2.15);
                        end);
                        Threads:Run(u655, function() -- Line: 4844
                            -- upvalues: spawnFx (ref), u661 (ref), HumanoidRootPart (ref), HumanoidRootPart2 (ref), CFrame_new (ref), CFrame_Angles (ref), u655 (ref), TweenService (ref), u633 (ref), u632 (ref)
                            local v788 = spawnFx("shock2", Vector3.new(0.815, 0.587, -4.776), Vector3.new(-90.1, 20.5, 0), 1.3166666666666667);
                            v788.Size = Vector3.new(10.526, 5.047, 9.838);
                            v788.Transparency = 1;
                            task.wait(1.2);
                            v788.Transparency = 0;
                            local v789;

                            if u661 then
                                v789 = u661;
                            else
                                v789 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v788.CFrame = v789 * CFrame_new(Vector3.new(0.815, 0.592, -2.259)) * CFrame_Angles(-1.57254162941528, 1.5707963267948966, 0);
                            v788.Size = Vector3.new(6.348, 5.013, 6.498);
                            local v790 = u655;
                            local Quad = Enum.EasingStyle.Quad;
                            local Out = Enum.EasingDirection.Out;
                            local v791 = 7 .. "_" .. tostring(Quad) .. "_" .. tostring(Out);
                            local v792 = u633[v791];

                            if not v792 then
                                v792 = TweenInfo.new(0.11666666666666667, Quad, Out);
                                u633[v791] = v792;
                            end;

                            local v793 = {
                                Size = Vector3.new(10.526, 5.047, 9.838),
                                Transparency = 1
                            };
                            local v794;

                            if u661 then
                                v794 = u661;
                            else
                                v794 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v793.CFrame = v794 * CFrame_new(Vector3.new(0.815, 0.587, -4.776)) * CFrame_Angles(-1.57254162941528, 0.35779249665883756, 0);
                            local v795 = TweenService:Create(v788, v792, v793);
                            local v796 = u632[v790];

                            if not v796 then
                                v796 = {};
                                u632[v790] = v796;
                            end;

                            v796[#v796 + 1] = v795;
                            v795:Play();
                        end);
                        Threads:Run(u655, function() -- Line: 4860
                            -- upvalues: spawnFx (ref), u661 (ref), HumanoidRootPart (ref), HumanoidRootPart2 (ref), CFrame_new (ref), CFrame_Angles (ref), TweenService (ref), u633 (ref), Vector3_new (ref), u655 (ref), u632 (ref)
                            local u797 = spawnFx("BallGl", Vector3.new(0.029, -31.069, -6.443), Vector3.new(179.9, 0, -180), 10.016666666666667);

                            local function doPulse(p798, p799, p800, p801, p802) -- Line: 4865
                                -- upvalues: u797 (copy), u661 (ref), HumanoidRootPart (ref), HumanoidRootPart2 (ref), CFrame_new (ref), CFrame_Angles (ref), TweenService (ref), u633 (ref), Vector3_new (ref), u655 (ref), u632 (ref)
                                task.wait(p798 / 60);
                                local v803;

                                if u661 then
                                    v803 = u661;
                                else
                                    v803 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                                end;

                                u797.CFrame = v803 * CFrame_new(p800) * CFrame_Angles(3.1398472178113552, 0, -3.141592653589793);

                                if p802 then
                                    u797.Size = Vector3.new(5, 5, 5);
                                end;

                                u797.Transparency = p802 and 10 or 0;
                                local Sine = Enum.EasingStyle.Sine;
                                local Out = Enum.EasingDirection.Out;
                                local v804 = p799 .. "_" .. tostring(Sine) .. "_" .. tostring(Out);
                                local v805 = u633[v804];

                                if not v805 then
                                    v805 = TweenInfo.new(p799 / 60, Sine, Out);
                                    u633[v804] = v805;
                                end;

                                local v806 = {
                                    Transparency = 1
                                };
                                local v807;

                                if u661 then
                                    v807 = u661;
                                else
                                    v807 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                                end;

                                v806.CFrame = v807 * CFrame_new(p801) * CFrame_Angles(3.1398472178113552, 0, -3.141592653589793);
                                v806.Size = Vector3_new(p802 or 20, p802 or 20, p802 or 20);
                                local v808 = TweenService:Create(u797, v805, v806);
                                local v809 = u655;
                                local v810 = u632[v809];

                                if not v810 then
                                    v810 = {};
                                    u632[v809] = v810;
                                end;

                                v810[#v810 + 1] = v808;
                                v808:Play();
                                v808.Completed:Wait();
                                local v811;

                                if u661 then
                                    v811 = u661;
                                else
                                    v811 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                                end;

                                u797.CFrame = v811 * CFrame_new(Vector3.new(0.029, -31.069, -6.443)) * CFrame_Angles(3.1398472178113552, 0, -3.141592653589793);
                            end;

                            task.spawn(function() -- Line: 4880
                                -- upvalues: doPulse (copy)
                                doPulse(5, 9, Vector3.new(0.029, -0.576, -6.506), Vector3.new(0.029, -0.576, -6.506), 20);
                            end);
                            task.spawn(function() -- Line: 4881
                                -- upvalues: doPulse (copy)
                                doPulse(484, 7, Vector3.new(0.029, -0.565, -0.912), Vector3.new(0.029, -0.564, -0.737), 20);
                            end);
                            task.spawn(function() -- Line: 4882
                                -- upvalues: doPulse (copy)
                                doPulse(559, 6, Vector3.new(0.03, -0.072, -21.085), Vector3.new(0.03, -0.608, -22.011), 20);
                            end);
                            task.spawn(function() -- Line: 4883
                                -- upvalues: doPulse (copy)
                                doPulse(593, 6, Vector3.new(0.029, -0.565, -0.912), Vector3.new(0.029, -0.564, -0.737), 30);
                            end);
                        end);
                        Threads:Run(u655, function() -- Line: 4886
                            -- upvalues: spawnFx (ref), u661 (ref), HumanoidRootPart (ref), HumanoidRootPart2 (ref), CFrame_new (ref), CFrame_Angles (ref), u633 (ref), u655 (ref), TweenService (ref), u632 (ref)
                            local v812 = spawnFx("windmesh", Vector3.new(0, 0, 0), Vector3.new(0, 0, 0), 2.4166666666666665);
                            v812.Decal.Transparency = 1;
                            v812.Decal2.Transparency = 1;
                            task.wait(1.5166666666666666);
                            local v813;

                            if u661 then
                                v813 = u661;
                            else
                                v813 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v812.CFrame = v813 * CFrame_new(Vector3.new(-0.206, 0.944, 1.099)) * CFrame_Angles(2.007128639793479, 0, -3.141592653589793);
                            v812.Decal.Transparency = 0.9;
                            v812.Decal2.Transparency = 0.9;
                            local Cubic = Enum.EasingStyle.Cubic;
                            local Out = Enum.EasingDirection.Out;
                            local v814 = 54 .. "_" .. tostring(Cubic) .. "_" .. tostring(Out);
                            local v815 = u633[v814];

                            if not v815 then
                                v815 = TweenInfo.new(0.9, Cubic, Out);
                                u633[v814] = v815;
                            end;

                            local v816 = u655;
                            local v817 = {
                                Size = Vector3.new(16.984, 21.769, 17.965)
                            };
                            local v818;

                            if u661 then
                                v818 = u661;
                            else
                                v818 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v817.CFrame = v818 * CFrame_new(Vector3.new(-0.206, -0.652, 6.759)) * CFrame_Angles(-1.1344640137963142, -0.9372418216367604, 0);
                            local v819 = TweenService:Create(v812, v815, v817);
                            local v820 = u632[v816];

                            if not v820 then
                                v820 = {};
                                u632[v816] = v820;
                            end;

                            v820[#v820 + 1] = v819;
                            v819:Play();
                            local v821 = u655;
                            local v822 = TweenService:Create(v812.Decal, v815, {
                                Transparency = 1
                            });
                            local v823 = u632[v821];

                            if not v823 then
                                v823 = {};
                                u632[v821] = v823;
                            end;

                            v823[#v823 + 1] = v822;
                            v822:Play();
                            local v824 = u655;
                            local v825 = TweenService:Create(v812.Decal2, v815, {
                                Transparency = 1
                            });
                            local v826 = u632[v824];

                            if not v826 then
                                v826 = {};
                                u632[v824] = v826;
                            end;

                            v826[#v826 + 1] = v825;
                            v825:Play();
                        end);
                        Threads:Run(u655, function() -- Line: 4905
                            -- upvalues: spawnFx (ref), u661 (ref), HumanoidRootPart (ref), HumanoidRootPart2 (ref), CFrame_new (ref), CFrame_Angles (ref), u655 (ref), TweenService (ref), u633 (ref), u632 (ref)
                            local v827 = spawnFx("kickmesh", Vector3.new(1.015, 0.721, -5.937), Vector3.new(88.2, 89.9, 91.7), 2.683333333333333);
                            v827.Size = Vector3.new(0.001, 0.001, 0.001);
                            task.wait(2.35);
                            v827.Size = Vector3.new(5.218, 1.718, 5.464);
                            local v828;

                            if u661 then
                                v828 = u661;
                            else
                                v828 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v827.CFrame = v828 * CFrame_new(Vector3.new(1.015, 0.721, -5.937)) * CFrame_Angles(1.5393803469957767, 1.5690510241745133, 1.6004668708155785);
                            local v829 = u655;
                            local Quad = Enum.EasingStyle.Quad;
                            local Out = Enum.EasingDirection.Out;
                            local v830 = 20 .. "_" .. tostring(Quad) .. "_" .. tostring(Out);
                            local v831 = u633[v830];

                            if not v831 then
                                v831 = TweenInfo.new(0.3333333333333333, Quad, Out);
                                u633[v830] = v831;
                            end;

                            local v832 = {
                                Size = Vector3.new(12.758, 3.098, 12.906),
                                Transparency = 1
                            };
                            local v833;

                            if u661 then
                                v833 = u661;
                            else
                                v833 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v832.CFrame = v833 * CFrame_new(Vector3.new(1.016, 1.407, -7.976)) * CFrame_Angles(-3.1398472178113552, -1.239183768915974, 0.005235987964042448);
                            local v834 = TweenService:Create(v827, v831, v832);
                            local v835 = u632[v829];

                            if not v835 then
                                v835 = {};
                                u632[v829] = v835;
                            end;

                            v835[#v835 + 1] = v834;
                            v834:Play();
                        end);
                        Threads:Run(u655, function() -- Line: 4919
                            -- upvalues: spawnFx (ref), toggleVisuals (ref), emitAll (ref), u661 (ref), HumanoidRootPart (ref), HumanoidRootPart2 (ref), CFrame_new (ref), CFrame_Angles (ref), u655 (ref), TweenService (ref), u633 (ref), u632 (ref), Debris (ref)
                            local u836 = spawnFx("projectile1", Vector3.new(1.067, -20.254, -4.744), Vector3.new(179.9, 0, -180));
                            toggleVisuals(u836, false);
                            local u837 = { "rbxassetid://132060996203773", "rbxassetid://121798717633820", "rbxassetid://111866457329555" };

                            local function doExplode() -- Line: 4928
                                -- upvalues: u836 (copy), spawnFx (ref), emitAll (ref)
                                local CFrame2 = u836.CFrame;
                                local v838 = spawnFx("PJexplode", Vector3.new(0, 0, 0), Vector3.new(0, 0, 0), 1.5);
                                v838.CFrame = CFrame2;
                                emitAll(v838);
                            end;

                            task.wait(3.6166666666666667);
                            local v839;

                            if u661 then
                                v839 = u661;
                            else
                                v839 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            u836.CFrame = v839 * CFrame_new(Vector3.new(1.012, -0.169, -8.636)) * CFrame_Angles(3.1398472178113552, 0, -3.141592653589793);
                            toggleVisuals(u836, true);
                            local v840 = u655;
                            local Linear = Enum.EasingStyle.Linear;
                            local Out = Enum.EasingDirection.Out;
                            local v841 = 16 .. "_" .. tostring(Linear) .. "_" .. tostring(Out);
                            local v842 = u633[v841];

                            if not v842 then
                                v842 = TweenInfo.new(0.26666666666666666, Linear, Out);
                                u633[v841] = v842;
                            end;

                            local v843 = {};
                            local v844;

                            if u661 then
                                v844 = u661;
                            else
                                v844 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v843.CFrame = v844 * CFrame_new(Vector3.new(1.011, -0.107, 21.495)) * CFrame_Angles(3.1398472178113552, 0, -3.141592653589793);
                            local v845 = TweenService:Create(u836, v842, v843);
                            local v846 = u632[v840];

                            if not v846 then
                                v846 = {};
                                u632[v840] = v846;
                            end;

                            v846[#v846 + 1] = v845;
                            v845:Play();
                            local u847 = 0;

                            local function dosfx(p848) -- Line: 4943
                                -- upvalues: u847 (ref), u837 (copy), u836 (copy)
                                task.delay(p848 / 60, function() -- Line: 4944
                                    -- upvalues: u847 (ref), u837 (ref), u836 (ref)
                                    u847 = u847 + 1;
                                    shared.sfx({
                                        Volume = 6,
                                        RollOffMaxDistance = 135,
                                        SoundId = u837[u847],
                                        CFrame = u836.CFrame
                                    }):Play();
                                end);
                            end;

                            task.delay(0.26666666666666666, function() -- Line: 4944
                                -- upvalues: u847 (ref), u837 (copy), u836 (copy)
                                u847 = u847 + 1;
                                shared.sfx({
                                    Volume = 6,
                                    RollOffMaxDistance = 135,
                                    SoundId = u837[u847],
                                    CFrame = u836.CFrame
                                }):Play();
                            end);
                            task.wait(0.2833333333333333);
                            local CFrame2 = u836.CFrame;
                            local v849 = spawnFx("PJexplode", Vector3.new(0, 0, 0), Vector3.new(0, 0, 0), 1.5);
                            v849.CFrame = CFrame2;
                            emitAll(v849);
                            toggleVisuals(u836, false);
                            local v850;

                            if u661 then
                                v850 = u661;
                            else
                                v850 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            u836.CFrame = v850 * CFrame_new(Vector3.new(0.408, 0.526, -9.932)) * CFrame_Angles(3.1398472178113552, 0, -3.141592653589793);
                            toggleVisuals(u836, true);
                            local v851 = u655;
                            local Linear2 = Enum.EasingStyle.Linear;
                            local Out2 = Enum.EasingDirection.Out;
                            local v852 = 17 .. "_" .. tostring(Linear2) .. "_" .. tostring(Out2);
                            local v853 = u633[v852];

                            if not v853 then
                                v853 = TweenInfo.new(0.2833333333333333, Linear2, Out2);
                                u633[v852] = v853;
                            end;

                            local v854 = {};
                            local v855;

                            if u661 then
                                v855 = u661;
                            else
                                v855 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v854.CFrame = v855 * CFrame_new(Vector3.new(1.595, 0.589, 20.584)) * CFrame_Angles(3.1398472178113552, 0, -3.141592653589793);
                            local v856 = TweenService:Create(u836, v853, v854);
                            local v857 = u632[v851];

                            if not v857 then
                                v857 = {};
                                u632[v851] = v857;
                            end;

                            v857[#v857 + 1] = v856;
                            v856:Play();
                            task.delay(0.2833333333333333, function() -- Line: 4944
                                -- upvalues: u847 (ref), u837 (copy), u836 (copy)
                                u847 = u847 + 1;
                                shared.sfx({
                                    Volume = 6,
                                    RollOffMaxDistance = 135,
                                    SoundId = u837[u847],
                                    CFrame = u836.CFrame
                                }):Play();
                            end);
                            task.wait(0.3);
                            local CFrame3 = u836.CFrame;
                            local v858 = spawnFx("PJexplode", Vector3.new(0, 0, 0), Vector3.new(0, 0, 0), 1.5);
                            v858.CFrame = CFrame3;
                            emitAll(v858);
                            toggleVisuals(u836, false);
                            task.wait(0.3333333333333333);
                            local v859;

                            if u661 then
                                v859 = u661;
                            else
                                v859 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            u836.CFrame = v859 * CFrame_new(Vector3.new(2.192, 0.915, -11.837)) * CFrame_Angles(3.1398472178113552, 0, -3.141592653589793);
                            toggleVisuals(u836, true);
                            local v860 = u655;
                            local Linear3 = Enum.EasingStyle.Linear;
                            local Out3 = Enum.EasingDirection.Out;
                            local v861 = 6 .. "_" .. tostring(Linear3) .. "_" .. tostring(Out3);
                            local v862 = u633[v861];

                            if not v862 then
                                v862 = TweenInfo.new(0.1, Linear3, Out3);
                                u633[v861] = v862;
                            end;

                            local v863 = {};
                            local v864;

                            if u661 then
                                v864 = u661;
                            else
                                v864 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v863.CFrame = v864 * CFrame_new(Vector3.new(1.322, 0.248, -3.731)) * CFrame_Angles(3.1398472178113552, 0, -3.141592653589793);
                            local v865 = TweenService:Create(u836, v862, v863);
                            local v866 = u632[v860];

                            if not v866 then
                                v866 = {};
                                u632[v860] = v866;
                            end;

                            v866[#v866 + 1] = v865;
                            v865:Play();
                            task.wait(0.1);
                            local v867 = u655;
                            local Linear4 = Enum.EasingStyle.Linear;
                            local Out4 = Enum.EasingDirection.Out;
                            local v868 = 7 .. "_" .. tostring(Linear4) .. "_" .. tostring(Out4);
                            local v869 = u633[v868];

                            if not v869 then
                                v869 = TweenInfo.new(0.11666666666666667, Linear4, Out4);
                                u633[v868] = v869;
                            end;

                            local v870 = {};
                            local v871;

                            if u661 then
                                v871 = u661;
                            else
                                v871 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v870.CFrame = v871 * CFrame_new(Vector3.new(-15.636, -2.558, -15.859)) * CFrame_Angles(3.1398472178113552, 0, -3.141592653589793);
                            local v872 = TweenService:Create(u836, v869, v870);
                            local v873 = u632[v867];

                            if not v873 then
                                v873 = {};
                                u632[v867] = v873;
                            end;

                            v873[#v873 + 1] = v872;
                            v872:Play();
                            task.delay(0.11666666666666667, function() -- Line: 4944
                                -- upvalues: u847 (ref), u837 (copy), u836 (copy)
                                u847 = u847 + 1;
                                shared.sfx({
                                    Volume = 6,
                                    RollOffMaxDistance = 135,
                                    SoundId = u837[u847],
                                    CFrame = u836.CFrame
                                }):Play();
                            end);
                            task.wait(0.13333333333333333);
                            local CFrame4 = u836.CFrame;
                            local v874 = spawnFx("PJexplode", Vector3.new(0, 0, 0), Vector3.new(0, 0, 0), 1.5);
                            v874.CFrame = CFrame4;
                            emitAll(v874);
                            toggleVisuals(u836, false);
                            Debris:AddItem(u836, 1);
                        end);
                        Threads:Run(u655, function() -- Line: 4991
                            -- upvalues: spawnFx (ref)
                            task.wait(5.7);
                            spawnFx("kick3", Vector3.new(0.364, -0.221, -23.478), Vector3.new(179.9, 0, 163.4), 1);
                            task.wait(0.6666666666666666);
                            spawnFx("impact2", Vector3.new(-0.085, 0.24, -21.897), Vector3.new(179.9, 0, -180), 3);
                        end);
                        Threads:Run(u655, function() -- Line: 4999
                            -- upvalues: spawnFx (ref), toggleVisuals (ref), TweenService (ref), u633 (ref), u661 (ref), HumanoidRootPart (ref), HumanoidRootPart2 (ref), CFrame_new (ref), CFrame_Angles (ref), u655 (ref), u632 (ref)
                            task.wait(6.416666666666667);
                            local v875 = spawnFx("slide2", Vector3.new(-0.051, -2.982, -22.841), Vector3.new(179.9, 0, -180), 3);
                            toggleVisuals(v875, true);
                            local Circular = Enum.EasingStyle.Circular;
                            local Out = Enum.EasingDirection.Out;
                            local v876 = 41 .. "_" .. tostring(Circular) .. "_" .. tostring(Out);
                            local v877 = u633[v876];

                            if not v877 then
                                v877 = TweenInfo.new(0.6833333333333333, Circular, Out);
                                u633[v876] = v877;
                            end;

                            local v878 = {};
                            local v879;

                            if u661 then
                                v879 = u661;
                            else
                                v879 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v878.CFrame = v879 * CFrame_new(Vector3.new(-0.052, -2.934, 0.398)) * CFrame_Angles(3.1398472178113552, 0, -3.141592653589793);
                            local v880 = TweenService:Create(v875, v877, v878);
                            local v881 = u655;
                            local v882 = u632[v881];

                            if not v882 then
                                v882 = {};
                                u632[v881] = v882;
                            end;

                            v882[#v882 + 1] = v880;
                            v880:Play();
                            v880.Completed:Wait();
                            toggleVisuals(v875, false);
                        end);
                        Threads:Run(u655, function() -- Line: 5012
                            -- upvalues: spawnFx (ref), u655 (ref), TweenService (ref), u633 (ref), u661 (ref), HumanoidRootPart (ref), HumanoidRootPart2 (ref), CFrame_new (ref), CFrame_Angles (ref), u632 (ref)
                            task.wait(6.35);
                            local v883 = spawnFx("Shove2", Vector3.new(1.368, -0.128, -20.343), Vector3.new(89.9, 46.9, -90), 0.15);
                            v883.Transparency = 0;
                            v883.Size = Vector3.new(4.936, 3.168, 3.438);
                            local v884 = u655;
                            local Quad = Enum.EasingStyle.Quad;
                            local Out = Enum.EasingDirection.Out;
                            local v885 = 8 .. "_" .. tostring(Quad) .. "_" .. tostring(Out);
                            local v886 = u633[v885];

                            if not v886 then
                                v886 = TweenInfo.new(0.13333333333333333, Quad, Out);
                                u633[v885] = v886;
                            end;

                            local v887 = {
                                Size = Vector3.new(5, 14.2, 14.412),
                                Transparency = 1
                            };
                            local v888;

                            if u661 then
                                v888 = u661;
                            else
                                v888 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v887.CFrame = v888 * CFrame_new(Vector3.new(1.368, -0.139, -25.767)) * CFrame_Angles(1.5690510241745133, 0.8185594458169515, -1.5707963267948966);
                            local v889 = TweenService:Create(v883, v886, v887);
                            local v890 = u632[v884];

                            if not v890 then
                                v890 = {};
                                u632[v884] = v890;
                            end;

                            v890[#v890 + 1] = v889;
                            v889:Play();
                            task.wait(0.05);
                            local v891 = spawnFx("Shove1", Vector3.new(1.368, -0.132, -22.382), Vector3.new(-90.1, 0, 90), 0.05);
                            v891.Size = Vector3.new(9.042, 18.615, 17.288);
                            local v892 = u655;
                            local Quad2 = Enum.EasingStyle.Quad;
                            local Out2 = Enum.EasingDirection.Out;
                            local v893 = 2 .. "_" .. tostring(Quad2) .. "_" .. tostring(Out2);
                            local v894 = u633[v893];

                            if not v894 then
                                v894 = TweenInfo.new(0.03333333333333333, Quad2, Out2);
                                u633[v893] = v894;
                            end;

                            local v895 = {
                                Size = Vector3.new(14.573, 4.632, 4.265)
                            };
                            local v896;

                            if u661 then
                                v896 = u661;
                            else
                                v896 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v895.CFrame = v896 * CFrame_new(Vector3.new(1.368, -0.14, -26.309)) * CFrame_Angles(1.5690510241745133, 0.8185594458169515, -1.5707963267948966);
                            local v897 = TweenService:Create(v891, v894, v895);
                            local v898 = u632[v892];

                            if not v898 then
                                v898 = {};
                                u632[v892] = v898;
                            end;

                            v898[#v898 + 1] = v897;
                            v897:Play();
                            task.wait(0.03333333333333333);
                            local v899 = spawnFx("ShoveShock", Vector3.new(1.362, -0.026, -20.372), Vector3.new(-90.1, -90, 0), 0.15);
                            v899.Transparency = 0;
                            v899.Size = Vector3.new(1, 0.49, 1);
                            local v900 = u655;
                            local Quad3 = Enum.EasingStyle.Quad;
                            local Out3 = Enum.EasingDirection.Out;
                            local v901 = 8 .. "_" .. tostring(Quad3) .. "_" .. tostring(Out3);
                            local v902 = u633[v901];

                            if not v902 then
                                v902 = TweenInfo.new(0.13333333333333333, Quad3, Out3);
                                u633[v901] = v902;
                            end;

                            local v903 = {
                                Size = Vector3.new(11.435, 0.001, 11.756),
                                Transparency = 1
                            };
                            local v904;

                            if u661 then
                                v904 = u661;
                            else
                                v904 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                            end;

                            v903.CFrame = v904 * CFrame_new(Vector3.new(1.362, -0.036, -25.191)) * CFrame_Angles(-1.57254162941528, -1.5707963267948966, 0);
                            local v905 = TweenService:Create(v899, v902, v903);
                            local v906 = u632[v900];

                            if not v906 then
                                v906 = {};
                                u632[v900] = v906;
                            end;

                            v906[#v906 + 1] = v905;
                            v905:Play();
                        end);
                        Threads:Run(u655, function() -- Line: 5046
                            -- upvalues: spawnFx (ref), u655 (ref), TweenService (ref), u633 (ref), u661 (ref), HumanoidRootPart (ref), HumanoidRootPart2 (ref), CFrame_new (ref), CFrame_Angles (ref), u632 (ref), Threads (ref), toggleVisuals (ref), Debris (ref)
                            task.wait(8.1);

                            local function doHand(p907, p908, p909, u910) -- Line: 5049
                                -- upvalues: spawnFx (ref), u655 (ref), TweenService (ref), u633 (ref), u661 (ref), HumanoidRootPart (ref), HumanoidRootPart2 (ref), CFrame_new (ref), CFrame_Angles (ref), u632 (ref), Threads (ref), toggleVisuals (ref), Debris (ref)
                                local u911 = spawnFx(p907, p908, Vector3.new(-0.1, -90, 0));
                                u911.Size = Vector3.new(1.543, 0.164, 1.517);
                                local v912 = u655;
                                local Linear = Enum.EasingStyle.Linear;
                                local Out = Enum.EasingDirection.Out;
                                local v913 = 5 .. "_" .. tostring(Linear) .. "_" .. tostring(Out);
                                local v914 = u633[v913];

                                if not v914 then
                                    v914 = TweenInfo.new(0.08333333333333333, Linear, Out);
                                    u633[v913] = v914;
                                end;

                                local v915 = {
                                    Size = Vector3.new(1.543, 0.2, 1.517),
                                    Transparency = 0.294
                                };
                                local v916;

                                if u661 then
                                    v916 = u661;
                                else
                                    v916 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                                end;

                                v915.CFrame = v916 * CFrame_new(p909) * CFrame_Angles(-0.0017453292780017621, -1.5707963267948966, 0);
                                local v917 = TweenService:Create(u911, v914, v915);
                                local v918 = u632[v912];

                                if not v918 then
                                    v918 = {};
                                    u632[v912] = v918;
                                end;

                                v918[#v918 + 1] = v917;
                                v917:Play();
                                Threads:Run(u655, function() -- Line: 5058
                                    -- upvalues: TweenService (ref), u911 (copy), u633 (ref), u661 (ref), HumanoidRootPart (ref), HumanoidRootPart2 (ref), u910 (copy), CFrame_new (ref), CFrame_Angles (ref), u655 (ref), u632 (ref), toggleVisuals (ref), Debris (ref)
                                    task.wait(0.08333333333333333);
                                    local Linear2 = Enum.EasingStyle.Linear;
                                    local Out2 = Enum.EasingDirection.Out;
                                    local v919 = 12 .. "_" .. tostring(Linear2) .. "_" .. tostring(Out2);
                                    local v920 = u633[v919];

                                    if not v920 then
                                        v920 = TweenInfo.new(0.2, Linear2, Out2);
                                        u633[v919] = v920;
                                    end;

                                    local v921 = {
                                        Transparency = 1
                                    };
                                    local v922;

                                    if u661 then
                                        v922 = u661;
                                    else
                                        v922 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart2.Position);
                                    end;

                                    v921.CFrame = v922 * CFrame_new(u910) * CFrame_Angles(-0.0017453292780017621, -1.5707963267948966, 0);
                                    local v923 = TweenService:Create(u911, v920, v921);
                                    local v924 = u655;
                                    local v925 = u632[v924];

                                    if not v925 then
                                        v925 = {};
                                        u632[v924] = v925;
                                    end;

                                    v925[#v925 + 1] = v923;
                                    v923:Play();
                                    v923.Completed:Wait();
                                    toggleVisuals(u911, false);
                                    Debris:AddItem(u911, 1);
                                end);
                            end;

                            doHand(
                                "Hand1",
                                Vector3.new(-1.359, -1.398, -2.103),
                                Vector3.new(-1.495, -1.76, -2.102),
                                Vector3.new(-1.359, -2.836, -2.1)
                            );
                            doHand(
                                "Hand2",
                                Vector3.new(1.337, -1.521, -2.083),
                                Vector3.new(1.391, -1.765, -2.082),
                                Vector3.new(1.337, -2.929, -2.08)
                            );
                        end);
                    end));
                    Threads:Run(u655, function() -- Line: 5226
                        -- upvalues: Cancel (copy), otherchar (copy)
                        task.wait(10.65);
                        Cancel(otherchar);
                    end);

                    return CONTINUE;
                end;
            end,

            ForceCFrame = function(p926, p927, p928, p929) -- Line: 5235, Name: ForceCFrame
                -- upvalues: CONTINUE (copy)
                tick();
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local v930 = Destruction.RideKeep(p926.cframe);
                local v931 = 0;

                while task.wait() and (p926.object and (p926.object.Parent and (p926.bind and p926.bind.Parent))) do
                    v931 = v931 + 1;

                    if v931 % 2 == 0 then
                        task.wait();
                    end;

                    p926.object:PivotTo(Destruction.RideGet(v930));
                end;

                return CONTINUE;
            end,

            TweenFov = function(p932, p933, p934, p935) -- Line: 5257, Name: TweenFov
                -- upvalues: CONTINUE (copy)
                game:GetService("TweenService"):Create(workspace.CurrentCamera, TweenInfo.new(p932.Time), {
                    FieldOfView = p932.Fov
                }):Play();

                return CONTINUE;
            end,

            FhEffects = function(u936, p937, p938, p939) -- Line: 5265, Name: FhEffects
                -- upvalues: emulateEnvironment (copy), ts (copy), QuickFX (copy), PlayAttachment (copy), PlayMesh (copy), LifeScale (copy), Able (copy), PlayTween (copy), CONTINUE (copy)
                local Char = u936.Char;
                local u940, u941 = emulateEnvironment(game.ReplicatedStorage.Resources.FallVfx, {}, 18);
                local TweenService = game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local _ = task.wait;
                local Random_new_ret = Random.new();
                local HumanoidRootPart = Char:FindFirstChild("HumanoidRootPart");
                Char:FindFirstChild("Humanoid");

                if u936.land then
                    task.spawn(function() -- Line: 5286, Name: LandEvent
                        -- upvalues: HumanoidRootPart (copy), u936 (copy), QuickFX (ref), u940 (copy), u941 (copy), PlayAttachment (ref), PlayMesh (ref), Random_new_ret (copy)
                        local Trail = require(game.ReplicatedStorage.Trail);
                        local _, v942, _ = HumanoidRootPart.CFrame:ToOrientation();
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                        RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };
                        local v943 = game.Workspace:Raycast(u936.endpos, Vector3.new(0, -100, 0), RaycastParams_new_ret);
                        local v944 = {
                            Position = u936.endpos,
                            Instance = v943.Instance
                        };

                        if not v944 then
                            return;
                        end;

                        local u945 = QuickFX({
                            FX = u940.Blowup,
                            Maid = u941._maid,
                            Anchor = CFrame.new(v944.Position) * CFrame.Angles(0, v942, 0)
                        });
                        u945:ScaleTo(1.2);
                        PlayAttachment(u945);
                        local v946 = u940.WindDecal2:Clone();
                        v946:ScaleTo(8);
                        PlayMesh({
                            EndT = 1,
                            Model = v946,
                            Anchor = u945:GetPivot() * CFrame.new(0, -1, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                            Info = TweenInfo.new(6, Enum.EasingStyle.Sine)
                        });
                        local v947 = u940.WindDecal2:Clone();
                        v947.Start.Decal.Color3 = Color3.new(v944.Instance.Color.R * 3, v944.Instance.Color.G * 3, v944.Instance.Color.B * 3);
                        v947:ScaleTo(12);
                        local v948 = {
                            EndT = 1,
                            Model = v947
                        };
                        local v949 = u945:GetPivot() * CFrame.new(0, 22, 0);
                        local CFrame_Angles = CFrame.Angles;
                        local v950 = Random_new_ret:NextNumber(-360, 360);
                        v948.Anchor = v949 * CFrame_Angles(0, math.rad(v950), 1.5707963267948966);
                        v948.Info = TweenInfo.new(2, Enum.EasingStyle.Sine);
                        PlayMesh(v948);
                        local v951 = u940.LingerMesh:Clone();
                        v951.Start.Decal.Color3 = Color3.new(v944.Instance.Color.R * 3, v944.Instance.Color.G * 3, v944.Instance.Color.B * 3);
                        v951:ScaleTo(12);
                        local v952 = {
                            EndT = 1,
                            Model = v951
                        };
                        local v953 = u945:GetPivot() * CFrame.new(0, 12, 0);
                        local CFrame_Angles2 = CFrame.Angles;
                        local v954 = Random_new_ret:NextNumber(-360, 360);
                        v952.Anchor = v953 * CFrame_Angles2(0, math.rad(v954), 0);
                        v952.Info = TweenInfo.new(4, Enum.EasingStyle.Quad);
                        PlayMesh(v952);
                        local v955 = u940.Big:Clone();
                        v955.Start.Decal.Color3 = Color3.new(v944.Instance.Color.R * 3, v944.Instance.Color.G * 3, v944.Instance.Color.B * 3);
                        v955:ScaleTo(1);
                        local v956 = {
                            EndT = 1,
                            Model = v955
                        };
                        local v957 = u945:GetPivot() * CFrame.new(0, -80, 0);
                        local CFrame_Angles3 = CFrame.Angles;
                        local v958 = Random_new_ret:NextNumber(-360, 360);
                        v956.Anchor = v957 * CFrame_Angles3(0, math.rad(v958), 0);
                        v956.Info = TweenInfo.new(1, Enum.EasingStyle.Quad);
                        PlayMesh(v956);

                        local function YEA() -- Line: 5348
                            -- upvalues: u945 (copy), Random_new_ret (ref), Trail (copy), u940 (ref)
                            local Position = u945:GetPivot().Position;
                            local v959 = Random_new_ret:NextNumber(-40, -20);
                            local v960 = Position - Vector3.new(0, v959, 0);

                            for i = 1, 30 do
                                local v961 = Random_new_ret:NextNumber(-1, 1);
                                local v962 = Random_new_ret:NextNumber(0.1, 1);
                                local Vector3_new_ret = Vector3.new(v961, v962, Random_new_ret:NextNumber(-1, 1));
                                local v963 = {
                                    Drag = 1,
                                    Spread = 75,
                                    Gravity = Vector3.new(0, -5, 0),
                                    TurbulenceStrength = 350,
                                    Speed = Random_new_ret:NextNumber(120, 150),
                                    LifeTime = Random_new_ret:NextNumber(1, 2.5)
                                };
                                Trail.Create(v960, Vector3_new_ret, u940.NewTrail, v963);
                                task.wait(0.01);
                                local _ = i;
                            end;
                        end;

                        task.wait(0.25);
                        YEA();
                    end);

                    return;
                end;

                if not u936.dash then
                    task.spawn(function() -- Line: 5554, Name: FirstEvent
                        -- upvalues: u941 (copy), workspace_Thrown (copy), u940 (copy), Able (ref), HumanoidRootPart (copy), Char (copy), TweenService (copy), PlayTween (ref)
                        local u964 = u941._maid:give(Instance.new("Part"));
                        u964.Anchored = true;
                        u964.Transparency = 1;
                        u964.CanCollide = false;
                        u964.Parent = workspace_Thrown;
                        local u965 = u941._maid:give(u940.Spin:Clone());
                        u965.Name = "SpinNew";
                        u965.Parent = u964;
                        task.delay(0.1, function() -- Line: 5563
                            -- upvalues: Able (ref), u965 (copy)
                            Able({
                                On = true,
                                FX = u965
                            });
                        end);
                        task.spawn(function() -- Line: 5567
                            -- upvalues: HumanoidRootPart (ref), u964 (copy), Char (ref)
                            local v966 = tick();

                            while tick() - v966 < 1 do
                                local v967, v968, v969 = HumanoidRootPart.CFrame:ToOrientation();
                                u964:PivotTo(CFrame.new(Char.Torso.Position) * CFrame.Angles(v967, v968, v969));
                                game:GetService("RunService").RenderStepped:Wait();
                            end;
                        end);
                        local v970 = u941._maid:give(Instance.new("Highlight"));
                        v970.FillColor = Color3.new(1, 1, 1);
                        v970.FillTransparency = 0;
                        v970.OutlineTransparency = 1;
                        v970.Parent = Char;
                        TweenService:Create(v970, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                            FillTransparency = 1
                        }):Play();

                        for _, v in pairs({ Char["Left Arm"], Char["Right Leg"] }) do
                            local u971 = u941._maid:give(u940.TrailArm:Clone());
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = u971;
                            Weld.Part1 = v;
                            Weld.Parent = u971;
                            u971.Parent = workspace_Thrown;
                            task.delay(2, function() -- Line: 5594
                                -- upvalues: u971 (copy), PlayTween (ref)
                                for _, descendant in pairs(u971:GetDescendants()) do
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

                        for _, descendant in pairs(u965:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.RotSpeed = NumberRange.new(descendant.RotSpeed.Min * 3, descendant.RotSpeed.Max * 3);
                            end;
                        end;

                        task.delay(0.35, function() -- Line: 5613
                            -- upvalues: u965 (copy), Able (ref)
                            for _, descendant in pairs(u965:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.RotSpeed = NumberRange.new(descendant.RotSpeed.Min * 0.3, descendant.RotSpeed.Max * 0.3);
                                elseif descendant:IsA("ObjectValue") then
                                    descendant:SetAttribute("TimeScale", 0.9);
                                end;
                            end;

                            task.wait(0.05);
                            Able({
                                On = false,
                                FX = u965
                            });
                        end);
                    end);

                    return CONTINUE;
                end;

                task.spawn(function() -- Line: 5390, Name: DashEvent
                    -- upvalues: u941 (copy), Char (copy), TweenService (copy), u936 (copy), QuickFX (ref), u940 (copy), HumanoidRootPart (copy), LifeScale (ref), PlayAttachment (ref), Able (ref), workspace_Thrown (copy), PlayMesh (ref), Random_new_ret (copy)
                    local v972 = u941._maid:give(Instance.new("Highlight"));
                    v972.FillColor = Color3.new(1, 1, 1);
                    v972.FillTransparency = 0;
                    v972.OutlineTransparency = 1;
                    v972.Parent = Char;
                    TweenService:Create(v972, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                        FillTransparency = 1
                    }):Play();
                    local Bind = u936.Bind;
                    local v973, _, _ = CFrame.new(u936.startpentago.Position, u936.targetCFrame.Position):ToOrientation();
                    local u974 = v973 + 1.5707963267948966;
                    local v975 = QuickFX({
                        FX = u940.Dash,
                        Maid = u941._maid,
                        Anchor = HumanoidRootPart.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.new(0, 130, 0)
                    });
                    LifeScale({
                        Scale = 0.5,
                        FX = v975
                    });
                    PlayAttachment(v975);

                    local function Rest() -- Line: 5464
                        -- upvalues: QuickFX (ref), u940 (ref), u941 (ref), HumanoidRootPart (ref), Able (ref), workspace_Thrown (ref), TweenService (ref), Bind (copy), PlayMesh (ref), u974 (ref), Random_new_ret (ref)
                        local u976 = QuickFX({
                            FX = u940.NewFall,
                            Maid = u941._maid,
                            Anchor = HumanoidRootPart.CFrame
                        });
                        tick();
                        task.delay(0.95, function() -- Line: 5469
                            -- upvalues: Able (ref), u976 (copy)
                            Able({
                                On = false,
                                FX = u976
                            });
                        end);
                        local v977 = u941._maid:give(u940.Reda3:Clone());
                        local Scale = v977.Mesh.Scale;
                        v977.Parent = workspace_Thrown;
                        local v978 = u941._maid:give(u940.Wind2:Clone());
                        v978.Parent = workspace_Thrown;
                        local v979 = u941._maid:give(Instance.new("NumberValue"));
                        v979.Value = 0;
                        TweenService:Create(v979, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                            Value = 0.7
                        }):Play();
                        local u980 = u941._maid:give(Instance.new("NumberValue"));
                        u980.Value = 1;
                        task.delay(1, function() -- Line: 5491
                            -- upvalues: u980 (copy)
                            u980.Value = 2;
                        end);
                        local v981 = 0;

                        while Bind.Parent do
                            local v982, v983, _ = HumanoidRootPart.CFrame:ToOrientation();

                            if v981 % 5 == 0 then
                                local v984 = u940.Shockwave2:Clone();
                                v984:ScaleTo(3 * u980.Value);
                                local v985 = {
                                    T = 0.5,
                                    EndT = 1,
                                    Model = v984
                                };
                                local v986 = CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(0, v983, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local v987 = Random_new_ret:NextNumber(-360, 360);
                                v985.Anchor = v986 * CFrame_Angles(u974, math.rad(v987), 0) * CFrame.new(0, -33, 0);
                                v985.Info = TweenInfo.new(0.3, Enum.EasingStyle.Exponential);
                                PlayMesh(v985);
                            end;

                            if v981 % 7 == 0 then
                                local v988 = u940.New:Clone();
                                v988:ScaleTo(1 * u980.Value);
                                local v989 = {
                                    T = 0.5,
                                    EndT = 1,
                                    Model = v988
                                };
                                local v990 = CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(0, v983, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local v991 = Random_new_ret:NextNumber(-360, 360);
                                v989.Anchor = v990 * CFrame_Angles(u974 + 3.141592653589793, math.rad(v991), 0) * CFrame.new(0, 33, 0);
                                v989.Info = TweenInfo.new(0.1, Enum.EasingStyle.Exponential);
                                PlayMesh(v989);
                            end;

                            if v981 % 9 == 0 then
                                local v992 = u940.Wind:Clone();
                                v992:ScaleTo(5 * u980.Value);
                                local v993 = {
                                    T = 1,
                                    EndT = 1,
                                    Model = v992
                                };
                                local v994 = CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(0, v983, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local v995 = Random_new_ret:NextNumber(-360, 360);
                                v993.Anchor = v994 * CFrame_Angles(u974, math.rad(v995), 0) * CFrame.new(0, -33, 0);
                                v993.Info = TweenInfo.new(0.4, Enum.EasingStyle.Sine);
                                PlayMesh(v993);

                                for _, descendant in pairs(v992.Start:GetDescendants()) do
                                    if descendant:IsA("Decal") then
                                        descendant.Transparency = 0.9;
                                        TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                                            Transparency = 1
                                        }):Play();
                                    end;
                                end;
                            end;

                            v977.Mesh.Scale = Scale * Random_new_ret:NextNumber(1.5, 2.2) * v979.Value * u980.Value;
                            local v996 = CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(0, v983, 0);
                            local CFrame_Angles = CFrame.Angles;
                            local v997 = Random_new_ret:NextNumber(-360, 360);
                            v977:PivotTo(v996 * CFrame_Angles(u974, math.rad(v997), 1.5707963267948966) * CFrame.new(0, 0, 0));
                            local v998 = CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(0, v983, 0);
                            local CFrame_Angles2 = CFrame.Angles;
                            local v999 = Random_new_ret:NextNumber(-360, 360);
                            v978:PivotTo(v998 * CFrame_Angles2(u974, math.rad(v999), 1.5707963267948966) * CFrame.new(33, 0, 0));
                            v978.Mesh.Scale = Scale * Random_new_ret:NextNumber(1.5, 2.2) + Vector3.new(1.9499999, 0, 0) * u980.Value;
                            u976:PivotTo(CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(0, v983, 0) * CFrame.Angles(math.rad(v982), 0, 0));
                            v981 = v981 + 1;
                            task.wait(0.01);
                        end;

                        v977:Destroy();
                        v978:Destroy();
                    end;

                    task.wait(0.1);
                    Rest();
                end);
            end,

            SpacethrowRig = function(p1000, p1001, p1002, p1003) -- Line: 5642, Name: SpacethrowRig
                -- upvalues: CONTINUE (copy)
                local char = p1000.char;
                local Mech = p1000.Mech;
                local bind = p1000.bind;
                local u1004 = game.ReplicatedStorage.Resources.railRig:Clone();
                u1004.Parent = workspace.Thrown;
                game.Debris:AddItem(u1004, 10);

                if bind then
                    bind:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 5654
                        -- upvalues: bind (copy), u1004 (copy)
                        if not (bind and (bind.Parent and bind ~= nil)) and (u1004 and u1004.Parent) then
                            return u1004:Destroy("");
                        end;
                    end);
                end;

                local Animation = Instance.new("Animation");
                Animation.AnimationId = "rbxassetid://115661186107987";
                game.Debris:AddItem(Animation, 15);
                local v1005 = u1004.AnimationController:LoadAnimation(Animation);
                u1004:PivotTo(Mech.PrimaryPart.CFrame * CFrame.new(-0.345999986, -1104.01599, 131.542007, 1, 0, 0, 0, 1, 0, 0, 0, 1));

                if char:WaitForChild("RigAnimStartSpace", 10) then
                    u1004:PivotTo(Mech.PrimaryPart.CFrame * CFrame.new(-0.345999986, -1104.01599, 131.542007, 1, 0, 0, 0, 1, 0, 0, 0, 1));
                    v1005:Play();
                    v1005.TimePosition = 4.6;
                end;

                return CONTINUE;
            end,

            PivotClient = function(p1006, p1007, p1008, p1009) -- Line: 5679, Name: PivotClient
                -- upvalues: CONTINUE (copy)
                return CONTINUE;
            end,

            SunriseFinisher = function(p1010, p1011, p1012, p1013) -- Line: 5687, Name: SunriseFinisher
                -- upvalues: emulateEnvironment (copy), ts (copy), QuickFX (copy), smartEmit (copy), PlayAttachment (copy), Able (copy), PlayTween (copy), plr (copy), CONTINUE (copy)
                local sunrisefinisher = game.ReplicatedStorage.Resources.sunrisefinisher;
                local u1014, u1015 = emulateEnvironment(sunrisefinisher, {}, 18);
                local TweenService = game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                Random.new();
                local char = p1010.char;
                local HumanoidRootPart = char:FindFirstChild("HumanoidRootPart");
                local Humanoid = char:FindFirstChild("Humanoid");
                local u1016 = nil;

                for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == p1010.Anim then
                        u1016 = v;
                    end;
                end;

                local u1017 = false;

                local function checkers() -- Line: 5712
                    -- upvalues: u1017 (ref), u1016 (ref), char (copy)
                    if not u1017 and (u1016 and (not u1016 or (u1016.IsPlaying or char:FindFirstChild("AnimBypass")))) then
                        return true;
                    end;

                    u1017 = true;

                    return false;
                end;

                task.spawn(function() -- Line: 5721, Name: FirstEvent
                    -- upvalues: task_wait (copy), u1017 (ref), u1016 (ref), char (copy), QuickFX (ref), u1014 (copy), u1015 (copy), HumanoidRootPart (copy), smartEmit (ref), PlayAttachment (ref), Able (ref), TweenService (copy), sunrisefinisher (copy), workspace_Thrown (copy), PlayTween (ref), plr (ref)
                    task_wait(0.6);
                    local v1018;

                    if u1017 or not (u1016 and (not u1016 or (u1016.IsPlaying or char:FindFirstChild("AnimBypass")))) then
                        u1017 = true;
                        v1018 = false;
                    else
                        v1018 = true;
                    end;

                    if not v1018 then
                        return;
                    end;

                    local u1019 = QuickFX({
                        FX = u1014.Dust,
                        Maid = u1015._maid,
                        Anchor = HumanoidRootPart.CFrame * u1014.Dust:GetAttribute("Offset")
                    });

                    for i, v in pairs({
                        Ring7 = 1,
                        Sparks = 80,
                        Sparks2 = 40
                    }) do
                        local v1020 = u1019.Attachment:FindFirstChild(i);

                        if v1020 then
                            smartEmit(v1020, v);
                        end;
                    end;

                    PlayAttachment(u1019.Flash);

                    for i = 1, 6 do
                        local v1021 = u1019.Attachment:FindFirstChild("Ring" .. i);
                        local v1022;

                        if v1021 then
                            v1021.Enabled = true;
                            v1022 = i;
                        else
                            v1022 = i;
                        end;
                    end;

                    local v1023;

                    if u1017 or not (u1016 and (not u1016 or (u1016.IsPlaying or char:FindFirstChild("AnimBypass")))) then
                        u1017 = true;
                        v1023 = false;
                    else
                        v1023 = true;
                    end;

                    if not v1023 then
                        return;
                    end;

                    local u1024 = QuickFX({
                        FX = u1014.Ambience,
                        Maid = u1015._maid,
                        Anchor = u1019.CFrame * CFrame.Angles(0, 0, 1.5707963267948966)
                    });
                    Able({
                        On = true,
                        FX = u1024
                    });
                    u1019.Dust1.Enabled = true;
                    u1019.Dust2.Enabled = true;
                    local u1025 = QuickFX({
                        FX = u1014.Sphere,
                        Maid = u1015._maid,
                        Anchor = u1019.CFrame
                    });
                    u1025.Size = Vector3.new(0, 0, 0);
                    TweenService:Create(u1025, TweenInfo.new(0.85, Enum.EasingStyle.Quad), {
                        Size = Vector3.new(76.365, 76.222, 76.27)
                    }):Play();
                    local u1026 = QuickFX({
                        FX = u1014.Shadow,
                        Maid = u1015._maid,
                        Anchor = u1019.CFrame * CFrame.new(0, 0.3, 0)
                    });
                    u1026.Size = Vector3.new(0, 0, 0);
                    TweenService:Create(u1026, TweenInfo.new(0.85, Enum.EasingStyle.Quad), {
                        Size = Vector3.new(76, 0.01, 76)
                    }):Play();
                    TweenService:Create(u1025, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                        Transparency = 0.3
                    }):Play();
                    task.delay(0.4, function() -- Line: 5785
                        -- upvalues: u1017 (ref), u1016 (ref), char (ref), TweenService (ref), u1025 (copy), smartEmit (ref), u1019 (copy)
                        local v1027;

                        if u1017 or not (u1016 and (not u1016 or (u1016.IsPlaying or char:FindFirstChild("AnimBypass")))) then
                            u1017 = true;
                            v1027 = false;
                        else
                            v1027 = true;
                        end;

                        if not v1027 then
                            return;
                        end;

                        TweenService:Create(u1025, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                            Transparency = 0.9
                        }):Play();
                        smartEmit(u1019.Attachment.Ring7, 1);
                    end);
                    task.delay(0.6, function() -- Line: 5794
                        -- upvalues: u1017 (ref), u1016 (ref), char (ref), u1025 (copy), TweenService (ref)
                        local v1028;

                        if u1017 or not (u1016 and (not u1016 or (u1016.IsPlaying or char:FindFirstChild("AnimBypass")))) then
                            u1017 = true;
                            v1028 = false;
                        else
                            v1028 = true;
                        end;

                        if not v1028 then
                            return;
                        end;

                        u1025.Material = Enum.Material.ForceField;
                        TweenService:Create(u1025, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                            Transparency = 0
                        }):Play();
                    end);
                    task.delay(7.2, function() -- Line: 5803
                        -- upvalues: u1017 (ref), u1016 (ref), char (ref), u1024 (copy), u1019 (copy)
                        local v1029;

                        if u1017 or not (u1016 and (not u1016 or (u1016.IsPlaying or char:FindFirstChild("AnimBypass")))) then
                            u1017 = true;
                            v1029 = false;
                        else
                            v1029 = true;
                        end;

                        if not v1029 then
                            return;
                        end;

                        for _, descendant in pairs(u1024:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.TimeScale = 0.2;
                            end;
                        end;

                        for _, descendant in pairs(u1019:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.TimeScale = 0.2;
                            end;
                        end;
                    end);
                    game.Debris:AddItem(u1025, 18);

                    local function DashSlash() -- Line: 5824
                        -- upvalues: u1017 (ref), u1016 (ref), char (ref), QuickFX (ref), u1014 (ref), u1015 (ref), HumanoidRootPart (ref), PlayAttachment (ref), task_wait (ref), Able (ref), TweenService (ref), sunrisefinisher (ref), workspace_Thrown (ref), smartEmit (ref), PlayTween (ref), u1025 (copy), u1026 (copy), u1024 (copy), u1019 (copy), plr (ref)
                        local v1030;

                        if u1017 or not (u1016 and (not u1016 or (u1016.IsPlaying or char:FindFirstChild("AnimBypass")))) then
                            u1017 = true;
                            v1030 = false;
                        else
                            v1030 = true;
                        end;

                        if not v1030 then
                            return;
                        end;

                        PlayAttachment((QuickFX({
                            FX = u1014.DashSlash,
                            Maid = u1015._maid,
                            Anchor = HumanoidRootPart.CFrame * u1014.DashSlash:GetAttribute("Offset")
                        })));
                        task_wait(1.3);
                        local v1031;

                        if u1017 or not (u1016 and (not u1016 or (u1016.IsPlaying or char:FindFirstChild("AnimBypass")))) then
                            u1017 = true;
                            v1031 = false;
                        else
                            v1031 = true;
                        end;

                        if not v1031 then
                            return;
                        end;

                        local u1032 = QuickFX({
                            FX = u1014.Model,
                            Maid = u1015._maid,
                            Anchor = HumanoidRootPart.CFrame * CFrame.new(
                                2.09490252,
                                3.09536433,
                                -3.05903244,
                                -1,
                                -2.90804821e-26,
                                0,
                                2.90804821e-26,
                                1,
                                2.58493941e-26,
                                0,
                                -2.58493941e-26,
                                -1
                            )
                        });
                        PlayAttachment(u1032);
                        local u1033 = QuickFX({
                            FX = u1014.Slashfx,
                            Maid = u1015._maid,
                            Anchor = HumanoidRootPart.CFrame * u1014.Slashfx:GetAttribute("Offset")
                        });
                        Able({
                            On = true,
                            FX = u1033
                        });
                        Able({
                            On = true,
                            FX = u1032
                        });
                        task_wait(1.95);
                        local v1034;

                        if u1017 or not (u1016 and (not u1016 or (u1016.IsPlaying or char:FindFirstChild("AnimBypass")))) then
                            u1017 = true;
                            v1034 = false;
                        else
                            v1034 = true;
                        end;

                        if not v1034 then
                            return;
                        end;

                        local u1035 = {};
                        local u1036 = {};

                        for _, descendant in pairs(u1033:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.TimeScale = 0.01;
                                table.insert(u1035, descendant);
                                table.insert(u1036, descendant);
                            end;
                        end;

                        for _, descendant in pairs(u1032:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") and (descendant.Name ~= "spark1" and descendant.Name ~= "spark2") then
                                descendant.TimeScale = 0.01;
                                table.insert(u1035, descendant);

                                if descendant.Parent.Name == "Attachment" then
                                    table.insert(u1036, descendant);
                                end;
                            elseif descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;

                        for _, v in pairs(u1035) do
                            TweenService:Create(v, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                                TimeScale = 0
                            }):Play();
                        end;

                        task.delay(2.7, function() -- Line: 5884
                            -- upvalues: u1017 (ref), u1016 (ref), char (ref), sunrisefinisher (ref), u1015 (ref), u1014 (ref), workspace_Thrown (ref), smartEmit (ref), task_wait (ref), u1036 (copy), PlayTween (ref), TweenService (ref), u1025 (ref), QuickFX (ref), HumanoidRootPart (ref), Able (ref), PlayAttachment (ref), u1035 (copy), u1026 (ref), u1032 (copy), u1033 (copy), u1024 (ref), u1019 (ref), plr (ref)
                            local v1037;

                            if u1017 or not (u1016 and (not u1016 or (u1016.IsPlaying or char:FindFirstChild("AnimBypass")))) then
                                u1017 = true;
                                v1037 = false;
                            else
                                v1037 = true;
                            end;

                            if not v1037 then
                                return;
                            end;

                            local v1038 = sunrisefinisher.KatanaCopy:Clone();
                            v1038.Parent = char;
                            local v1039 = v1038:FindFirstChildOfClass("Motor6D");
                            v1039.Parent = char["Right Arm"];
                            v1039.Part0 = char["Right Arm"];
                            v1039.Part1 = v1038.WeaponHold;
                            game.Debris:AddItem(v1038, 4);
                            game.Debris:AddItem(v1039, 4);
                            local v1040 = v1038 and v1038:FindFirstChild("Circle.002");

                            if v1040 then
                                local v1041 = u1015._maid:give(u1014["Circle.002"]:Clone());
                                local Weld = Instance.new("Weld");
                                Weld.Part0 = v1040;
                                Weld.Part1 = v1041;
                                Weld.Parent = v1041;
                                v1041.Parent = workspace_Thrown;
                                smartEmit(v1041.Attachment.SheatheSwirl, 10);
                            end;

                            task_wait(0.54);
                            local v1042;

                            if u1017 or not (u1016 and (not u1016 or (u1016.IsPlaying or char:FindFirstChild("AnimBypass")))) then
                                u1017 = true;
                                v1042 = false;
                            else
                                v1042 = true;
                            end;

                            if not v1042 then
                                return;
                            end;

                            for _, v in pairs(u1036) do
                                if v:IsA("ParticleEmitter") then
                                    PlayTween(v, {
                                        Time = 0.6,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Color = ColorSequence.new(Color3.fromRGB(252, 6, 0))
                                        }
                                    });
                                end;
                            end;

                            TweenService:Create(u1025, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {
                                Color = Color3.new(1, 0, 0)
                            }):Play();
                            task_wait(0.4);
                            local v1043;

                            if u1017 or not (u1016 and (not u1016 or (u1016.IsPlaying or char:FindFirstChild("AnimBypass")))) then
                                u1017 = true;
                                v1043 = false;
                            else
                                v1043 = true;
                            end;

                            if not v1043 then
                                return;
                            end;

                            local v1044 = QuickFX({
                                FX = u1014.FIRE,
                                Maid = u1015._maid,
                                Anchor = HumanoidRootPart.CFrame * u1014.Dust:GetAttribute("Offset")
                            });
                            Able({
                                On = true,
                                FX = v1044
                            });
                            local u1045 = QuickFX({
                                FX = u1014.omg,
                                Maid = u1015._maid,
                                Anchor = HumanoidRootPart.CFrame * CFrame.new(
                                    -0.132717848,
                                    0.388669252,
                                    -6.16826057,
                                    1,
                                    -2.90804821e-26,
                                    0,
                                    -2.90804821e-26,
                                    1,
                                    -2.58493941e-26,
                                    0,
                                    -2.58493941e-26,
                                    1
                                ) * CFrame.new(0, -2, 0)
                            });
                            PlayAttachment(u1045.Kanji);
                            Able({
                                On = true,
                                FX = v1044
                            });
                            task_wait(0.8);
                            Able({
                                On = false,
                                FX = v1044
                            });
                            task_wait(0.8);
                            task.delay(0.01, function() -- Line: 5953
                                -- upvalues: u1017 (ref), u1016 (ref), char (ref), Able (ref), u1045 (copy), task_wait (ref)
                                local v1046;

                                if u1017 or not (u1016 and (not u1016 or (u1016.IsPlaying or char:FindFirstChild("AnimBypass")))) then
                                    u1017 = true;
                                    v1046 = false;
                                else
                                    v1046 = true;
                                end;

                                if not v1046 then
                                    return;
                                end;

                                Able({
                                    On = true,
                                    FX = u1045.FinalExplosion.Stars
                                });
                                task_wait(0.4);
                                Able({
                                    On = false,
                                    FX = u1045.FinalExplosion.Stars
                                });
                            end);

                            for _, v in pairs(u1035) do
                                v.Enabled = false;
                                TweenService:Create(v, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                                    TimeScale = 1
                                }):Play();
                            end;

                            task_wait(0.5);
                            Able({
                                On = false,
                                FX = u1045.FinalExplosion.Stars
                            });
                            u1045.FinalExplosion.Stars:Destroy();
                            PlayAttachment(u1045.FinalExplosion);
                            u1026:Destroy();
                            Able({
                                On = false,
                                FX = u1032
                            });
                            Able({
                                On = false,
                                FX = u1033
                            });
                            Able({
                                On = false,
                                FX = u1024
                            });
                            Able({
                                On = false,
                                FX = u1019
                            });
                            local v1047;

                            if u1017 or not (u1016 and (not u1016 or (u1016.IsPlaying or char:FindFirstChild("AnimBypass")))) then
                                u1017 = true;
                                v1047 = false;
                            else
                                v1047 = true;
                            end;

                            if v1047 then
                                smartEmit(u1019.Dust3, 150);
                                smartEmit(u1019.Dust4, 150);
                            end;

                            for _, descendant in pairs(u1024:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.TimeScale = 1;
                                end;
                            end;

                            for _, descendant in pairs(u1019:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.TimeScale = 1;
                                end;
                            end;

                            for _, descendant in pairs(u1033:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.TimeScale = 1;
                                end;
                            end;

                            for _, descendant in pairs(u1032:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.TimeScale = 1;
                                end;
                            end;

                            TweenService:Create(u1025, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {
                                Transparency = 1,
                                Size = Vector3.new(109.418, 109.494, 109.281)
                            }):Play();
                            task_wait(0.8);

                            if game.Players:GetPlayerFromCharacter(char) ~= plr then
                                return;
                            end;

                            local u1048 = u1015._maid:give(u1014.ScreenCover:Clone());
                            u1048.Parent = game.Players:GetPlayerFromCharacter(char).PlayerGui.MobileJunk;
                            TweenService:Create(u1048.Frame, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                BackgroundTransparency = 0
                            }):Play();
                            task_wait(0.2);
                            TweenService:Create(u1048.Frame, TweenInfo.new(0.65, Enum.EasingStyle.Sine), {
                                BackgroundColor3 = Color3.new(0, 0, 0)
                            }):Play();
                            task.delay(0.55, function() -- Line: 6022
                                -- upvalues: char (ref)
                                local Accessory = Instance.new("Accessory");
                                Accessory.Name = "StopCutsceneFire";
                                Accessory:SetAttribute("CoreDelay", 0.3);
                                Accessory.Parent = char;
                                game.Debris:AddItem(Accessory, 1);
                            end);
                            task.delay(0.7, function() -- Line: 6029
                                -- upvalues: TweenService (ref), u1048 (copy)
                                TweenService:Create(u1048.Frame, TweenInfo.new(0.35, Enum.EasingStyle.Sine), {
                                    BackgroundTransparency = 1
                                }):Play();
                            end);
                            game.Debris:AddItem(u1048, 2);
                        end);
                    end;

                    task.delay(4.7, function() -- Line: 6043
                        -- upvalues: u1017 (ref), u1016 (ref), char (ref), DashSlash (copy)
                        local v1049;

                        if u1017 or not (u1016 and (not u1016 or (u1016.IsPlaying or char:FindFirstChild("AnimBypass")))) then
                            u1017 = true;
                            v1049 = false;
                        else
                            v1049 = true;
                        end;

                        if not v1049 then
                            return;
                        end;

                        DashSlash();
                    end);
                    task_wait(18);
                    Able({
                        On = false,
                        FX = u1019
                    });
                    Able({
                        On = false,
                        FX = u1024
                    });
                end);

                return CONTINUE;
            end,

            CutsceneReplication = function(p1050, p1051, p1052, p1053) -- Line: 6068, Name: CutsceneReplication
                -- upvalues: CONTINUE (copy)
                local shared_CutsceneEvent_ret = shared.CutsceneEvent(p1050.Data);

                if p1050.Data.StopAfter then
                    local u1055 = p1050.Data.Char.ChildAdded:Connect(function(p1054) -- Line: 6073
                        -- upvalues: shared_CutsceneEvent_ret (copy)
                        if p1054.Name == "StopCutsceneFire" then
                            shared_CutsceneEvent_ret();
                        end;
                    end);
                    task.delay(25, function() -- Line: 6087
                        -- upvalues: u1055 (ref)
                        if u1055 then
                            return u1055:Disconnect();
                        end;
                    end);
                end;

                return CONTINUE;
            end,

            PrepareMap = function(u1056, p1057, p1058, p1059) -- Line: 6096, Name: PrepareMap
                -- upvalues: CONTINUE (copy)
                local CFrame_new_ret = CFrame.new(-329.01297, 209.578278, 173.17514, -1, 0, 0, 0, 1, 0, 0, 0, -1);
                local u1060 = nil;
                local u1061 = nil;
                local u1062 = {
                    Enabled = true,
                    Debug = true,
                    ContainerDepth = 2,
                    TargetSeconds = 3,
                    MaxSecondsPerStep = 0.012,
                    MinJobsPerStep = 1,
                    MaxJobsPerStep = 16,
                    StepWait = 0.01,
                    ProgressEveryJobs = 25,
                    DestroyAfter = 32,
                    ReadyAttribute = "PrepareMapReady",
                    LoadingAttribute = "PrepareMapBatching"
                };

                local function resolvePrepareMapCFrame(p1063) -- Line: 6118
                    if typeof(p1063) == "CFrame" then
                        return p1063;
                    end;

                    if typeof(p1063) == "Instance" and p1063:IsA("CFrameValue") then
                        return p1063.Value;
                    end;

                    return nil;
                end;

                local function getPrepareMapMechCharacter(p1064) -- Line: 6130
                    if typeof(p1064) ~= "Instance" or not p1064:IsA("Model") then
                        return nil;
                    end;

                    local Parent = p1064.Parent;

                    if Parent and Parent:IsA("Model") then
                        return Parent;
                    end;

                    return nil;
                end;

                local function getPrepareMapTargetCFrame() -- Line: 6143
                    -- upvalues: u1056 (copy), CFrame_new_ret (copy)
                    local cframe = u1056.cframe;

                    if typeof(cframe) ~= "CFrame" then
                        if typeof(cframe) == "Instance" and cframe:IsA("CFrameValue") then
                            cframe = cframe.Value;
                        else
                            cframe = nil;
                        end;
                    end;

                    if not cframe then
                        return nil;
                    end;

                    local mechfound = u1056.mechfound;

                    if typeof(mechfound) ~= "Instance" or not (mechfound:IsA("Model") and mechfound.PrimaryPart) then
                        return cframe;
                    end;

                    local v1065;

                    if typeof(mechfound) == "Instance" and mechfound:IsA("Model") then
                        v1065 = mechfound.Parent;

                        if not (v1065 and v1065:IsA("Model")) then
                            v1065 = nil;
                        end;
                    else
                        v1065 = nil;
                    end;

                    if v1065 then
                        return cframe * v1065:GetPivot():ToObjectSpace(mechfound.PrimaryPart.CFrame) * CFrame_new_ret;
                    end;

                    return cframe * CFrame_new_ret;
                end;

                local function transformPrepareMapCFrame(p1066) -- Line: 6163
                    -- upvalues: u1060 (ref), u1061 (ref)
                    if u1060 and u1061 then
                        return u1060 * u1061:ToObjectSpace(p1066);
                    end;

                    return p1066;
                end;

                local function alignPrepareMapClone(u1067, u1068) -- Line: 6171
                    -- upvalues: u1060 (ref), u1061 (ref)
                    if not (u1067 and (u1068 and (u1060 and u1061))) then
                        return;
                    end;

                    pcall(function() -- Line: 6176
                        -- upvalues: u1067 (copy), u1068 (copy), u1060 (ref), u1061 (ref)
                        if u1067:IsA("Model") and u1068:IsA("Model") then
                            local Pivot = u1068:GetPivot();

                            if u1060 and u1061 then
                                Pivot = u1060 * u1061:ToObjectSpace(Pivot);
                            end;

                            u1067:PivotTo(Pivot);

                            return;
                        end;

                        if not (u1067:IsA("BasePart") and u1068:IsA("BasePart")) then
                            for _, descendant in ipairs(u1067:GetDescendants()) do
                                if descendant:IsA("BasePart") then
                                    local CFrame2 = descendant.CFrame;

                                    if u1060 and u1061 then
                                        CFrame2 = u1060 * u1061:ToObjectSpace(CFrame2);
                                    end;

                                    descendant.CFrame = CFrame2;
                                end;
                            end;

                            return;
                        end;

                        local CFrame2 = u1068.CFrame;

                        if u1060 and u1061 then
                            CFrame2 = u1060 * u1061:ToObjectSpace(CFrame2);
                        end;

                        u1067.CFrame = CFrame2;
                    end);
                end;

                local function indexPrepareMapClone(p1069, p1070, p1071, p1072, p1073) -- Line: 6191
                    -- upvalues: indexPrepareMapClone (copy)
                    if typeof(p1069) ~= "Instance" or typeof(p1070) ~= "Instance" then
                        return;
                    end;

                    p1071[p1069] = p1070;

                    if p1069:IsA("BasePart") and p1070:IsA("BasePart") then
                        p1072[p1069] = p1069.Anchored;

                        if not p1070.Anchored then
                            p1070.Anchored = true;
                        end;
                    end;

                    if not p1073 then
                        return;
                    end;

                    local Children = p1070:GetChildren();
                    local v1074 = {};

                    for _, child in ipairs(p1069:GetChildren()) do
                        if child.Archivable then
                            local v1075 = child;
                            local v1076 = nil;

                            for i, v in ipairs(Children) do
                                if not (v1074[i] or (v.Name ~= v1075.Name or v.ClassName ~= v1075.ClassName)) then
                                    v1074[i] = true;
                                    v1076 = v;
                                    break;
                                end;
                            end;

                            if v1076 then
                                indexPrepareMapClone(v1075, v1076, p1071, p1072, true);
                            end;
                        end;
                    end;
                end;

                local function remapPrepareMapReference(p1077, p1078) -- Line: 6231
                    if typeof(p1077) == "Instance" then
                        return p1078[p1077] or p1077;
                    end;

                    return p1077;
                end;

                local function copyMappedPrepareMapProperty(u1079, u1080, u1081, u1082) -- Line: 6239
                    local success, result = pcall(function() -- Line: 6240
                        -- upvalues: u1079 (copy), u1081 (copy)
                        return u1079[u1081];
                    end);

                    return success and (pcall(function() -- Line: 6248
                        -- upvalues: u1080 (copy), u1081 (copy), result (copy), u1082 (copy)
                        local v1083 = result;
                        local v1084 = u1082;

                        if typeof(v1083) == "Instance" then
                            v1083 = v1084[v1083] or v1083;
                        end;

                        u1080[u1081] = v1083;
                    end) and 1 or 0) or 0;
                end;

                local function repairPrepareMapReferences(p1085, u1086) -- Line: 6255
                    -- upvalues: copyMappedPrepareMapProperty (copy)
                    local u1087 = 0;
                    local u1088 = 0;

                    local function repairSource(p1089) -- Line: 6259
                        -- upvalues: u1086 (copy), u1087 (ref), u1088 (ref), copyMappedPrepareMapProperty (ref)
                        local v1090 = u1086[p1089];

                        if not v1090 then
                            return;
                        end;

                        if p1089:IsA("JointInstance") or (p1089:IsA("WeldConstraint") or p1089:IsA("NoCollisionConstraint")) then
                            u1087 = u1087 + 1;
                            u1088 = u1088 + copyMappedPrepareMapProperty(p1089, v1090, "Part0", u1086);
                            u1088 = u1088 + copyMappedPrepareMapProperty(p1089, v1090, "Part1", u1086);
                        end;

                        if p1089:IsA("Constraint") then
                            u1087 = u1087 + 1;
                            u1088 = u1088 + copyMappedPrepareMapProperty(p1089, v1090, "Attachment0", u1086);
                            u1088 = u1088 + copyMappedPrepareMapProperty(p1089, v1090, "Attachment1", u1086);
                        end;
                    end;

                    repairSource(p1085);

                    for _, descendant in ipairs(p1085:GetDescendants()) do
                        repairSource(descendant);
                    end;

                    return u1087, u1088;
                end;

                local function restorePrepareMapAnchors(p1091, p1092) -- Line: 6287
                    local v1093 = 0;

                    for i, v in pairs(p1092) do
                        local v1094 = p1091[i];

                        if v1094 and v1094:IsA("BasePart") then
                            v1094.Anchored = v;
                            v1093 = v1093 + 1;
                        end;
                    end;

                    return v1093;
                end;

                local function shallowClonePrepareMapInstance(u1095) -- Line: 6301
                    local Children = u1095:GetChildren();
                    local v1096 = {};

                    for i, v in ipairs(Children) do
                        v1096[i] = v.Archivable;
                        v.Archivable = false;
                    end;

                    local success, result = pcall(function() -- Line: 6310
                        -- upvalues: u1095 (copy)
                        return u1095:Clone();
                    end);

                    for i, v in ipairs(Children) do
                        v.Archivable = v1096[i];
                    end;

                    return success and result and result or nil;
                end;

                local function shouldSplitPrepareMapInstance(p1097, p1098) -- Line: 6325
                    if p1098 >= 2 then
                        return false;
                    end;

                    if p1097:IsA("Model") or p1097:IsA("Folder") then
                        return #p1097:GetChildren() > 0;
                    end;

                    return false;
                end;

                local function countPrepareMapJobs(p1099, p1100) -- Line: 6337
                    -- upvalues: u1062 (copy), countPrepareMapJobs (copy)
                    local v1101 = 0;

                    for _, child in ipairs(p1099:GetChildren()) do
                        v1101 = v1101 + 1;
                        local v1102;

                        if u1062.ContainerDepth <= p1100 or not (child:IsA("Model") or child:IsA("Folder")) then
                            v1102 = false;
                        else
                            v1102 = #child:GetChildren() > 0;
                        end;

                        if v1102 then
                            v1101 = v1101 + countPrepareMapJobs(child, p1100 + 1);
                        end;
                    end;

                    return v1101;
                end;

                local u1128 = (function() -- Line: 6350, Name: startPrepareMapBatch
                    -- upvalues: u1060 (ref), getPrepareMapTargetCFrame (copy), u1061 (ref), shallowClonePrepareMapInstance (copy), u1056 (copy), countPrepareMapJobs (copy), u1062 (copy), indexPrepareMapClone (copy), repairPrepareMapReferences (copy), restorePrepareMapAnchors (copy)
                    local ClonedMap = game.ReplicatedStorage.Resources:FindFirstChild("ClonedMap");

                    if not ClonedMap then
                        return nil;
                    end;

                    u1060 = getPrepareMapTargetCFrame();

                    if ClonedMap:IsA("Model") then
                        u1061 = ClonedMap:GetPivot();
                    end;

                    local u1103 = {};
                    local u1104 = {};
                    local game_ReplicatedStorage = game.ReplicatedStorage;
                    local u1105 = shallowClonePrepareMapInstance(ClonedMap);

                    if not u1105 then
                        return nil;
                    end;

                    if typeof(ClonedMap) == "Instance" and typeof(u1105) == "Instance" then
                        u1103[ClonedMap] = u1105;

                        if ClonedMap:IsA("BasePart") and u1105:IsA("BasePart") then
                            u1104[ClonedMap] = ClonedMap.Anchored;

                            if not u1105.Anchored then
                                u1105.Anchored = true;
                            end;
                        end;
                    end;

                    u1105.Name = "ClonedMap";
                    u1105:SetAttribute("seed", u1056.seed);
                    u1105:SetAttribute("PrepareMapReady", false);
                    u1105:SetAttribute("PrepareMapBatching", true);
                    u1105.Parent = game_ReplicatedStorage;
                    local u1106 = countPrepareMapJobs(ClonedMap, 1);
                    local u1107 = tick();
                    local u1108 = {};
                    local u1109 = 1;
                    local u1110 = 0;

                    for _, child in ipairs(ClonedMap:GetChildren()) do
                        table.insert(u1108, {
                            depth = 1,
                            source = child,
                            parent = u1105
                        });
                    end;

                    task.spawn(function() -- Line: 6407
                        -- upvalues: u1105 (copy), u1109 (ref), u1108 (copy), u1107 (copy), u1106 (copy), u1110 (ref), u1062 (ref), shallowClonePrepareMapInstance (ref), u1103 (copy), u1104 (copy), indexPrepareMapClone (ref), repairPrepareMapReferences (ref), ClonedMap (copy), u1060 (ref), u1061 (ref), restorePrepareMapAnchors (ref)
                        while true do
                            local v1111, v1112, v1113, v1114, v1115, u1116, v1117, v1118, v1119, v1120, v1121, v1122, v1123, v1124;

                            while true do
                                if not u1105.Parent or u1109 > #u1108 then
                                    if not u1105.Parent then
                                        return;
                                    end;

                                    local v1125 = 3 - (tick() - u1107);

                                    if v1125 > 0 then
                                        task.wait(v1125);
                                    end;

                                    if not u1105.Parent then
                                        return;
                                    end;

                                    local _, _ = repairPrepareMapReferences(ClonedMap, u1103);
                                    local u1126 = u1105;
                                    local u1127 = ClonedMap;

                                    if u1126 and (u1127 and (u1060 and u1061)) then
                                        pcall(function() -- Line: 6176
                                            -- upvalues: u1126 (copy), u1127 (copy), u1060 (ref), u1061 (ref)
                                            if u1126:IsA("Model") and u1127:IsA("Model") then
                                                local Pivot = u1127:GetPivot();

                                                if u1060 and u1061 then
                                                    Pivot = u1060 * u1061:ToObjectSpace(Pivot);
                                                end;

                                                u1126:PivotTo(Pivot);

                                                return;
                                            end;

                                            if not (u1126:IsA("BasePart") and u1127:IsA("BasePart")) then
                                                for _, descendant in ipairs(u1126:GetDescendants()) do
                                                    if descendant:IsA("BasePart") then
                                                        local CFrame2 = descendant.CFrame;

                                                        if u1060 and u1061 then
                                                            CFrame2 = u1060 * u1061:ToObjectSpace(CFrame2);
                                                        end;

                                                        descendant.CFrame = CFrame2;
                                                    end;
                                                end;

                                                return;
                                            end;

                                            local CFrame2 = u1127.CFrame;

                                            if u1060 and u1061 then
                                                CFrame2 = u1060 * u1061:ToObjectSpace(CFrame2);
                                            end;

                                            u1126.CFrame = CFrame2;
                                        end);
                                    end;

                                    restorePrepareMapAnchors(u1103, u1104);
                                    u1105.Parent = workspace.Thrown;
                                    u1105:SetAttribute("PrepareMapBatching", false);
                                    u1105:SetAttribute("PrepareMapReady", true);

                                    return;
                                end;

                                v1111 = tick() - u1107;
                                v1112 = v1111 >= 3;
                                v1113 = u1106;

                                if not v1112 then
                                    break;
                                end;

                                v1114 = os.clock();
                                v1115 = 0;

                                repeat
                                    u1116 = u1108[u1109];
                                    u1108[u1109] = nil;
                                    u1109 = u1109 + 1;

                                    if u1116 and (u1116.source and (u1116.parent and u1116.parent.Parent)) then
                                        v1117 = u1116.source;

                                        if u1116.depth >= u1062.ContainerDepth or not (v1117:IsA("Model") or v1117:IsA("Folder")) then
                                            v1118 = false;
                                        else
                                            v1118 = #v1117:GetChildren() > 0;
                                        end;

                                        if v1118 then
                                            v1119 = shallowClonePrepareMapInstance(u1116.source);

                                            if v1119 then
                                                v1120 = u1116.source;
                                                v1121 = u1103;
                                                v1122 = u1104;

                                                if typeof(v1120) == "Instance" and typeof(v1119) == "Instance" then
                                                    v1121[v1120] = v1119;

                                                    if v1120:IsA("BasePart") and v1119:IsA("BasePart") then
                                                        v1122[v1120] = v1120.Anchored;

                                                        if not v1119.Anchored then
                                                            v1119.Anchored = true;
                                                        end;
                                                    end;
                                                end;

                                                v1119.Parent = u1116.parent;

                                                for _, child in ipairs(u1116.source:GetChildren()) do
                                                    table.insert(u1108, {
                                                        source = child,
                                                        parent = v1119,
                                                        depth = u1116.depth + 1
                                                    });
                                                end;
                                            end;
                                        else
                                            v1123, v1124 = pcall(function() -- Line: 6447
                                                -- upvalues: u1116 (copy)
                                                return u1116.source:Clone();
                                            end);

                                            if v1123 and v1124 then
                                                indexPrepareMapClone(u1116.source, v1124, u1103, u1104, true);
                                                v1124.Parent = u1116.parent;
                                            end;
                                        end;
                                    end;

                                    u1110 = u1110 + 1;
                                    v1115 = v1115 + 1;
                                until not (u1109 <= #u1108 and (v1112 or v1113 > u1110) and ((v1112 or v1115 < 16) and (v1112 or (v1115 < 1 or os.clock() - v1114 < 0.012))));

                                if u1109 <= #u1108 and not v1112 then
                                    task.wait(0.01);
                                end;
                            end;

                            local math_ceil_ret = math.ceil(u1106 * (v1111 / 3));
                            v1113 = math.clamp(math_ceil_ret, 1, u1106);

                            if v1113 <= u1110 then
                                task.wait(0.01);
                            else
                                v1114 = os.clock();
                                v1115 = 0;

                                repeat
                                    u1116 = u1108[u1109];
                                    u1108[u1109] = nil;
                                    u1109 = u1109 + 1;

                                    if u1116 and (u1116.source and (u1116.parent and u1116.parent.Parent)) then
                                        v1117 = u1116.source;

                                        if u1116.depth >= u1062.ContainerDepth or not (v1117:IsA("Model") or v1117:IsA("Folder")) then
                                            v1118 = false;
                                        else
                                            v1118 = #v1117:GetChildren() > 0;
                                        end;

                                        if v1118 then
                                            v1119 = shallowClonePrepareMapInstance(u1116.source);

                                            if v1119 then
                                                v1120 = u1116.source;
                                                v1121 = u1103;
                                                v1122 = u1104;

                                                if typeof(v1120) == "Instance" and typeof(v1119) == "Instance" then
                                                    v1121[v1120] = v1119;

                                                    if v1120:IsA("BasePart") and v1119:IsA("BasePart") then
                                                        v1122[v1120] = v1120.Anchored;

                                                        if not v1119.Anchored then
                                                            v1119.Anchored = true;
                                                        end;
                                                    end;
                                                end;

                                                v1119.Parent = u1116.parent;

                                                for _, child in ipairs(u1116.source:GetChildren()) do
                                                    table.insert(u1108, {
                                                        source = child,
                                                        parent = v1119,
                                                        depth = u1116.depth + 1
                                                    });
                                                end;
                                            end;
                                        else
                                            v1123, v1124 = pcall(function() -- Line: 6447
                                                -- upvalues: u1116 (copy)
                                                return u1116.source:Clone();
                                            end);

                                            if v1123 and v1124 then
                                                indexPrepareMapClone(u1116.source, v1124, u1103, u1104, true);
                                                v1124.Parent = u1116.parent;
                                            end;
                                        end;
                                    end;

                                    u1110 = u1110 + 1;
                                    v1115 = v1115 + 1;
                                until not (u1109 <= #u1108 and (v1112 or v1113 > u1110) and ((v1112 or v1115 < 16) and (v1112 or (v1115 < 1 or os.clock() - v1114 < 0.012))));

                                if u1109 <= #u1108 and not v1112 then
                                    task.wait(0.01);
                                end;
                            end;
                        end;
                    end);

                    return u1105;
                end)();

                if u1128 then
                    task.delay(32, function() -- Line: 6508
                        -- upvalues: u1128 (copy)
                        if u1128 and u1128.Parent then
                            return u1128:Destroy("");
                        end;
                    end);

                    if u1056.bind then
                        u1056.bind:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 6510
                            -- upvalues: u1056 (copy), u1128 (copy)
                            if not (u1056.bind and u1056.bind.Parent) and (u1128 and u1128.Parent) then
                                return u1128:Destroy("");
                            end;
                        end);
                    end;

                    return CONTINUE;
                end;
            end
        };
    end)(),
    (function(...) -- Line: 6518
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local ts = Shared.ts;
        local debris = Shared.debris;
        local TS = Shared.TS;
        local smartEmit = Shared.smartEmit;
        local rnum = Shared.rnum;
        local incam = Shared.incam;
        local ray = Shared.ray;
        local LifeScale = Shared.LifeScale;
        local v1222 = {
            WeaponDrop = function(p1129, p1130, p1131, p1132) -- Line: 6536, Name: WeaponDrop
                -- upvalues: debris (copy), ts (copy), rnum (copy), CONTINUE (copy)
                local v1133 = {
                    Shotgun = { 83302939777172, 131261916134059, 84525237411168 },
                    Deagle = { 106891258532333, 71668049190080 },
                    Deagle2 = { 90519444245481, 133575137132376 },
                    Machete = { 96548343127611, 111192197807081 },
                    Sniper = { 83302939777172, 131261916134059, 84525237411168 },
                    Axe = {
                        metal = { 96548343127611, 111192197807081 },
                        default = { 118387979983599, 121612730747964, 136743054926321 }
                    }
                };
                local Char = p1129.Char;
                local WeaponName = p1129.WeaponName;

                if not (Char and WeaponName) then
                    return;
                end;

                local v1134 = Char:FindFirstChild(WeaponName);

                if v1134 then
                    local u1135 = v1134:Clone();
                    local ObjectValue = Instance.new("ObjectValue");
                    game.Debris:AddItem(ObjectValue, 2);
                    ObjectValue.Value = u1135;
                    ObjectValue.Name = "RecentDrop" .. v1134.Name;

                    for _, descendant in pairs(u1135:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            if tostring(u1135) ~= "Shotgun" and tostring(u1135) ~= "Sniper" then
                                descendant.Velocity = Vector3.new(0, 0, 0);
                            end;

                            descendant.Anchored = false;
                            descendant.CanCollide = true;
                            descendant.CanQuery = false;
                            descendant.CanTouch = true;
                            descendant.CollisionGroup = "nocol";
                        end;
                    end;

                    u1135.Parent = workspace:FindFirstChild("Thrown");
                    ObjectValue.Parent = Char;
                    v1134:Destroy();

                    if WeaponName == "Axe" then
                        local u1136 = u1135:FindFirstChildOfClass("MeshPart");
                        local u1137 = u1136.CFrame.RightVector * (math.random(100) <= 65 and 1 or -1);
                        local math_random_ret = math.random(5, 8);
                        task.spawn(function() -- Line: 6591
                            -- upvalues: math_random_ret (copy), u1136 (copy), u1137 (copy)
                            for i = 1, math_random_ret do
                                u1136:ApplyImpulseAtPosition(Vector3.new(0, -5 / math_random_ret, 0), u1136.Position + u1137 * 5);
                                task.wait();
                                local _ = i;
                            end;
                        end);
                    end;

                    if WeaponName == "Shotgun" or WeaponName == "Sniper" then
                        local v1138 = WeaponName == "Sniper" and math.random(12, 18) or math.random(55, 75);
                        local HumanoidRootPart = Char:FindFirstChild("HumanoidRootPart");
                        local Handle = u1135:FindFirstChild("Handle");

                        if HumanoidRootPart and Handle then
                            local BodyVelocity = Instance.new("BodyVelocity");
                            BodyVelocity.MaxForce = Vector3.new(400000, 400000, 400000);
                            BodyVelocity.Velocity = -HumanoidRootPart.CFrame.LookVector * v1138;
                            BodyVelocity.Parent = Handle;
                            debris:AddItem(BodyVelocity, 0.1);
                        end;
                    end;

                    task.delay(5, function() -- Line: 6613
                        -- upvalues: u1135 (copy), ts (ref)
                        for _, descendant in pairs(u1135:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                ts:Create(descendant, TweenInfo.new(0.35, Enum.EasingStyle.Quad), {
                                    Transparency = 1
                                }):Play();
                            end;
                        end;
                    end);
                    local u1139 = v1133[WeaponName];

                    if u1139 then
                        local function play(p1140, p1141) -- Line: 6624
                            -- upvalues: rnum (ref)
                            if p1140 and #p1140 > 0 then
                                local shared_sfx = shared.sfx;
                                local v1142 = {
                                    Volume = 0.65
                                };
                                local v1143 = p1140[math.random(1, #p1140)];
                                v1142.SoundId = "rbxassetid://" .. tostring(v1143);
                                v1142.CFrame = p1141.CFrame;
                                v1142.PlaybackSpeed = rnum(0.9, 1.1);
                                shared_sfx(v1142):Play();
                            end;
                        end;

                        local u1144 = {};
                        local u1145 = false;

                        local function kill() -- Line: 6636
                            -- upvalues: u1145 (ref), u1144 (copy)
                            u1145 = true;

                            for _, v in pairs(u1144) do
                                v:Disconnect();
                            end;
                        end;

                        for _, descendant in pairs(u1135:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                local v1151 = descendant.Touched:Connect(function(p1146) -- Line: 6646
                                    -- upvalues: u1145 (ref), u1135 (copy), descendant (copy), WeaponName (copy), play (copy), u1139 (copy), u1144 (copy)
                                    if u1145 or (not p1146 or p1146:IsDescendantOf(u1135)) then
                                        return;
                                    end;

                                    if p1146.Parent and p1146.Parent:FindFirstChildOfClass("Humanoid") then
                                        return;
                                    end;

                                    if descendant.AssemblyLinearVelocity.Magnitude < 0.05 then
                                        return;
                                    end;

                                    u1145 = true;

                                    if WeaponName ~= "Axe" or descendant.Name ~= "metallicdetection" then
                                        play(WeaponName == "Axe" and u1139.default or u1139, descendant);
                                        u1145 = true;

                                        for _, v in pairs(u1144) do
                                            v:Disconnect();
                                        end;

                                        return;
                                    end;

                                    play(u1139.metal, descendant);
                                    u1145 = true;

                                    for _, v in pairs(u1144) do
                                        v:Disconnect();
                                    end;

                                    local u1147 = {};
                                    local u1148 = false;

                                    local function mKill() -- Line: 6666
                                        -- upvalues: u1148 (ref), u1147 (copy)
                                        u1148 = true;

                                        for _, v in pairs(u1147) do
                                            v:Disconnect();
                                        end;
                                    end;

                                    for _, descendant2 in pairs(u1135:GetDescendants()) do
                                        if descendant2:IsA("BasePart") and descendant2.Name ~= "metallicdetection" then
                                            local v1150 = descendant2.Touched:Connect(function(p1149) -- Line: 6675
                                                -- upvalues: descendant2 (copy), u1148 (ref), u1135 (ref), play (ref), u1139 (ref), u1147 (copy)
                                                if descendant2.AssemblyLinearVelocity.Magnitude < 5 or (u1148 or (not p1149 or (p1149:IsDescendantOf(u1135) or p1149.Parent and p1149.Parent:FindFirstChildOfClass("Humanoid")))) then
                                                    return;
                                                end;

                                                play(u1139.default, descendant2);
                                                u1148 = true;

                                                for _, v in pairs(u1147) do
                                                    v:Disconnect();
                                                end;
                                            end);
                                            table.insert(u1147, v1150);
                                        end;
                                    end;

                                    task.delay(0.65, mKill);
                                end);
                                table.insert(u1144, v1151);
                            end;
                        end;

                        task.delay(5.5, function() -- Line: 6697
                            -- upvalues: u1145 (ref), u1144 (copy)
                            if not u1145 then
                                u1145 = true;
                                u1145 = true;

                                for _, v in pairs(u1144) do
                                    v:Disconnect();
                                end;
                            end;
                        end);
                    end;

                    debris:AddItem(u1135, 5.6);

                    return CONTINUE;
                end;
            end,

            MechMoveConquest = function(p1152, p1153, p1154, p1155) -- Line: 6706, Name: MechMoveConquest
                -- upvalues: Shared (copy), TS (copy), CONTINUE (copy)
                local char = p1152.char;
                local hit = p1152.hit;
                local Character = game.Players.LocalPlayer.Character;

                if Character == char and true or Character == hit then
                    local Mech = char.Mech;
                    local v1156 = {
                        Anim = 85186887257470,
                        ActualPart = "camera",
                        NoLerp = true,
                        Subject = true,
                        smooth = true,
                        StopOthers = true,
                        customstop = "yaboiiiiii",
                        synchronise = true,
                        Char = char,
                        Offset = CFrame.new(0.00400000066, -10.8669586, -0.117156982, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                        SpecificRig = game.ReplicatedStorage.Emotes.VFX.Assets.CamRigWithLetterBoxMech,
                        From = Mech.PrimaryPart
                    };
                    local v1157 = tick();
                    local u1158;

                    while true do
                        u1158 = nil;

                        for _, child in pairs(workspace.Thrown:GetChildren()) do
                            if child:GetAttribute("seed") == p1152.seed and child.Name == "ClonedMap" then
                                u1158 = child;
                                break;
                            end;
                        end;

                        if u1158 and not u1158:GetAttribute("PrepareMapBatching") or tick() - v1157 >= 2 then
                            break;
                        end;

                        task.wait();

                        if u1158 or tick() - v1157 >= 3 then
                            break;
                        end;
                    end;

                    if u1158 and u1158:GetAttribute("PrepareMapBatching") then
                        return warn("PrepareMap batch still loading " .. tostring(p1152.seed));
                    end;

                    if not u1158 then
                        return warn("PrepareMap missing map " .. tostring(p1152.seed));
                    end;

                    local _, v1159, v1160, v1161 = shared.CutsceneEvent(v1156);
                    Shared.g__ = v1160;
                    local u1162 = v1159;
                    v1161:Play();
                    u1158:PivotTo(Mech.PrimaryPart.CFrame * CFrame.new(-329.01297, 209.578278, 173.17514, -1, 0, 0, 0, 1, 0, 0, 0, -1));
                    local cframe = p1152.cframe;
                    char:PivotTo(cframe);
                    p1152.hit:PivotTo(cframe * CFrame.new(0, -8.93164062, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
                    tick();
                    local v1163 = {
                        sky = function() -- Line: 6777
                            -- upvalues: char (copy), u1162 (ref), hit (copy)
                            shared.repfire({
                                Effect = "JustMod",
                                Mod = "ConquestClient",
                                Event = "FallEvent",
                                Char = char.Mech,
                                Camera = u1162,
                                Victim = hit
                            });
                        end,

                        land = function() -- Line: 6790
                            -- upvalues: char (copy), u1162 (ref), hit (copy)
                            shared.repfire({
                                Effect = "JustMod",
                                Mod = "ConquestClient",
                                Event = "LandEvent",
                                Char = char.Mech,
                                Camera = u1162,
                                Victim = hit
                            });
                        end,

                        topple = function() -- Line: 6804
                            -- upvalues: char (copy), u1162 (ref), hit (copy)
                            shared.repfire({
                                Effect = "JustMod",
                                Mod = "ConquestClient",
                                Event = "ToppleEvent",
                                Char = char.Mech,
                                Camera = u1162,
                                Victim = hit
                            });
                        end,

                        zoom = function() -- Line: 6818
                            -- upvalues: char (copy), u1162 (ref), hit (copy)
                            shared.repfire({
                                Effect = "JustMod",
                                Mod = "ConquestClient",
                                Event = "ZoomEvent",
                                Char = char.Mech,
                                Camera = u1162,
                                Victim = hit
                            });
                        end
                    };
                    local u1164 = tick();

                    for i, v in pairs(v1163) do
                        local u1165 = nil;
                        u1165 = v1161:GetMarkerReachedSignal(i):Connect(function() -- Line: 6835
                            -- upvalues: u1165 (ref), u1164 (copy), v (copy)
                            u1165:Disconnect();

                            if tick() - u1164 < 25 then
                                v();
                            end;
                        end);
                    end;

                    task.spawn(function() -- Line: 6843
                        -- upvalues: char (copy), u1162 (ref), hit (copy)
                        shared.repfire({
                            Effect = "JustMod",
                            Mod = "ConquestClient",
                            Event = "FirstEvent",
                            Char = char.Mech,
                            Camera = u1162,
                            Victim = hit
                        });
                    end);
                    task.delay(20, function() -- Line: 6857
                        -- upvalues: TS (ref), char (copy)
                        local u1166 = game.ReplicatedStorage.Resources.sunrisefinisher.ScreenCover:Clone();
                        u1166.Frame.BackgroundColor3 = Color3.new(1, 1, 1);
                        u1166.Parent = game.Players.LocalPlayer.PlayerGui.MobileJunk;
                        TS:Create(u1166.Frame, TweenInfo.new(0.35, Enum.EasingStyle.Sine), {
                            BackgroundTransparency = 0
                        }):Play();
                        task.wait(0.2);
                        TS:Create(u1166.Frame, TweenInfo.new(0.65, Enum.EasingStyle.Sine), {
                            BackgroundColor3 = Color3.new(1, 1, 1, 1)
                        }):Play();
                        task.delay(0.001, function() -- Line: 6865
                            -- upvalues: char (ref)
                            local Accessory = Instance.new("Accessory");
                            Accessory.Name = "StopCutsceneFire";
                            Accessory:SetAttribute("CoreDelay", 0.85);
                            Accessory.Parent = char;
                            game.Debris:AddItem(Accessory, 1);
                        end);
                        task.spawn(function() -- Line: 6873
                            game.Workspace.Gravity = 196.2;
                        end);
                        task.delay(0.7, function() -- Line: 6878
                            -- upvalues: TS (ref), u1166 (copy)
                            TS:Create(u1166.Frame, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                BackgroundTransparency = 1
                            }):Play();
                        end);
                        game.Debris:AddItem(u1166, 2);
                    end);
                    task.delay(55, function() -- Line: 6885
                        -- upvalues: u1158 (copy)
                        if u1158 then
                            u1158:Destroy("");
                        end;
                    end);
                    task.delay(5, function() -- Line: 6886
                        -- upvalues: u1158 (copy)
                        local Animation = Instance.new("Animation");
                        Animation.AnimationId = "rbxassetid://120208880991077";
                        local u1167 = u1158.Buildings.AnimationController:LoadAnimation(Animation);
                        task.wait(5);
                        u1167:Play(0);
                        task.delay(5, function() -- Line: 6892
                            -- upvalues: u1167 (copy)
                            u1167.TimePosition = 5;
                        end);
                    end);
                    local v1168 = {
                        ["building 1"] = 81099719881008,
                        ["building 2"] = 129721106978447,
                        ["building 3"] = 129340729923510,
                        ["building 4"] = 125129020356429
                    };

                    for _, child in pairs(u1158.RealBuildings:GetChildren()) do
                        local v1169 = child:FindFirstChildOfClass("AnimationController");
                        local Animation = Instance.new("Animation");
                        Animation.AnimationId = "rbxassetid://" .. v1168[tostring(child)];
                        local u1170 = v1169:LoadAnimation(Animation);
                        local v1171 = tostring(child) == "building 1" and 10 or 0;
                        task.delay(v1171, function() -- Line: 6914
                            -- upvalues: u1170 (copy)
                            u1170:Play(0);
                            wait(1);
                            u1170:Stop(0);
                            task.wait(1);
                            u1170:Play(0);
                            u1170.TimePosition = 2;
                        end);
                    end;
                end;

                return CONTINUE;
            end,

            Portalmove = function(p1172, p1173, p1174, p1175) -- Line: 6930, Name: Portalmove
                -- upvalues: CONTINUE (copy)
                local char = p1172.char;
                local hit = p1172.hit;
                local _ = p1172.bind;
                local guide = p1172.guide;
                local secbind = p1172.secbind;
                local Character = game.Players.LocalPlayer.Character;

                if Character == char and true or Character == hit then
                    local v1176 = {
                        Force = true,
                        Anim = 105047512234395,
                        portal = true,
                        ActualPart = "CamPart",
                        NoLerp = true,
                        Subject = true,
                        nocframeloop = true,
                        smooth = true,
                        TimePosition = 6.933333333333334,
                        customdata = "portal",
                        preload = true,
                        Char = char,
                        Offset = CFrame.new(0, -3, 0),
                        SpecificRig = game.ReplicatedStorage.Resources.CamCos,
                        guide = p1172.guide,
                        From = char.PrimaryPart
                    };

                    if char ~= game.Players.LocalPlayer.Character then
                        v1176.From = char.PrimaryPart;
                        v1176.SpoofedCFrame = nil;
                    end;

                    local _, v1177 = shared.CutsceneEvent(v1176);
                    local u1178 = v1177;
                    local ObjectValue = Instance.new("ObjectValue");
                    ObjectValue.Name = "CamVal";
                    ObjectValue.Value = u1178;
                    ObjectValue.Parent = char;
                    u1178:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 6976
                        -- upvalues: ObjectValue (copy)
                        ObjectValue:Destroy();
                    end);
                    local u1179 = nil;
                    task.spawn(function() -- Line: 6981
                        -- upvalues: u1178 (ref), hit (copy), u1179 (ref)
                        local v1180 = tick();
                        local v1181 = nil;

                        local function findTrack(p1182, p1183) -- Line: 6991
                            if not p1182 then
                                return;
                            end;

                            for _, v in ipairs(p1182:GetPlayingAnimationTracks()) do
                                if v.Animation and v.Animation.AnimationId == p1183 then
                                    return v;
                                end;
                            end;
                        end;

                        repeat
                            if u1178 and u1178.Parent then
                                v1181 = u1178:FindFirstChildOfClass("AnimationController") or u1178:FindFirstChildOfClass("Humanoid");
                            end;

                            if not v1181 then
                                task.wait();
                            end;
                        until v1181 or tick() - v1180 > 2;

                        if not v1181 then
                            return;
                        end;

                        local v1184 = tick();
                        local u1185 = nil;
                        local u1186 = nil;

                        while true do
                            u1185 = u1185 or findTrack(v1181, "rbxassetid://105047512234395");

                            if hit and hit.Parent then
                                u1186 = u1186 or findTrack(hit:FindFirstChildOfClass("Humanoid"), "rbxassetid://85477175411484");
                            end;

                            if not (u1185 and u1186) then
                                task.wait();
                            end;

                            if u1185 and u1186 or tick() - v1184 > 2 then
                                if not (u1185 and u1186) then
                                    return;
                                end;

                                wait(0.1);
                                local u1187 = 1;
                                local u1188 = 0;
                                local u1189 = 0;
                                u1179 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 7026
                                    -- upvalues: u1185 (ref), u1186 (ref), u1187 (ref), u1179 (ref), u1178 (ref), u1188 (ref), u1189 (ref)
                                    if not (u1185.IsPlaying and u1186.IsPlaying) then
                                        if u1185 and u1187 ~= 1 then
                                            u1185:AdjustSpeed(1);
                                        end;

                                        u1179:Disconnect();
                                        u1179 = nil;

                                        return;
                                    end;

                                    if not (u1178 and u1178.Parent) then
                                        if u1185 and u1187 ~= 1 then
                                            u1185:AdjustSpeed(1);
                                        end;

                                        u1179:Disconnect();
                                        u1179 = nil;

                                        return;
                                    end;

                                    if u1188 > 30 then
                                        u1189 = u1189 + 1;

                                        if u1189 < 12 then
                                            return;
                                        end;

                                        u1189 = 0;
                                    end;

                                    local v1190 = u1186.TimePosition + 0.7471333333333338;
                                    local v1191 = u1185.TimePosition - v1190;
                                    local math_abs_ret = math.abs(v1191);

                                    if math_abs_ret > 0.25 then
                                        u1185.TimePosition = v1190;

                                        if u1187 ~= 1 then
                                            u1185:AdjustSpeed(1);
                                            u1187 = 1;
                                        end;

                                        u1188 = 0;

                                        return;
                                    end;

                                    if math_abs_ret <= 0.005 then
                                        if u1187 ~= 1 then
                                            u1185:AdjustSpeed(1);
                                            u1187 = 1;
                                        end;

                                        u1188 = u1188 + 1;

                                        return;
                                    end;

                                    local math_clamp_ret = math.clamp(1 - v1191 * 6, 0.6, 1.4);

                                    if math.abs(math_clamp_ret - u1187) > 0.01 then
                                        u1185:AdjustSpeed(math_clamp_ret);
                                        u1187 = math_clamp_ret;
                                    end;

                                    u1188 = 0;
                                end);

                                return;
                            end;
                        end;
                    end);

                    local function clean() -- Line: 7074
                        -- upvalues: u1179 (ref)
                        if u1179 then
                            u1179:Disconnect();
                            u1179 = nil;
                        end;

                        task.delay(4, function() -- Line: 7076
                            shared.originallighting();
                        end);
                        local ObjectValue2 = Instance.new("ObjectValue");
                        ObjectValue2.Name = "StopOthers";
                        ObjectValue2.Parent = game.Players.LocalPlayer.Character;
                        game.Debris:AddItem(ObjectValue2, 3);

                        for _, v in pairs(game.Players.LocalPlayer.Character.Humanoid:GetPlayingAnimationTracks()) do
                            if v.Animation.AnimationId == "rbxassetid://85477175411484" then
                                v:Stop();
                            end;
                        end;
                    end;

                    local u1192 = nil;
                    local u1193 = nil;
                    u1192 = guide.Destroying:Once(function() -- Line: 7089
                        -- upvalues: clean (copy), u1192 (ref), u1193 (ref)
                        clean();
                        u1192:Disconnect();
                        u1193:Disconnect();
                    end);
                    u1193 = secbind.Destroying:Once(function() -- Line: 7095
                        -- upvalues: clean (copy), u1192 (ref), u1193 (ref)
                        clean();
                        u1192:Disconnect();
                        u1193:Disconnect();
                    end);
                end;

                return CONTINUE;
            end,

            Splitcan = function(p1194, p1195, p1196, p1197) -- Line: 7114, Name: Splitcan
                -- upvalues: TS (copy), CONTINUE (copy)
                local cframe = p1194.cframe;
                local v1198 = game.ReplicatedStorage.Resources.sliced:Clone();
                v1198.Parent = workspace.Thrown;
                v1198:PivotTo(cframe);
                game.Debris:AddItem(v1198, 11);

                for _, child in pairs(v1198:GetChildren()) do
                    if child:IsA("BasePart") then
                        child.Anchored = false;
                        child.CanCollide = true;
                        local v1199 = child.Name == "1" and 1 or -1;
                        local BodyVelocity = Instance.new("BodyVelocity");
                        BodyVelocity.MaxForce = Vector3.new(50000, 50000, 50000);
                        BodyVelocity.Velocity = child.CFrame.rightVector * 20 * v1199 + Vector3.new(0, 25 + 13 * v1199, 0);
                        BodyVelocity.Parent = child;
                        game.Debris:AddItem(BodyVelocity, 0.1);
                        local BodyAngularVelocity = Instance.new("BodyAngularVelocity");
                        BodyAngularVelocity.MaxTorque = Vector3.new(50000, 50000, 50000);
                        local math_random_ret = math.random(-5, 5);
                        local math_random_ret2 = math.random(-5, 5);
                        BodyAngularVelocity.AngularVelocity = Vector3.new(math_random_ret, math_random_ret2, -10 * v1199);
                        BodyAngularVelocity.Parent = child;
                        game.Debris:AddItem(BodyAngularVelocity, 0.1);
                        task.delay(10, function() -- Line: 7141
                            -- upvalues: TS (ref), child (copy)
                            TS:Create(child, TweenInfo.new(0.75, Enum.EasingStyle.Quad), {
                                Transparency = 1
                            }):Play();
                        end);
                    end;
                end;

                return CONTINUE;
            end,

            TableMovement = function(p1200, p1201, p1202, p1203) -- Line: 7151, Name: TableMovement
                -- upvalues: ts (copy), CONTINUE (copy)
                local table2 = p1200.table;
                (function(p1204) -- Line: 7155, Name: domovement
                    -- upvalues: table2 (copy), ts (ref)
                    local v1205 = {};

                    for i in pairs(table2) do
                        table.insert(v1205, i);
                    end;

                    table.sort(v1205);
                    local v1206 = 0;

                    for _, v in ipairs(v1205) do
                        local v1207 = table2[v];
                        local v1208 = v - v1206;
                        local CFrame2 = p1204.CFrame;
                        local v1209 = {
                            CFrame = CFrame.new(CFrame2.X + (v1207.X or 0), CFrame2.Y + (v1207.Y or 0), CFrame2.Z + (v1207.Z or 0))
                        };
                        ts:Create(p1204, TweenInfo.new(v1208, Enum.EasingStyle.Linear), v1209):Play();
                        task.wait(v1208);
                        v1206 = v;
                    end;
                end)(p1200.Part);

                return CONTINUE;
            end,

            AxeReplication = function(p1210, p1211, p1212, p1213) -- Line: 7190, Name: AxeReplication
                -- upvalues: CONTINUE (copy)
                local _ = p1210.Start;
                local Root = p1210.Root;
                local _ = p1210.Ground;
                local Bind = p1210.Bind;
                local origin = p1210.origin;
                local u1214 = 0;
                local u1215 = game.ReplicatedStorage.Resources.Axe:Clone();
                u1215.Parent = workspace.Thrown;
                u1215.CFrame = Root.Parent.Axe:FindFirstChildOfClass("MeshPart").CFrame;
                local Highlight = Instance.new("Highlight");
                Highlight.FillTransparency = 1;
                Highlight.OutlineColor = Color3.fromRGB();
                Highlight.OutlineTransparency = 0.6;
                Highlight.Parent = u1215;
                local TweenService = game:GetService("TweenService");
                local u1216 = nil;
                u1216 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 7230
                    -- upvalues: Bind (copy), u1215 (copy), u1216 (ref), origin (copy), TweenService (copy), u1214 (ref)
                    if not (Bind.Parent and u1215.Parent) then
                        return u1216:Disconnect();
                    end;

                    if not Bind:GetAttribute("FoundHit") then
                        local Attribute = Bind:GetAttribute("CFrame");

                        if Attribute then
                            u1215.CFrame = Attribute * CFrame.Angles(0, 1.5707963267948966, (math.rad(u1214)));
                            u1214 = u1214 - math.random(3, 7);
                        end;

                        return;
                    end;

                    u1216:Disconnect();
                    local v1217 = Bind:GetAttribute("HitPos") or u1215.Position;
                    local v1218 = Bind:GetAttribute("HitNormal") or Vector3.new(0, 1, 0);
                    local v1219 = math.abs(v1218.Y) >= 0.5 and Vector3.new(0, 1, 0) or Vector3.new(v1218.X, 0, v1218.Z).Unit;
                    u1215.Anchored = true;
                    u1215.CanCollide = false;
                    local v1220;

                    if v1219.Y > 0.9 then
                        local v1221 = origin * Vector3.new(1, 0, 1);
                        local CFrame_lookAt_ret = CFrame.lookAt(v1217, v1217 + v1219, v1221.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v1221);
                        local math_random_ret = math.random(-20, 10);
                        local math_rad_ret = math.rad(math_random_ret);
                        v1220 = CFrame_lookAt_ret * CFrame.Angles(math_rad_ret, -1.5707963267948966, 0) * CFrame.new(0, 0, 0.5);
                    else
                        local CFrame_lookAt_ret = CFrame.lookAt(v1217, v1217 + v1219, Vector3.new(0, 1, 0));
                        local math_random_ret = math.random(-40, 40);
                        local math_rad_ret = math.rad(math_random_ret);
                        local math_random_ret2 = math.random(-5, 5);
                        local math_rad_ret2 = math.rad(math_random_ret2);
                        v1220 = CFrame_lookAt_ret * CFrame.Angles(math_rad_ret2, -1.5707963267948966, math_rad_ret) * CFrame.new(0, 0, -0.6);
                    end;

                    TweenService:Create(u1215, TweenInfo.new(0.08, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                        CFrame = v1220
                    }):Play();
                end);
                task.delay(3, function() -- Line: 7294
                    -- upvalues: u1215 (copy)
                    u1215:Destroy();
                end);

                return CONTINUE;
            end
        };
        local u1223 = nil;
        local u1224 = nil;
        local u1225 = nil;

        local function vfxapplying() -- Line: 7305
            local v1226;

            if shared.isVfxApplying == nil then
                v1226 = false;
            else
                v1226 = shared.isVfxApplying();
            end;

            return v1226;
        end;

        local function takeawaken(p1227) -- Line: 7308
            -- upvalues: u1223 (ref), u1224 (ref), u1225 (ref), Shared (copy)
            local v1228 = u1223;
            u1223 = nil;

            if v1228 then
                if u1224 == p1227 and u1225 == Shared.vfxscale then
                    local v1229;

                    if shared.isVfxApplying == nil then
                        v1229 = false;
                    else
                        v1229 = shared.isVfxApplying();
                    end;

                    if v1229 then
                        v1228:Destroy();
                        v1228 = nil;
                    end;
                else
                    v1228:Destroy();
                    v1228 = nil;
                end;
            end;

            return v1228 or p1227:Clone();
        end;

        local function refillawaken(p1230) -- Line: 7317
            -- upvalues: u1223 (ref), u1224 (ref), u1225 (ref), Shared (copy)
            if not u1223 and p1230.Parent then
                local v1231;

                if shared.isVfxApplying == nil then
                    v1231 = false;
                else
                    v1231 = shared.isVfxApplying();
                end;

                if not v1231 then
                    u1224 = p1230;
                    u1225 = Shared.vfxscale;
                    u1223 = p1230:Clone();
                end;
            end;
        end;

        function v1222.Monsterawaken(p1232, p1233, p1234, p1235) -- Line: 7327
            -- upvalues: smartEmit (copy), u1223 (ref), u1224 (ref), u1225 (ref), Shared (copy), refillawaken (copy), ray (copy), incam (copy), LifeScale (copy)
            local char = p1232.char;
            local anim = p1232.anim;
            local LocalPlayer = game.Players.LocalPlayer;
            local u1236 = LocalPlayer.Character == char;

            for _, v in ipairs(char.Humanoid:GetPlayingAnimationTracks()) do
                if v.Animation.AnimationId == anim then
                    break;
                end;
            end;

            local ReplicatedStorage = game:GetService("ReplicatedStorage");
            local TweenService = game:GetService("TweenService");
            local Debris = game:GetService("Debris");
            local RunService = game:GetService("RunService");
            local FrameMarker = require(ReplicatedStorage.Resources.FrameMarker);
            local AwakenRedo = require(ReplicatedStorage.Emotes.VFX.VfxMods.AwakenRedo);

            local function emit_util(p1237) -- Line: 7350
                -- upvalues: smartEmit (ref)
                local Descendants = p1237:GetDescendants();

                for i = 1, #Descendants do
                    local u1238 = Descendants[i];
                    local v1239;

                    if u1238:IsA("ParticleEmitter") then
                        local Attribute = u1238:GetAttribute("EmitDelay");
                        local Attribute2 = u1238:GetAttribute("EmitCount");

                        if Attribute then
                            task.delay(Attribute, function() -- Line: 7358
                                -- upvalues: smartEmit (ref), u1238 (copy), Attribute2 (copy)
                                smartEmit(u1238, Attribute2);
                            end);
                            v1239 = i;
                        else
                            smartEmit(u1238, Attribute2);
                            v1239 = i;
                        end;
                    else
                        v1239 = i;
                    end;
                end;
            end;

            local function setEnabledOnFXClasses(p1240, p1241) -- Line: 7368
                if p1240:IsA("ParticleEmitter") or (p1240:IsA("Trail") or p1240:IsA("Beam")) then
                    p1240.Enabled = p1241;
                end;

                local Descendants = p1240:GetDescendants();

                for i = 1, #Descendants do
                    local v1242 = Descendants[i];
                    local v1243;

                    if v1242:IsA("ParticleEmitter") or (v1242:IsA("Trail") or v1242:IsA("Beam")) then
                        v1242.Enabled = p1241;
                        v1243 = i;
                    else
                        v1243 = i;
                    end;
                end;
            end;

            local function enable_util(p1244) -- Line: 7381
                -- upvalues: setEnabledOnFXClasses (copy)
                setEnabledOnFXClasses(p1244, true);
            end;

            local function disable_util(p1245) -- Line: 7382
                -- upvalues: setEnabledOnFXClasses (copy)
                setEnabledOnFXClasses(p1245, false);
            end;

            local function pointlight_emit_util(p1246: userdata, p1247, p1248: number?, p1249: number?, p1250: number?, p1251: number?) -- Line: 7384
                -- upvalues: TweenService (copy), Debris (copy)
                local v1252 = p1248 or 1;
                local PointLight = Instance.new("PointLight");
                PointLight.Enabled = true;
                PointLight.Color = p1247 or Color3.fromRGB(105, 195, 255);
                PointLight.Range = p1249 or 10;
                PointLight.Brightness = p1251 or 2;
                PointLight.Parent = p1246;
                TweenService:Create(PointLight, TweenInfo.new(v1252, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Brightness = 0,
                    Range = p1250 or (p1249 or 10) * 1.5
                }):Play();
                Debris:AddItem(PointLight, v1252);

                return PointLight;
            end;

            local highlight_emit = require(ReplicatedStorage.Utility.highlight_emit);

            local function beam_emit_util(p1253: userdata, p1254: any, p1255: any) -- Line: 7412
                -- upvalues: TweenService (copy), RunService (copy), Debris (copy)
                local u1256 = p1253:Clone();
                u1256.Parent = workspace.Thrown;
                local v1257 = p1255 or u1256.CFrame;
                local TweenInfo_new_ret = TweenInfo.new(p1254.Duration, Enum.EasingStyle[p1254.Easing], Enum.EasingDirection[p1254.EasingDirection]);
                local CFrame_Angles_ret = CFrame.Angles(0, 0, (math.rad(p1254.RotationSpeed)));
                local Descendants = u1256:GetDescendants();

                for i = 1, #Descendants do
                    local u1258 = Descendants[i];
                    local v1259;

                    if u1258:IsA("Beam") then
                        u1258.Enabled = true;
                        local u1260 = {
                            Width0 = u1258.Width0,
                            Width1 = u1258.Width1,
                            TextureSpeed = u1258.TextureSpeed,
                            Brightness = u1258.Brightness,
                            LightEmission = u1258.LightEmission
                        };
                        local v1261 = TweenService:Create(u1258, TweenInfo_new_ret, p1254.Properties);
                        v1261:Play();
                        v1261.Completed:Once(function() -- Line: 7440
                            -- upvalues: u1258 (copy), u1260 (copy)
                            u1258.Enabled = false;

                            for i2, v in pairs(u1260) do
                                u1258[i2] = v;
                            end;
                        end);
                        v1259 = i;
                    else
                        v1259 = i;
                    end;
                end;

                TweenService:Create(u1256, TweenInfo_new_ret, {
                    Position = (v1257 * p1254.Offset).Position
                }):Play();
                local u1262 = 0;
                local u1263 = nil;
                u1263 = RunService.Heartbeat:Connect(function(p1264) -- Line: 7455
                    -- upvalues: u1256 (copy), CFrame_Angles_ret (copy), u1262 (ref), u1263 (ref)
                    local v1265 = u1256;
                    v1265.CFrame = v1265.CFrame * CFrame_Angles_ret;
                    u1262 = u1262 + p1264;

                    if u1262 > 5 and u1263 then
                        u1263:Disconnect();
                    end;
                end);
                Debris:AddItem(u1256, 5);

                return u1256;
            end;

            local mesh_emit = require(ReplicatedStorage.Resources.mesh_emit);

            local function freeze_util(p1266, p1267, p1268) -- Line: 7469
                -- upvalues: TweenService (copy)
                local Descendants = p1266:GetDescendants();

                for i = 1, #Descendants do
                    local v1269 = Descendants[i];
                    local v1270;

                    if v1269:IsA("ParticleEmitter") then
                        v1269:SetAttribute("TimeScale", v1269.TimeScale);
                        TweenService:Create(v1269, p1267, {
                            TimeScale = p1268
                        }):Play();
                        v1270 = i;
                    else
                        v1270 = i;
                    end;
                end;
            end;

            local function unfreeze_util(p1271) -- Line: 7480
                local Descendants = p1271:GetDescendants();

                for i = 1, #Descendants do
                    local v1272 = Descendants[i];
                    local v1273;

                    if v1272:IsA("ParticleEmitter") then
                        v1272.TimeScale = v1272:GetAttribute("TimeScale") or 1;
                        v1273 = i;
                    else
                        v1273 = i;
                    end;
                end;
            end;

            local function tweenscaler_util(p1274: userdata, p1275: userdata, p1276: number) -- Line: 7491
                -- upvalues: Debris (copy), TweenService (copy)
                local Model = Instance.new("Model");
                Model.Parent = workspace.Thrown;
                p1274.Parent = Model;
                Debris:AddItem(Model, 5);
                local NumberValue = Instance.new("NumberValue");
                NumberValue.Parent = Model;
                NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 7499
                    -- upvalues: Model (copy), NumberValue (copy)
                    Model:ScaleTo(NumberValue.Value);
                end);
                TweenService:Create(NumberValue, p1275, {
                    Value = p1276
                }):Play();
            end;

            local bezier_trails = require(ReplicatedStorage.Utility.bezier_trails);
            local bezier_projectile = require(ReplicatedStorage.Utility.bezier_projectile);

            local function EmitAtWithFlipbook(p1277, p1278, p1279) -- Line: 7508
                -- upvalues: mesh_emit (copy), smartEmit (ref)
                local v1280 = mesh_emit.new(p1278);
                v1280:SetFlipbook(p1279);
                smartEmit(v1280, p1277);
            end;

            local function EnableAtWithFlipbook(p1281: any, p1282: userdata, p1283: userdata, p1284: number, p1285: number) -- Line: 7514
                -- upvalues: mesh_emit (copy)
                local v1286 = mesh_emit.new(p1282);
                v1286:SetFlipbook(p1283);
                v1286:EmitRate(p1284, p1285, p1281);
            end;

            local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
            local u1287 = {
                Brightness = 0,
                Saturation = 0,
                Contrast = 0,
                TintColor = Color3_fromRGB_ret
            };

            local function colorcorrection_emit_util(p1288: number, p1289: number, p1290: number, p1291, p1292: number) -- Line: 7523
                -- upvalues: u1236 (copy), Color3_fromRGB_ret (copy), TweenService (copy), u1287 (copy), Debris (copy)
                if not u1236 then
                    return;
                end;

                local v1293 = p1292 or 0.2;
                local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
                ColorCorrectionEffect.Brightness = p1288;
                ColorCorrectionEffect.Saturation = p1289;
                ColorCorrectionEffect.Contrast = p1290;
                ColorCorrectionEffect.TintColor = p1291 or Color3_fromRGB_ret;
                ColorCorrectionEffect.Parent = game.Lighting;
                TweenService:Create(ColorCorrectionEffect, TweenInfo.new(v1293, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), u1287):Play();
                Debris:AddItem(ColorCorrectionEffect, v1293);
            end;

            local PrimaryPart = char.PrimaryPart;
            local mgawakeningvfx = ReplicatedStorage.Resources.mgawakeningvfx;
            local AwakeningFX = mgawakeningvfx.AwakeningFX;
            local v1294 = u1223;
            u1223 = nil;

            if v1294 then
                if u1224 == AwakeningFX and u1225 == Shared.vfxscale then
                    local v1295;

                    if shared.isVfxApplying == nil then
                        v1295 = false;
                    else
                        v1295 = shared.isVfxApplying();
                    end;

                    if v1295 then
                        v1294:Destroy();
                        v1294 = nil;
                    end;
                else
                    v1294:Destroy();
                    v1294 = nil;
                end;
            end;

            local u1296 = v1294 or AwakeningFX:Clone();
            task.delay(13, refillawaken, mgawakeningvfx.AwakeningFX);
            task.delay(13, function() -- Line: 7555
                -- upvalues: u1296 (ref)
                if u1296 and u1296.Parent then
                    u1296:Destroy();
                end;
            end);
            u1296.Parent = workspace.Thrown;
            u1296 = u1296.PrimaryPart;
            u1296.CFrame = PrimaryPart.CFrame;
            u1296.Anchored = false;
            local Weld = Instance.new("Weld");
            Weld.Part0 = PrimaryPart;
            Weld.Part1 = u1296;
            Weld.Parent = u1296;

            local function PlaceAttachment(p1297) -- Line: 7571
                -- upvalues: PrimaryPart (copy)
                local CFrame2 = PrimaryPart.CFrame;
                p1297.WorldCFrame = CFrame2 * p1297:GetAttribute("Offset"):Inverse();
                local Children = p1297:GetChildren();

                for i = 1, #Children do
                    local v1298 = Children[i];
                    local v1299;

                    if v1298:IsA("BasePart") then
                        v1298:PivotTo(CFrame2 * v1298:GetAttribute("Offset"):Inverse());
                        v1299 = i;
                    else
                        v1299 = i;
                    end;
                end;
            end;

            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };
            local bindd = p1232.bindd;
            local Color3_fromRGB_ret2 = Color3.fromRGB(0, 0, 0);
            local Color3_fromRGB_ret3 = Color3.fromRGB(255, 0, 0);
            task.delay(3.1, function() -- Line: 7593
                -- upvalues: bindd (copy), u1296 (ref), setEnabledOnFXClasses (copy), PrimaryPart (copy), mesh_emit (copy), mgawakeningvfx (copy), u1236 (copy), Debris (copy), RunService (copy), colorcorrection_emit_util (copy), bezier_trails (copy), pointlight_emit_util (copy)
                if not (bindd and bindd.Parent) then
                    return;
                end;

                setEnabledOnFXClasses(u1296.f260, false);
                setEnabledOnFXClasses(u1296.f310, true);
                local CFrame2 = PrimaryPart.CFrame;
                mesh_emit.EnableAt(3, 0.8, mgawakeningvfx.Roar.ImpactRed, CFrame2);
                mesh_emit.EnableAt(6, 0.8, mgawakeningvfx.Roar.PlayerWind, CFrame2);
                mesh_emit.EnableAt(3, 0.8, mgawakeningvfx.Roar.LingerMesh, CFrame2);

                if u1236 then
                    task.spawn(function() -- Line: 7613, Name: doCameraFX
                        -- upvalues: mgawakeningvfx (ref), Debris (ref), setEnabledOnFXClasses (ref), RunService (ref)
                        local u1300 = mgawakeningvfx.cameraFX:Clone();
                        u1300.Parent = workspace.Thrown;
                        Debris:AddItem(u1300, 1);
                        setEnabledOnFXClasses(u1300, true);
                        local u1301 = nil;
                        u1301 = RunService.Heartbeat:Connect(function() -- Line: 7620
                            -- upvalues: u1300 (copy), u1301 (ref)
                            if u1300 and u1300.Parent then
                                u1300:PivotTo(workspace.CurrentCamera.CFrame * CFrame.Angles(0, -1.5707963267948966, 0));

                                return;
                            end;

                            u1301:Disconnect();
                        end);
                        task.wait(0.8);
                        setEnabledOnFXClasses(u1300, false);
                    end);
                end;

                local Color3_fromRGB_ret4 = Color3.fromRGB(255, 226, 226);

                for i = 1, 7 do
                    if u1236 then
                        colorcorrection_emit_util(0, 0.5, 0.3, Color3_fromRGB_ret4, 0.1);
                    end;

                    task.spawn(function() -- Line: 7640
                        -- upvalues: bezier_trails (ref), PrimaryPart (ref), mgawakeningvfx (ref), pointlight_emit_util (ref), u1296 (ref)
                        bezier_trails.Spawn({
                            direction = "random",
                            spreadAngle = 60,
                            range = 25,
                            preset = "helix",
                            count = 3,
                            noiseType = "perlin",
                            noiseAmplitude = 15.5,
                            noiseFrequency = 6,
                            speed = 133,
                            lifetime = 0.6,
                            originCFrame = PrimaryPart.CFrame,
                            template = mgawakeningvfx.BezierTrail2,
                            parent = workspace.Thrown
                        });

                        if math.random(1, 2) == 2 then
                            pointlight_emit_util(u1296.f310.Burst.Light, Color3.fromRGB(255, 2, 2), 0.1, 25, 45, 1);
                        end;
                    end);
                    task.wait(0.05);
                    local _ = i;
                end;
            end);
            task.delay(4.4, function() -- Line: 7665
                -- upvalues: bindd (copy), PrimaryPart (copy), ray (ref), pointlight_emit_util (copy), u1296 (ref), colorcorrection_emit_util (copy), emit_util (copy), mgawakeningvfx (copy), highlight_emit (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), bezier_projectile (copy), mesh_emit (copy), Shared (ref), incam (ref), LocalPlayer (copy), char (copy)
                if not (bindd and bindd.Parent) then
                    return;
                end;

                local Position = PrimaryPart.Position;
                local CFrame2 = PrimaryPart.CFrame;
                local v1302, _ = ray({
                    dir = Vector3.new(0, -25, 0),
                    orig = Position
                });

                if v1302 then
                    shared.repfire({
                        Effect = "Ground Crater",
                        Seed = math.random(1, 2000000000),
                        start = Position,
                        ["end"] = Vector3.new(0, -14, 0),
                        amount = math.random(4, 5),
                        nosound = true,
                        sizemult = 2.5,
                        size = 5
                    });
                end;

                pointlight_emit_util(u1296.f390, Color3.fromRGB(255, 2, 2), 0.6, 35, 60, 5);
                colorcorrection_emit_util(0.11, 4, 6, Color3.fromRGB(255, 189, 189), 0.2);
                colorcorrection_emit_util(0.1, 1, 0.5, Color3.fromRGB(255, 216, 216), 0.8);
                emit_util(u1296.f390);
                local _ = mgawakeningvfx.Slam;
                highlight_emit.tweenHighlight(PrimaryPart.Parent, Color3_fromRGB_ret2, Color3_fromRGB_ret3, 1, Enum.HighlightDepthMode.Occluded, "In", 0);
                local u1303 = { "rbxassetid://72482887095657", "rbxassetid://109014520859150", "rbxassetid://117658116341223", "rbxassetid://82791594163715" };
                local RocksMesh = mgawakeningvfx.RocksMesh;
                bezier_projectile.SpawnProjectiles({
                    count = 3,
                    spreadRadius = 89,
                    startHeight = 6,
                    duration = 1.2,
                    arcHeight = 65,
                    evenlySpaced = false,
                    rotate = true,
                    spawnDelay = 0.4,
                    lifetime = 5,
                    root = CFrame2 * CFrame.new(0, -3, -4),
                    projectile = mgawakeningvfx.RockProj,

                    onHit = function(p1304, p1305) -- Line: 7727, Name: onHit
                        -- upvalues: emit_util (ref), mesh_emit (ref), RocksMesh (copy), Shared (ref), u1303 (copy), incam (ref), LocalPlayer (ref), char (ref)
                        if p1305 and p1305:FindFirstChild("Expl") then
                            p1305:PivotTo(CFrame.new(p1304));
                            emit_util(p1305.Expl);
                            local CFrame3 = p1305.CFrame;
                            mesh_emit.EmitAt(CFrame3, RocksMesh.LingerMesh);
                            mesh_emit.EmitAt(CFrame3, RocksMesh.WindDecal2);
                            p1305:WaitForChild("Cube"):Destroy();
                            Shared.repfire({
                                Effect = "Ground Crater",
                                Seed = math.random(1, 2000000000),
                                start = p1305.Position + Vector3.new(0, 0.5, 0),
                                ["end"] = Vector3.new(0, -9, 0),
                                nosmoke = true,
                                nosound = true,
                                size = Random.new():NextNumber(1, 1.5),
                                sizemult = Random.new():NextNumber(1, 1.65)
                            });
                            shared.sfx({
                                CFrame = CFrame.new(p1305.Position),
                                SoundId = u1303[math.random(1, #u1303)],
                                Volume = math.random(3.25, 6)
                            }):Play();

                            if incam(p1305.Position) and LocalPlayer.Character ~= char then
                                Shared.repfire({
                                    Effect = "Camerashake",
                                    Intensity = math.random(1, 2)
                                });
                            end;
                        end;
                    end
                });
            end);
            task.delay(5.2, function() -- Line: 7774
                -- upvalues: bindd (copy), AwakenRedo (copy), char (copy), PlaceAttachment (copy), u1296 (ref), emit_util (copy), highlight_emit (copy), PrimaryPart (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy)
                if not (bindd and bindd.Parent) then
                    return;
                end;

                task.spawn(function() -- Line: 7777
                    -- upvalues: AwakenRedo (ref), char (ref)
                    AwakenRedo.DashEvent({
                        Char = char
                    });
                end);
                PlaceAttachment(u1296.f439);
                emit_util(u1296.f439);
                highlight_emit.tweenHighlight(PrimaryPart.Parent, Color3_fromRGB_ret2, Color3_fromRGB_ret3, 0.5, Enum.HighlightDepthMode.Occluded, "In", 0);
            end);
            task.delay(5.9, function() -- Line: 7789
                -- upvalues: bindd (copy), PlaceAttachment (copy), u1296 (ref), emit_util (copy), highlight_emit (copy), PrimaryPart (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy)
                if not (bindd and bindd.Parent) then
                    return;
                end;

                PlaceAttachment(u1296.f480);
                emit_util(u1296.f480);
                highlight_emit.tweenHighlight(PrimaryPart.Parent, Color3_fromRGB_ret2, Color3_fromRGB_ret3, 0.5, Enum.HighlightDepthMode.Occluded, "In", 0);
            end);
            task.delay(6.32, function() -- Line: 7800
                -- upvalues: bindd (copy), PlaceAttachment (copy), u1296 (ref), emit_util (copy)
                if not (bindd and bindd.Parent) then
                    return;
                end;

                PlaceAttachment(u1296.f524);
                emit_util(u1296.f524);
            end);
            task.delay(7.6, function() -- Line: 7807
                -- upvalues: bindd (copy), char (copy), PrimaryPart (copy), RaycastParams_new_ret (copy), u1296 (ref), PlaceAttachment (copy), LifeScale (ref), pointlight_emit_util (copy), colorcorrection_emit_util (copy), emit_util (copy), mgawakeningvfx (copy), mesh_emit (copy), highlight_emit (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), ReplicatedStorage (copy), RunService (copy), beam_emit_util (copy), ray (ref)
                if not (bindd and bindd.Parent) then
                    return;
                end;

                task.spawn(function() -- Line: 7810
                    -- upvalues: char (ref), PrimaryPart (ref), RaycastParams_new_ret (ref), u1296 (ref), PlaceAttachment (ref), LifeScale (ref), pointlight_emit_util (ref), colorcorrection_emit_util (ref), emit_util (ref), mgawakeningvfx (ref), mesh_emit (ref), highlight_emit (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret3 (ref)
                    char:WaitForChild("didsmash", 3);
                    local CFrame2 = PrimaryPart.CFrame;
                    local v1306 = workspace:Raycast(PrimaryPart.Position, Vector3.new(0, -50, 0), RaycastParams_new_ret);

                    if v1306 then
                        local CFrame_new_ret = CFrame.new(v1306.Position);
                        u1296.f675.WorldCFrame = CFrame_new_ret;
                        u1296.f675.Impactpart.CFrame = CFrame_new_ret;
                    else
                        PlaceAttachment(u1296.f675);
                    end;

                    LifeScale({
                        Scale = 2,
                        FX = u1296.f675
                    });
                    pointlight_emit_util(PrimaryPart, Color3.fromRGB(255, 2, 2), 1.1, 35, 60, 5);
                    colorcorrection_emit_util(0.11, 4, 6, Color3.fromRGB(255, 189, 189), 0.25);
                    colorcorrection_emit_util(0.1, 1, 0.5, Color3.fromRGB(255, 216, 216), 1.2);
                    u1296:PivotTo(CFrame2 * CFrame.new(0, -1, 0));
                    emit_util(u1296.f675);
                    local EndSlam = mgawakeningvfx.EndSlam;
                    mesh_emit.EmitAt(CFrame2, EndSlam.ImpactRed);
                    mesh_emit.EmitAt(CFrame2, EndSlam.LingerMesh);
                    mesh_emit.EmitAt(CFrame2, EndSlam.Shockwave);
                    mesh_emit.EmitAt(CFrame2, EndSlam.WindDecal2);
                    mesh_emit.EmitAt(CFrame2, EndSlam.WindUpwards);
                    highlight_emit.tweenHighlight(PrimaryPart.Parent, Color3_fromRGB_ret2, Color3_fromRGB_ret3, 2, Enum.HighlightDepthMode.Occluded, "In", 0);
                end);
                task.delay(0.7, function() -- Line: 7844
                    -- upvalues: ReplicatedStorage (ref), PrimaryPart (ref), RunService (ref)
                    local u1307 = ReplicatedStorage.Resources.Traveling:Clone();
                    task.delay(10, function() -- Line: 7846
                        -- upvalues: u1307 (copy)
                        if not u1307.Parent then
                            return;
                        end;

                        u1307:Destroy();
                    end);
                    u1307.Parent = workspace.Thrown;
                    task.spawn(function() -- Line: 7851
                        -- upvalues: PrimaryPart (ref), RunService (ref), u1307 (copy)
                        local v1308 = tick();
                        local Position = PrimaryPart.Position;
                        local RenderStepped = RunService.RenderStepped;

                        while tick() - v1308 < 2.3 do
                            local Position2 = PrimaryPart.Position;
                            u1307:PivotTo(CFrame.new(Position2, Position) * CFrame.new(0, 0, 10));
                            RenderStepped:Wait();
                            Position = Position2;
                        end;

                        local Descendants = u1307:GetDescendants();

                        for i = 1, #Descendants do
                            local v1309 = Descendants[i];
                            local v1310;

                            if v1309:IsA("ParticleEmitter") then
                                v1309.Enabled = false;
                                v1310 = i;
                            else
                                v1310 = i;
                            end;
                        end;

                        task.delay(2, function() -- Line: 7869
                            -- upvalues: u1307 (ref)
                            if not u1307.Parent then
                                return;
                            end;

                            u1307:Destroy();
                        end);
                    end);
                end);
                local CFrame2 = PrimaryPart.CFrame;
                local Position = PrimaryPart.Position;
                local Jump = mgawakeningvfx.Jump;
                PlaceAttachment(u1296.f570);
                LifeScale({
                    Scale = 2,
                    FX = u1296.f570
                });
                emit_util(u1296.f570);
                mesh_emit.EmitAt(CFrame2, Jump.WindDecal2);
                mesh_emit.EmitAt(CFrame2, Jump.LingerMesh);
                mesh_emit.EmitAt(CFrame2, Jump.WindUpwards);
                mesh_emit.EnableAt(8, 0.3, Jump.PlayerWind, PrimaryPart);
                highlight_emit.tweenHighlight(PrimaryPart.Parent, Color3_fromRGB_ret2, Color3_fromRGB_ret3, 1, Enum.HighlightDepthMode.Occluded, "In", 0);
                local WindBeams = Jump.WindBeams;
                WindBeams.CFrame = CFrame2 * CFrame.new(0, 7, 0) * CFrame.Angles(1.0471975511965976, 0, 0);
                beam_emit_util(WindBeams, {
                    RotationSpeed = 0.5,
                    Rotation = true,
                    Duration = 0.7,
                    Easing = "Sine",
                    EasingDirection = "Out",
                    Properties = {
                        Brightness = 0,
                        LightEmission = 1,
                        TextureSpeed = 0.9,
                        Width0 = 1,
                        Width1 = 43
                    },
                    Offset = CFrame.new(0, 0, -25)
                });
                local v1311, v1312 = ray({
                    dir = Vector3.new(0, -25, 0),
                    orig = Position
                });

                if v1311 then
                    local v1313 = v1312 + Vector3.new(0, 0.3, 0);
                    local PlayerFromCharacter = game.Players:GetPlayerFromCharacter(char);
                    shared.repfire({
                        Effect = "Ground Crater",
                        Seed = math.random(1, 2000000000),
                        start = v1313,
                        ["end"] = Vector3.new(0, -14, 0),
                        amount = 7,
                        size = 1.5,
                        dontcollide = PlayerFromCharacter,
                        nosmoke = true,
                        sizemult = 1.45,
                        nosound = true
                    });
                    shared.repfire({
                        Effect = "Ground Crater",
                        Seed = math.random(1, 2000000000),
                        start = v1313,
                        ["end"] = Vector3.new(0, -14, 0),
                        amount = 5,
                        size = 9.5,
                        dontcollide = PlayerFromCharacter,
                        nosmoke = true,
                        sizemult = 2.45,
                        nosound = true
                    });
                end;
            end);

            return FrameMarker.new({
                Framerate = 60
            }):Chain({
                [0] = function() -- Line: 7944
                    -- upvalues: bindd (copy), AwakenRedo (copy), char (copy), emit_util (copy), u1296 (ref), PrimaryPart (copy), mgawakeningvfx (copy), mesh_emit (copy), beam_emit_util (copy), colorcorrection_emit_util (copy)
                    if not bindd.Parent then
                        return;
                    end;

                    AwakenRedo.FirstEvent({
                        Char = char
                    });
                    emit_util(u1296.f0);
                    local CFrame2 = PrimaryPart.CFrame;
                    local Shock = mgawakeningvfx.Shock;
                    mesh_emit.EmitAt(CFrame2, Shock.WindDecal2);
                    mesh_emit.EmitAt(CFrame2, Shock.WindSwirl);
                    mesh_emit.EmitAt(CFrame2, Shock.WindUpwards);
                    local WindBeams = Shock.WindBeams;
                    WindBeams.CFrame = CFrame2 * CFrame.new(0, 4, 0) * CFrame.Angles(-1.5707963267948966, 0, 0);
                    beam_emit_util(WindBeams, {
                        RotationSpeed = 0.5,
                        Rotation = true,
                        Duration = 0.6,
                        Easing = "Sine",
                        EasingDirection = "Out",
                        Properties = {
                            Brightness = 0,
                            LightEmission = 1,
                            TextureSpeed = 0.9,
                            Width0 = 1,
                            Width1 = 6
                        },
                        Offset = CFrame.new(0, 0, -8)
                    });
                    colorcorrection_emit_util(0.1, 0.6, 0.2, Color3.fromRGB(255, 255, 255), 0.4);
                end,

                [50] = function() -- Line: 7978
                    -- upvalues: bindd (copy), emit_util (copy), u1296 (ref), PrimaryPart (copy), mgawakeningvfx (copy), mesh_emit (copy), highlight_emit (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), bezier_trails (copy)
                    if not bindd.Parent then
                        return;
                    end;

                    emit_util(u1296.f150);
                    local CFrame2 = PrimaryPart.CFrame;
                    local AuraFlip = mgawakeningvfx.Flipbooks.AuraFlip;
                    local v1314 = mesh_emit.new(mgawakeningvfx.Aura.AuraFlip);
                    v1314:SetFlipbook(AuraFlip);
                    v1314:EmitRate(4, 1.2, CFrame2);
                    local SmokeFlip = mgawakeningvfx.Flipbooks.SmokeFlip;
                    local v1315 = mesh_emit.new(mgawakeningvfx.Aura.SmokeFlip);
                    v1315:SetFlipbook(SmokeFlip);
                    v1315:EmitRate(5, 1.2, CFrame2);
                    highlight_emit.tweenHighlight(PrimaryPart.Parent, Color3_fromRGB_ret2, Color3_fromRGB_ret3, 1.5, Enum.HighlightDepthMode.Occluded, "In", 0);

                    for i = 1, 9 do
                        task.spawn(function() -- Line: 7992
                            -- upvalues: bezier_trails (ref), PrimaryPart (ref), mgawakeningvfx (ref)
                            bezier_trails.Spawn({
                                direction = "random",
                                range = 13,
                                preset = "arc",
                                height = 5,
                                count = 1,
                                noiseAmplitude = 1,
                                noiseFrequency = 1,
                                speed = 75,
                                lifetime = 0.25,
                                originCFrame = PrimaryPart.CFrame,
                                template = mgawakeningvfx.BezierTrail,
                                parent = workspace.Thrown
                            });
                        end);
                        task.wait(0.067);
                        local _ = i;
                    end;
                end,

                [130] = function() -- Line: 8012
                    -- upvalues: bindd (copy), bezier_trails (copy), PrimaryPart (copy), mgawakeningvfx (copy)
                    if not bindd.Parent then
                        return;
                    end;

                    for i = 1, 8 do
                        task.spawn(function() -- Line: 8016
                            -- upvalues: bezier_trails (ref), PrimaryPart (ref), mgawakeningvfx (ref)
                            bezier_trails.Spawn({
                                direction = "random",
                                range = 11,
                                preset = "arc",
                                count = 1,
                                noiseAmplitude = 6,
                                noiseFrequency = 1,
                                speed = 155,
                                lifetime = 0.25,
                                originCFrame = PrimaryPart.CFrame,
                                template = mgawakeningvfx.BezierTrail,
                                parent = workspace.Thrown
                            });
                        end);
                        task.wait(0.067);
                        local _ = i;
                    end;
                end,

                [230] = function() -- Line: 8035
                    -- upvalues: bindd (copy), u1296 (ref), setEnabledOnFXClasses (copy), emit_util (copy), highlight_emit (copy), PrimaryPart (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy)
                    if not bindd.Parent then
                        return;
                    end;

                    setEnabledOnFXClasses(u1296.f310, false);
                    emit_util(u1296.f355);
                    highlight_emit.tweenHighlight(PrimaryPart.Parent, Color3_fromRGB_ret2, Color3_fromRGB_ret3, 1, Enum.HighlightDepthMode.Occluded, "In", 0);
                end,

                [310] = function() -- Line: 8044
                    -- upvalues: bindd (copy), PlaceAttachment (copy), u1296 (ref), emit_util (copy)
                    if not bindd.Parent then
                        return;
                    end;

                    PlaceAttachment(u1296.f530);
                    emit_util(u1296.f530);
                end,

                [360] = function() -- Line: 8050
                    -- upvalues: bindd (copy), PlaceAttachment (copy), u1296 (ref), emit_util (copy)
                    if not bindd.Parent then
                        return;
                    end;

                    PlaceAttachment(u1296.f538);
                    emit_util(u1296.f538);
                end,

                [380] = function() -- Line: 8056
                    -- upvalues: bindd (copy), PlaceAttachment (copy), u1296 (ref), emit_util (copy)
                    if not bindd.Parent then
                        return;
                    end;

                    PlaceAttachment(u1296.f542);
                    emit_util(u1296.f542);
                end,

                [399] = function() -- Line: 8062
                    -- upvalues: bindd (copy), PlaceAttachment (copy), u1296 (ref), emit_util (copy)
                    if not bindd.Parent then
                        return;
                    end;

                    PlaceAttachment(u1296.f538);
                    emit_util(u1296.f538);
                end,

                [406] = function() -- Line: 8068
                    -- upvalues: bindd (copy), emit_util (copy), u1296 (ref)
                    if not bindd.Parent then
                        return;
                    end;

                    emit_util(u1296.f664);
                end,

                [1100] = function(p1316) -- Line: 8073
                    -- upvalues: u1296 (ref)
                    u1296:Destroy();
                    p1316:Destroy();
                end
            });
        end;

        function v1222.GrabOffsetMove(p1317, p1318, p1319, p1320) -- Line: 8083
            -- upvalues: TS (copy)
            local Anchor = p1317.Anchor;
            local Table = p1317.Table;
            local u1328 = (function(p1321, p1322) -- Line: 8088, Name: calculateTimingInSeconds
                local v1323 = {};

                for i in pairs(p1321) do
                    local v1324 = tonumber(i);
                    table.insert(v1323, v1324);
                end;

                table.sort(v1323);
                local v1325 = {};

                for i = 1, #v1323 - 1 do
                    local v1326 = v1323[i];
                    local v1327 = (v1323[i + 1] - v1326) / p1322;
                    v1325[tonumber(v1326)] = v1327;
                    local _ = i;
                end;

                return v1325;
            end)(Table, p1317.fps);
            local FrameMarker = require(game.ReplicatedStorage.Resources.FrameMarker);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = p1317.original.Z;
            local u1329 = nil;
            u1329 = NumberValue.Changed:Connect(function() -- Line: 8114
                -- upvalues: Anchor (copy), NumberValue (copy), u1329 (ref)
                if not (Anchor and Anchor.Parent) then
                    return u1329:Disconnect();
                end;

                Anchor:SetAttribute("UltimateOffsetBypass", CFrame.new(0, 0, NumberValue.Value));
            end);
            Anchor.Destroying:Once(function() -- Line: 8122
                -- upvalues: NumberValue (copy), u1329 (ref)
                if NumberValue and NumberValue.Parent then
                    NumberValue:Destroy();
                end;

                if u1329 then
                    return u1329:Disconnect();
                end;
            end);

            local function move(p1330) -- Line: 8129
                -- upvalues: TS (ref), NumberValue (copy)
                if not p1330.time then
                    p1330.time = 0.1;
                end;

                TS:Create(NumberValue, TweenInfo.new(p1330.time, p1330.EasingStyle or Enum.EasingStyle.Linear), {
                    Value = tonumber(p1330.Value)
                }):Play();
            end;

            local v1331 = {};

            for i, _ in pairs(Table) do
                v1331[tonumber(i)] = function() -- Line: 8141
                    -- upvalues: u1328 (copy), i (copy), Table (copy), move (copy)
                    move({
                        time = u1328[tonumber(i)],
                        Value = Table[i]
                    });
                end;
            end;

            return FrameMarker.new({
                Framerate = p1317.fps
            }):Chain(v1331);
        end;

        function v1222.PauseAnim(u1332, p1333, p1334, p1335) -- Line: 8159
            -- upvalues: TS (copy), CONTINUE (copy)
            local Anim = u1332.Anim;

            for _, v in pairs(u1332.Char.Humanoid:GetPlayingAnimationTracks()) do
                if v.Animation.AnimationId == Anim then
                    Anim = v;
                end;
            end;

            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 1;
            local u1336 = nil;
            local u1337 = false;
            local u1338 = NumberValue.Changed:Connect(function() -- Line: 8167
                -- upvalues: u1332 (copy), u1336 (ref), Anim (ref), NumberValue (copy)
                if not (u1332.bind and u1332.bind.Parent) then
                    return u1336();
                end;

                Anim:AdjustSpeed(NumberValue.Value);
            end);

            u1336 = function() -- Line: 8168
                -- upvalues: u1337 (ref), NumberValue (copy), u1338 (copy)
                if not u1337 then
                    u1337 = true;

                    if NumberValue then
                        NumberValue:Destroy();
                    end;

                    if u1338 then
                        u1338:Disconnect();
                    end;
                end;
            end;

            task.delay(u1332.Speed, function() -- Line: 8172
                -- upvalues: u1336 (ref)
                u1336();
            end);
            TS:Create(NumberValue, TweenInfo.new(u1332.Speed), {
                Value = 0
            }):Play();

            return CONTINUE;
        end;

        function v1222.ParticleAssurance(u1339, p1340, p1341, p1342) -- Line: 8179
            -- upvalues: ts (copy), CONTINUE (copy)
            local Particles = u1339.Particles;
            local _ = u1339.Bind;
            local Character = u1339.plr.Character;
            local u1343 = {};

            local function dc() -- Line: 8189
                -- upvalues: u1343 (copy)
                if #u1343 > 0 then
                    for _, v in pairs(u1343) do
                        v:Disconnect();
                    end;

                    table.clear(u1343);
                end;
            end;

            local function set(p1344) -- Line: 8198
                -- upvalues: Particles (copy), u1343 (copy), Character (copy), dc (copy), u1339 (copy), ts (ref)
                local v1345;

                if Particles[1].Parent.Transparency == 1 then
                    p1344 = false;
                    v1345 = true;
                else
                    v1345 = false;
                end;

                for _, v in pairs(Particles) do
                    v.Enabled = p1344;
                end;

                if v1345 then
                    if #u1343 ~= 0 then
                        return;
                    end;

                    local PropertyChangedSignal = Particles[1].Parent:GetPropertyChangedSignal("Transparency");
                    table.insert(u1343, PropertyChangedSignal:Connect(function() -- Line: 8212
                        -- upvalues: Character (ref), Particles (ref), dc (ref), u1339 (ref), ts (ref)
                        task.wait(0.1);
                        local FlamingSword = Character:FindFirstChild("FlamingSword");

                        if Character:FindFirstChild("DoingBladeSkill") then
                            FlamingSword = nil;
                        end;

                        local v1346 = false;

                        for _, v in pairs(Particles) do
                            if v:GetAttribute("Can") then
                                if not (v.Parent and FlamingSword) then
                                    return dc();
                                end;

                                if v.Parent.Transparency == 0 then
                                    v.Enabled = true;
                                    v1346 = true;
                                elseif v.Parent.Transparency == 1 then
                                    v.Enabled = false;
                                end;
                            end;
                        end;

                        if v1346 then
                            local v1347 = u1339.Model["Cube.001"];
                            local Burn = v1347:FindFirstChild("Burn");

                            if Burn and Burn.Volume == 0 then
                                ts:Create(Burn, TweenInfo.new(1, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                    Volume = FlamingSword and v1347.Transparency < 1 and 0.5 or 0
                                }):Play();
                            end;
                        end;
                    end));
                end;
            end;

            local _ = u1339.Model;
            local _ = u1339.LF;
            local u1348 = Particles[1];

            if u1348 then
                local u1349 = u1348:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 8257
                    -- upvalues: Character (copy), u1348 (copy), set (copy)
                    wait(0.1);
                    local FlamingSword = Character:FindFirstChild("FlamingSword");

                    if Character:FindFirstChild("DoingBladeSkill") then
                        FlamingSword = nil;
                    end;

                    if not u1348.Enabled and FlamingSword then
                        set(true);
                    end;
                end);
                shared.assurecons = shared.assurecons or setmetatable({}, {
                    __mode = "k"
                });

                if shared.assurecons[u1348] then
                    shared.assurecons[u1348]:Disconnect();
                end;

                shared.assurecons[u1348] = u1349;
                u1348.Destroying:Once(function() -- Line: 8273
                    -- upvalues: u1349 (copy)
                    return u1349:Disconnect();
                end);
                Character:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 8277
                    -- upvalues: Character (copy), u1349 (copy)
                    if not Character.Parent and u1349 then
                        u1349:Disconnect();
                    end;
                end);
            end;

            return CONTINUE;
        end;

        return v1222;
    end)()
}) do
    for i, v2 in pairs(v) do
        v1[i] = v2;
    end;
end;

return v1;