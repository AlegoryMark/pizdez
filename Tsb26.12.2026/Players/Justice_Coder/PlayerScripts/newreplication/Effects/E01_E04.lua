-- ModuleScript: E01_E04
-- Path: Players/Justice_Coder/PlayerScripts/newreplication/Effects/E01_E04

-- Decompiled with Potassium's decompiler.

local v1 = {};

for _, v in ipairs({
    (function(...) -- Line: 3
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local ts = Shared.ts;
        local vfxmods = Shared.vfxmods;
        local smartEmit = Shared.smartEmit;
        local legacy = Shared.legacy;
        local rnum = Shared.rnum;
        local _meshFxNumber = Shared._meshFxNumber;
        local _meshFxRange = Shared._meshFxRange;
        local _meshFxIntRange = Shared._meshFxIntRange;
        local _meshFxColor = Shared._meshFxColor;
        local mobile__1064 = Shared.mobile__1064;
        local incam = Shared.incam;
        local getavailablepart = Shared.getavailablepart;
        local ray = Shared.ray;
        local lerp = Shared.lerp;
        local PlayTween = Shared.PlayTween;
        local PlayMesh = Shared.PlayMesh;
        local LifeScale = Shared.LifeScale;
        local QuickFX = Shared.QuickFX;
        local PlayAttachment = Shared.PlayAttachment;
        local Able = Shared.Able;
        local emulateEnvironment = Shared.emulateEnvironment;

        return {
            DeathScreen = function(p2, p3, p4, p5) -- Line: 35, Name: DeathScreen
                -- upvalues: legacy (copy), plr (copy), CONTINUE (copy)
                if workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable then
                    p2.Sound.Parent = workspace;
                    shared.SetCore(false);
                    local v6 = legacy.Death:Clone();
                    v6.Parent = plr.PlayerGui;
                    local ObjectValue = Instance.new("ObjectValue");
                    ObjectValue.Name = "Object";
                    ObjectValue.Value = p2.Sound;
                    ObjectValue.Parent = v6.Image.LocalScript;
                    v6.Image.LocalScript.Enabled = true;
                    game:service("Debris"):AddItem(v6, 10);

                    return CONTINUE;
                end;
            end,

            GAMEFREEZE = function(p7, p8, p9, p10) -- Line: 56, Name: GAMEFREEZE
                -- upvalues: CONTINUE (copy)
                while true do

                end;
            end,

            BlackflashEffect = function(u11, p12, p13, p14) -- Line: 64, Name: BlackflashEffect
                -- upvalues: _meshFxIntRange (copy), _meshFxRange (copy), _meshFxNumber (copy), _meshFxColor (copy), rnum (copy), ts (copy), CONTINUE (copy)
                local v15 = rawget(u11, "Origin") or rawget(u11, "Part");
                local v16 = rawget(u11, "Part") or rawget(u11, "Origin");

                if typeof(v15) == "Instance" and (v15:IsA("BasePart") and (typeof(v16) == "Instance" and v16:IsA("BasePart"))) then
                    local v17, v18 = _meshFxIntRange(u11, "CountMin", "CountMax", 4, 10, 1, 64);
                    local v19, v20 = _meshFxRange(u11, "LengthMin", "LengthMax", 10, 30, 0.5, 200);
                    local v21, v22 = _meshFxRange(u11, "StartSizeMin", "StartSizeMax", 6, 9, 0.05, 60);
                    local v23 = _meshFxNumber(u11, "SpreadX", 3, 0, 40);
                    local v24 = _meshFxNumber(u11, "SpreadY", 3, 0, 40);
                    local v25 = _meshFxNumber(u11, "BackOffset", 6, 0, 60);
                    local u26 = _meshFxNumber(u11, "Thickness", 0.2, 0.01, 20);
                    local v27, v28 = _meshFxRange(u11, "GrowTimeMin", "GrowTimeMax", 0.2, 0.3, 0.01, 10);
                    local v29, v30 = _meshFxRange(u11, "FadeTimeMin", "FadeTimeMax", 0.1, 0.3, 0.01, 10);
                    local u31, u32 = _meshFxRange(u11, "MeshScaleMin", "MeshScaleMax", 0.5, 3, 0.05, 25);
                    local v33 = _meshFxColor(u11, "FillColor", Color3.fromRGB(255, 0, 0));
                    local v34 = _meshFxColor(u11, "OutlineColor", Color3.fromRGB(171, 27, 27));
                    local v35 = _meshFxNumber(u11, "FillTransparency", 1, 0, 1);
                    local v36 = _meshFxNumber(u11, "OutlineTransparency", 0, 0, 1);
                    local u37, u38 = _meshFxRange(u11, "StayFadeMin", "StayFadeMax", 0.4, 1.4, 0.01, 10);
                    local u39 = _meshFxNumber(u11, "StayLifetime", 2, 0.05, 20);
                    local v40 = _meshFxColor(u11, "Color", Color3.fromRGB(1, 1, 1));

                    for i = 1, rnum(v17, v18, true) do
                        local Part = Instance.new("Part");
                        local u41 = rawget(u11, "Length") or rnum(v19, v20);
                        Part.Anchored = true;
                        Part.CanCollide = false;
                        Part.Material = Enum.Material.Neon;
                        Part.Color = v40;
                        Part.CanTouch = false;
                        local v42 = rnum(v21, v22);
                        local v43 = rnum(v21, v22);
                        Part.Size = Vector3.new(v42, v43, rnum(v21, v22));
                        Part.CanQuery = false;
                        local Highlight = Instance.new("Highlight");
                        Highlight.FillColor = v33;
                        Highlight.OutlineColor = v34;
                        Highlight.OutlineTransparency = v36;
                        Highlight.FillTransparency = v35;
                        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                        Highlight.Parent = Part;
                        Highlight.Enabled = true;
                        local SpecialMesh = Instance.new("SpecialMesh");
                        SpecialMesh.MeshType = "Sphere";
                        SpecialMesh.Parent = Part;
                        Part.CFrame = CFrame.new((v16.CFrame * CFrame.new(rnum(-v23, v23), rnum(-v24, v24), 0)).p, v15.CFrame.p);
                        Part.CFrame = Part.CFrame + Part.CFrame.lookVector * -v25;
                        Part.Parent = workspace.Thrown;
                        local v44 = rnum(v27, v28);
                        local u45 = rnum(v29, v30);
                        task.spawn(function() -- Line: 130
                            -- upvalues: u31 (copy), u32 (copy), SpecialMesh (copy), rnum (ref), Part (copy)
                            repeat
                                task.wait();
                                local v46 = u31;
                                local v47 = u32;
                                local v48 = rnum(v46, v47);
                                local v49 = rnum(v46, v47);
                                SpecialMesh.Scale = Vector3.new(v48, v49, rnum(v46, v47));
                            until not Part.Parent;
                        end);
                        ts:Create(Part, TweenInfo.new(v44, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Size = Vector3.new(u26, u26, u41 / 2),
                            CFrame = Part.CFrame * CFrame.new(0, 0, u41 / 2)
                        }):Play();
                        task.delay(v44, function() -- Line: 141
                            -- upvalues: ts (ref), Part (copy), u45 (copy), u11 (copy), u26 (copy), u41 (copy), rnum (ref), u37 (copy), u38 (copy), u39 (copy)
                            ts:Create(Part, TweenInfo.new(u45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Size = u11.Stay and Vector3.new(u26, u26, u26) or Vector3.new(0, 0, 0),
                                CFrame = Part.CFrame * CFrame.new(0, 0, u41 / 2)
                            }):Play();

                            if u11.Stay then
                                ts:Create(Part, TweenInfo.new(rnum(u37, u38), Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                    Transparency = 1
                                }):Play();
                                task.delay(u39, function() -- Line: 151
                                    -- upvalues: Part (ref)
                                    Part:Destroy();
                                end);

                                return;
                            end;

                            wait(u45);
                            Part:Destroy();
                        end);
                        task.wait();
                        local _ = i;
                    end;

                    return CONTINUE;
                end;
            end,

            Print = function(p50, p51, p52, p53) -- Line: 167, Name: Print
                -- upvalues: CONTINUE (copy)
                return CONTINUE;
            end,

            BarrageFinisherDone = function(p54, p55, p56, p57) -- Line: 175, Name: BarrageFinisherDone
                -- upvalues: emulateEnvironment (copy), ts (copy), Shared (copy), QuickFX (copy), PlayAttachment (copy), LifeScale (copy), PlayMesh (copy), PlayTween (copy), CONTINUE (copy)
                local _ = p54.hit;
                local PrimaryPart = p54.char.PrimaryPart;
                local BarrageFinisher = game.ReplicatedStorage.Resources.BarrageFinisher;
                local _, u58 = emulateEnvironment(BarrageFinisher, {}, 8);
                local TweenService = game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                Random.new();
                local _ = Shared.g_QuickWeldNew;
                task.spawn(function() -- Line: 197, Name: HitEvent
                    -- upvalues: BarrageFinisher (copy), PrimaryPart (copy), workspace_Thrown (copy), QuickFX (ref), u58 (copy), PlayAttachment (ref), LifeScale (ref), task_wait (copy), PlayMesh (ref), TweenService (copy), PlayTween (ref)
                    local u59 = BarrageFinisher.Shock1:Clone();
                    u59.End.Transparency = 1;
                    u59:PivotTo(PrimaryPart.CFrame * u59.Start:GetAttribute("Offset"));
                    u59.Parent = workspace_Thrown;
                    game.Debris:AddItem(u59, 5);
                    local v60 = BarrageFinisher.Shock2:Clone();
                    v60.End.Transparency = 1;
                    v60:PivotTo(PrimaryPart.CFrame * v60.Start:GetAttribute("Offset"));
                    v60.Parent = workspace_Thrown;
                    game.Debris:AddItem(v60, 5);
                    local v61 = BarrageFinisher.Start:Clone();
                    v61.End.Transparency = 1;
                    v61:PivotTo(PrimaryPart.CFrame * v61.Start:GetAttribute("Offset"));
                    v61.Parent = workspace_Thrown;
                    game.Debris:AddItem(v61, 5);
                    local v62 = BarrageFinisher.End:Clone();
                    v62.End.Transparency = 1;
                    v62:PivotTo(PrimaryPart.CFrame * v62.Start:GetAttribute("Offset"));
                    v62.Parent = workspace_Thrown;
                    game.Debris:AddItem(v62, 7);
                    task.delay(0.05, function() -- Line: 226
                        -- upvalues: QuickFX (ref), BarrageFinisher (ref), u58 (ref), PrimaryPart (ref)
                        local v63 = QuickFX({
                            FX = BarrageFinisher.BallStart,
                            Maid = u58._maid,
                            Anchor = CFrame.new(10000, 1000, 10000)
                        });
                        v63.CFrame = PrimaryPart.CFrame * v63:GetAttribute("Offset");
                        game.Debris:AddItem(v63, 0.05);
                        task.delay(0.04, function() -- Line: 230
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u58 (ref), PrimaryPart (ref)
                            local v64 = QuickFX({
                                FX = BarrageFinisher.BallEnd,
                                Maid = u58._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v64.CFrame = PrimaryPart.CFrame * v64:GetAttribute("Offset");
                            game.Debris:AddItem(v64, 0.01);
                        end);
                    end);
                    local v65 = QuickFX({
                        FX = BarrageFinisher.SmokePart,
                        Maid = u58._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v65.CFrame = PrimaryPart.CFrame * v65:GetAttribute("Offset");
                    PlayAttachment(v65);
                    game.Debris:AddItem(v65, 8);
                    local v66 = QuickFX({
                        FX = BarrageFinisher.GiantImpact,
                        Maid = u58._maid,
                        Anchor = PrimaryPart.CFrame
                    });
                    PlayAttachment(v66);
                    game.Debris:AddItem(v66, 8);
                    local v67 = QuickFX({
                        FX = BarrageFinisher.BloodEmitter,
                        Maid = u58._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v67.CFrame = PrimaryPart.CFrame * v67:GetAttribute("Offset");
                    LifeScale({
                        Scale = 0.5,
                        FX = v67
                    });
                    game.Debris:AddItem(v67, 8);
                    task_wait(0.05);
                    PlayMesh({
                        Model = u59,
                        Anchor = PrimaryPart.CFrame * u59.Start:GetAttribute("Offset"),
                        Info = TweenInfo.new(0.46, Enum.EasingStyle.Linear)
                    });
                    PlayMesh({
                        Model = v60,
                        Anchor = PrimaryPart.CFrame * u59.Start:GetAttribute("Offset"),
                        Info = TweenInfo.new(0.46, Enum.EasingStyle.Linear)
                    });
                    PlayMesh({
                        Model = v61,
                        Anchor = PrimaryPart.CFrame * u59.Start:GetAttribute("Offset") * CFrame.Angles(3.141592653589793, 0, 0) * CFrame.new(0, 11, 0),
                        Info = TweenInfo.new(0.76, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                    });
                    PlayMesh({
                        Model = v62,
                        Anchor = PrimaryPart.CFrame * u59.Start:GetAttribute("Offset") * CFrame.Angles(3.141592653589793, 0, 0) * CFrame.new(0, 11, 0),
                        Info = TweenInfo.new(0.96, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                    });
                    task.delay(0.05, function() -- Line: 261
                        -- upvalues: BarrageFinisher (ref), PrimaryPart (ref), workspace_Thrown (ref), PlayMesh (ref), u59 (copy), QuickFX (ref), u58 (ref), TweenService (ref), PlayTween (ref), task_wait (ref)
                        local v68 = BarrageFinisher.MeshPart2:Clone();
                        v68.End.Transparency = 1;
                        v68:PivotTo(PrimaryPart.CFrame * v68.Start:GetAttribute("Offset"));
                        v68.Parent = workspace_Thrown;
                        PlayMesh({
                            Model = v68,
                            Anchor = PrimaryPart.CFrame * u59.Start:GetAttribute("Offset"),
                            Info = TweenInfo.new(0.36, Enum.EasingStyle.Sine, Enum.EasingDirection.In)
                        });
                        local v69 = QuickFX({
                            FX = BarrageFinisher.BigWIND,
                            Maid = u58._maid,
                            Anchor = CFrame.new(10000, 1000, 10000)
                        });
                        v69:PivotTo(PrimaryPart.CFrame * v69:GetAttribute("Offset"));
                        game.Debris:AddItem(v68, 7);
                        game.Debris:AddItem(v69, 7);
                        local v70 = QuickFX({
                            FX = BarrageFinisher.Bro,
                            Maid = u58._maid,
                            Anchor = CFrame.new(10000, 1000, 10000)
                        });
                        v70:PivotTo(PrimaryPart.CFrame * v70:GetAttribute("Offset"));
                        game.Debris:AddItem(v70, 7);

                        for _, descendant in pairs(v70:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                TweenService:Create(descendant, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                                    TextureSpeed = 0.3
                                }):Play();
                                PlayTween(descendant, {
                                    Time = 1.5,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                                game.Debris:AddItem(descendant, 1.5);
                            end;
                        end;

                        task_wait(1);

                        for _, descendant in pairs(v69:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                TweenService:Create(descendant, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                                    TextureSpeed = 0.3
                                }):Play();
                                PlayTween(descendant, {
                                    Time = 1.5,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                                game.Debris:AddItem(descendant, 1.5);
                            end;
                        end;
                    end);
                end);

                return CONTINUE;
            end,

            BarrageFinisher = function(p71, p72, p73, p74) -- Line: 317, Name: BarrageFinisher
                -- upvalues: emulateEnvironment (copy), ts (copy), Shared (copy), plr (copy), PlayMesh (copy), QuickFX (copy), Able (copy), lerp (copy), CONTINUE (copy)
                local char = p71.char;
                local hit = p71.hit;

                if game.Players.LocalPlayer.Character ~= char and game.Players.LocalPlayer.Character ~= hit then
                    require(game.ReplicatedStorage.Emotes.VFX.VfxMods.ConsecutiveOutside).FirstEvent(p71);

                    return;
                end;

                local PrimaryPart = char.PrimaryPart;
                local BarrageFinisher = game.ReplicatedStorage.Resources.BarrageFinisher;
                local _, u75 = emulateEnvironment(BarrageFinisher, {}, 10);
                local TweenService = game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                Random.new();
                local g_QuickWeldNew = Shared.g_QuickWeldNew;
                local v76 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == p71.id then
                        v76 = v;
                        break;
                    end;
                end;

                if v76 then
                    if hit == plr.Character or char == plr.Character then
                        shared.SetCore(false, nil, true);
                        task.delay(3.9, function() -- Line: 365
                            -- upvalues: plr (ref), char (copy), hit (copy)
                            if plr.Character == char or plr.Character == hit then
                                shared.SetCore(true, nil, true);
                            end;
                        end);
                    else
                        local TimePosition = v76.TimePosition;
                        v76:Stop();
                        local Animation = Instance.new("Animation");
                        Animation.AnimationId = "rbxassetid://118873541279472";
                        local v77 = char.Humanoid:LoadAnimation(Animation);
                        v77:Play();
                        v77.TimePosition = TimePosition;
                    end;
                end;

                (function() -- Line: 374, Name: RealSkill
                    -- upvalues: PrimaryPart (copy), char (copy), char (copy), u75 (copy), BarrageFinisher (copy), plr (ref), hit (copy), workspace_Thrown (copy), TweenService (copy), PlayMesh (ref), QuickFX (ref), Able (ref), task_wait (copy), g_QuickWeldNew (copy), hit (copy), lerp (ref), PrimaryPart (copy), Shared (ref)
                    local v78 = {
                        CLONE01 = 92432218846822,
                        CLONE02 = 98163208515018,
                        CLONE03 = 103865966061809,
                        CLONE04 = 108530799554990,
                        CLONE05 = 131081420344204
                    };
                    local u79 = {
                        CLONE01 = 0.5,
                        CLONE02 = 1,
                        CLONE03 = 0.5,
                        CLONE04 = 2.4,
                        CLONE05 = 1
                    };

                    for _, child in pairs(game.ReplicatedStorage.Resources["Consecutive Punches Finisher"]:GetChildren()) do
                        if child:IsA("Model") then
                            local u80 = child:Clone();
                            game.Debris:AddItem(u80, 10);
                            u80:PivotTo(PrimaryPart.CFrame * u80:GetAttribute("Offset"));
                            u80.Parent = game.workspace.Thrown;
                            local v81 = u80.Humanoid:LoadAnimation(u80.Animation);
                            v81:Play();
                            v81.TimePosition = 0.1;
                            v81.Stopped:Once(function() -- Line: 404
                                -- upvalues: u80 (copy)
                                u80:Destroy();
                            end);
                        end;
                    end;

                    local u82 = game.ReplicatedStorage.Resources["Consecutive Punches Finisher"].HandClones:Clone();
                    u82.Parent = workspace.Thrown;
                    game.Debris:AddItem(u82, 10);
                    local v83 = char:FindFirstChildOfClass("Shirt");

                    for _, child in pairs(u82:GetChildren()) do
                        child:ScaleTo(1);
                        child:SetPrimaryPartCFrame(char.PrimaryPart.CFrame * child:GetAttribute("Offset"));
                        local v84 = child;

                        for _, child2 in pairs(child:GetChildren()) do
                            if child2.Name == "Humanoid" then
                                local Animation = Instance.new("Animation");
                                Animation.AnimationId = "rbxassetid://" .. v78[tostring(v84)];
                                child2:LoadAnimation(Animation):Play();
                            end;

                            if child2.Name == "Left Arm" or child2.Name == "Right Arm" then
                                if v83 then
                                    v83:Clone().Parent = child2.Parent;
                                end;

                                child2.Transparency = 0;

                                if child2.Name == "Left Arm" then
                                    child2.Color = char["Left Arm"].Color;
                                else
                                    child2.Color = char["Right Arm"].Color;
                                end;
                            end;
                        end;
                    end;

                    local u85 = {};
                    local u154 = {
                        [1] = function() -- Line: 459
                            -- upvalues: u82 (copy), u79 (copy), u75 (ref), BarrageFinisher (ref), plr (ref), char (ref), hit (ref), PrimaryPart (ref), workspace_Thrown (ref), TweenService (ref)
                            for _, child in pairs(u82:GetChildren()) do
                                if u79[child.Name] then
                                    local v86 = child;

                                    for _, descendant in pairs(child:GetDescendants()) do
                                        if descendant.Name == "Left Arm" or descendant.Name == "Right Arm" then
                                            descendant.Size = Vector3.new(1, 2, 1) * u79[v86.Name];
                                        end;
                                    end;
                                end;
                            end;

                            local v87 = u75._maid:give(BarrageFinisher.BlueWallReal:Clone());

                            if plr.Character == char or plr.Character == hit then
                                v87:PivotTo(PrimaryPart.CFrame * v87:GetAttribute("Offset") * CFrame.new(0, 0, 5));
                                v87.Parent = workspace_Thrown;

                                for _, child in pairs(v87:GetChildren()) do
                                    child.Transparency = 1;
                                    TweenService:Create(child, TweenInfo.new(0.75, Enum.EasingStyle.Sine), {
                                        Transparency = 0
                                    }):Play();
                                end;
                            end;

                            game.Debris:AddItem(v87, 1);
                        end,

                        [10] = function() -- Line: 485
                            -- upvalues: BarrageFinisher (ref), PlayMesh (ref), PrimaryPart (ref), QuickFX (ref), u75 (ref), Able (ref), task_wait (ref)
                            local v88 = BarrageFinisher.CamWind:Clone();
                            v88.Start.Transparency = 0;
                            v88:ScaleTo(1.4);
                            PlayMesh({
                                T = 0.8,
                                Model = v88,
                                Anchor = PrimaryPart.CFrame * v88.Start:GetAttribute("Offset"),
                                Info = TweenInfo.new(4, Enum.EasingStyle.Quint)
                            });
                            local v89 = QuickFX({
                                FX = BarrageFinisher.WINDFX,
                                Maid = u75._maid,
                                Anchor = PrimaryPart.CFrame * BarrageFinisher.WINDFX:GetAttribute("Offset")
                            });
                            Able({
                                On = true,
                                FX = v89
                            });
                            task_wait(1);
                            Able({
                                On = false,
                                FX = v89
                            });
                        end,

                        [16] = function() -- Line: 500
                            -- upvalues: u82 (copy), TweenService (ref)
                            for _, child in pairs(u82:GetChildren()) do
                                for _, descendant in pairs(child:GetDescendants()) do
                                    if descendant:IsA("BasePart") and (descendant.Name ~= "Torso" and descendant.Name ~= "HumanoidRootPart") then
                                        descendant.Transparency = 1;
                                    end;
                                end;
                            end;

                            for _, descendant in pairs(u82.CLONE01:GetDescendants()) do
                                if descendant:IsA("BasePart") and (descendant.Name ~= "Torso" and descendant.Name ~= "HumanoidRootPart") then
                                    TweenService:Create(descendant, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                                        Transparency = 0
                                    }):Play();
                                end;
                            end;
                        end,

                        [24] = function() -- Line: 528
                            -- upvalues: u82 (copy), TweenService (ref)
                            for _, descendant in pairs(u82.CLONE02:GetDescendants()) do
                                if descendant:IsA("BasePart") and (descendant.Name ~= "Torso" and descendant.Name ~= "HumanoidRootPart") then
                                    TweenService:Create(descendant, TweenInfo.new(0.383, Enum.EasingStyle.Linear), {
                                        Transparency = 0.2
                                    }):Play();
                                end;
                            end;
                        end,

                        [29] = function() -- Line: 538
                            -- upvalues: u82 (copy), TweenService (ref)
                            for _, descendant in pairs(u82.CLONE05:GetDescendants()) do
                                if descendant:IsA("BasePart") and (descendant.Name ~= "Torso" and descendant.Name ~= "HumanoidRootPart") then
                                    TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                                        Transparency = 0.4
                                    }):Play();
                                end;
                            end;
                        end,

                        [35] = function() -- Line: 548
                            -- upvalues: u82 (copy), TweenService (ref)
                            for _, descendant in pairs(u82.CLONE03:GetDescendants()) do
                                if descendant:IsA("BasePart") and (descendant.Name ~= "Torso" and descendant.Name ~= "HumanoidRootPart") then
                                    TweenService:Create(descendant, TweenInfo.new(0.267, Enum.EasingStyle.Linear), {
                                        Transparency = 0
                                    }):Play();
                                end;
                            end;

                            for _, descendant in pairs(u82.CLONE04:GetDescendants()) do
                                if descendant:IsA("BasePart") and (descendant.Name ~= "Torso" and descendant.Name ~= "HumanoidRootPart") then
                                    TweenService:Create(descendant, TweenInfo.new(0.367, Enum.EasingStyle.Linear), {
                                        Transparency = 0
                                    }):Play();
                                end;
                            end;
                        end,

                        [67] = function() -- Line: 569
                            -- upvalues: u82 (copy), g_QuickWeldNew (ref), BarrageFinisher (ref), u75 (ref), char (ref), QuickFX (ref), PrimaryPart (ref), TweenService (ref), task_wait (ref)
                            for _, child in pairs(u82:GetChildren()) do
                                for _, descendant in pairs(child:GetDescendants()) do
                                    if descendant.Name == "Left Arm" or descendant.Name == "Right Arm" then
                                        descendant.Size = Vector3.new(1, 2, 1);
                                    end;
                                end;

                                for _, descendant in pairs(child:GetDescendants()) do
                                    if descendant:IsA("BasePart") and (descendant.Name ~= "Torso" and descendant.Name ~= "HumanoidRootPart") then
                                        descendant.Transparency = 0;
                                    end;
                                end;
                            end;

                            local v90 = g_QuickWeldNew({
                                FX = BarrageFinisher["Right Arm"],
                                Maid = u75._maid,
                                P = char["Right Arm"]
                            });
                            v90.fullspeedwhite.Enabled = true;
                            v90.smears.Enabled = true;
                            local u91 = QuickFX({
                                FX = BarrageFinisher.LIGHTBLOCK,
                                Maid = u75._maid,
                                Anchor = PrimaryPart.CFrame * BarrageFinisher.LIGHTBLOCK:GetAttribute("Offset")
                            });
                            u91.PointLight.Range = 8;
                            u91.PointLight2.Range = 0;
                            TweenService:Create(u91.PointLight2, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
                                Brightness = 24,
                                Range = 5
                            }):Play();
                            task.delay(0.2, function() -- Line: 600
                                -- upvalues: TweenService (ref), u91 (copy)
                                TweenService:Create(u91.PointLight, TweenInfo.new(1.266, Enum.EasingStyle.Linear), {
                                    Brightness = 4,
                                    Range = 14,
                                    Color = Color3.fromRGB(255, 158, 122)
                                }):Play();
                            end);
                            task_wait(3);
                            v90.fullspeedwhite.Enabled = false;
                            v90.smears.Enabled = false;

                            for _, child in pairs(u91:GetChildren()) do
                                if child:IsA("PointLight") then
                                    TweenService:Create(child, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                        Brightness = 0
                                    }):Play();
                                end;
                            end;
                        end,

                        [81] = function() -- Line: 618
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v92 = QuickFX({
                                FX = BarrageFinisher["llsmears.009Real"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v92.CFrame = PrimaryPart.CFrame * v92:GetAttribute("Offset");
                            v92.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v92, 0.04);
                        end,

                        [83] = function() -- Line: 626
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v93 = QuickFX({
                                FX = BarrageFinisher["llsmears.009Real2"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v93.CFrame = PrimaryPart.CFrame * v93:GetAttribute("Offset");
                            v93.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v93, 0.04);
                        end,

                        [84] = function() -- Line: 634
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v94 = QuickFX({
                                FX = BarrageFinisher["llsmears.011Real"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v94.CFrame = PrimaryPart.CFrame * v94:GetAttribute("Offset");
                            v94.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v94, 0.04);
                        end,

                        [85] = function() -- Line: 642
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v95 = QuickFX({
                                FX = BarrageFinisher["llsmears.011Real2"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v95.CFrame = PrimaryPart.CFrame * v95:GetAttribute("Offset");
                            v95.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v95, 0.04);
                            local v96 = QuickFX({
                                FX = BarrageFinisher["llsmears.016Real"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v96.CFrame = PrimaryPart.CFrame * v96:GetAttribute("Offset");
                            v96.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v96, 0.04);
                        end,

                        [86] = function() -- Line: 655
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v97 = QuickFX({
                                FX = BarrageFinisher["llsmears.016Real"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v97.CFrame = PrimaryPart.CFrame * v97:GetAttribute("Offset");
                            v97.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v97, 0.04);
                        end,

                        [87] = function() -- Line: 663
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v98 = QuickFX({
                                FX = BarrageFinisher["llsmears.017Real"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v98.CFrame = PrimaryPart.CFrame * v98:GetAttribute("Offset");
                            v98.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v98, 0.04);
                        end,

                        [88] = function() -- Line: 671
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v99 = QuickFX({
                                FX = BarrageFinisher["llsmears.017Real"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v99.CFrame = PrimaryPart.CFrame * v99:GetAttribute("Offset");
                            v99.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v99, 0.04);
                            local v100 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v100.CFrame = PrimaryPart.CFrame * v100:GetAttribute("Offset");
                            v100.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v100, 0.04);
                            local v101 = QuickFX({
                                FX = BarrageFinisher["llsmears.011Real3"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v101.CFrame = PrimaryPart.CFrame * v101:GetAttribute("Offset");
                            v101.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v101, 0.04);
                        end,

                        [89] = function() -- Line: 689
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v102 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v102.CFrame = PrimaryPart.CFrame * v102:GetAttribute("Offset");
                            v102.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v102, 0.04);
                            local v103 = QuickFX({
                                FX = BarrageFinisher["llsmears.011Real3"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v103.CFrame = PrimaryPart.CFrame * v103:GetAttribute("Offset");
                            v103.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v103, 0.04);
                        end,

                        [93] = function() -- Line: 703
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v104 = QuickFX({
                                FX = BarrageFinisher["llsmears.012Real"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v104.CFrame = PrimaryPart.CFrame * v104:GetAttribute("Offset");
                            v104.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v104, 0.04);
                        end,

                        [97] = function() -- Line: 712
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v105 = QuickFX({
                                FX = BarrageFinisher["llsmears.011Real4"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v105.CFrame = PrimaryPart.CFrame * v105:GetAttribute("Offset");
                            v105.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v105, 0.04);
                        end,

                        [98] = function() -- Line: 721
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v106 = QuickFX({
                                FX = BarrageFinisher["llsmears.011Real5"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v106.CFrame = PrimaryPart.CFrame * v106:GetAttribute("Offset");
                            v106.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v106, 0.04);
                        end,

                        [101] = function() -- Line: 730
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v107 = QuickFX({
                                FX = BarrageFinisher["llsmears.011Real6"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v107.CFrame = PrimaryPart.CFrame * v107:GetAttribute("Offset");
                            v107.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v107, 0.04);
                        end,

                        [102] = function() -- Line: 739
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v108 = QuickFX({
                                FX = BarrageFinisher["llsmears.011Real6"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v108.CFrame = PrimaryPart.CFrame * v108:GetAttribute("Offset");
                            v108.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v108, 0.04);
                        end,

                        [107] = function() -- Line: 749
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v109 = QuickFX({
                                FX = BarrageFinisher["llsmears.011Real7"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v109.CFrame = PrimaryPart.CFrame * v109:GetAttribute("Offset");
                            v109.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v109, 0.04);
                        end,

                        [108] = function() -- Line: 758
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v110 = QuickFX({
                                FX = BarrageFinisher["llsmears.011Real7"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v110.CFrame = PrimaryPart.CFrame * v110:GetAttribute("Offset");
                            v110.Color = char["Right Arm"].Color;
                            v110.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v110, 0.04);
                        end,

                        [109] = function() -- Line: 768
                            -- upvalues: BarrageFinisher (ref), hit (ref), u75 (ref), workspace_Thrown (ref), TweenService (ref), task_wait (ref)
                            local v111 = {};

                            for _, child in pairs(BarrageFinisher.Glows:GetChildren()) do
                                local v112 = hit:FindFirstChild(child.Name);

                                if v112 then
                                    local v113 = u75._maid:give(child:Clone());
                                    local Weld = Instance.new("Weld");
                                    Weld.Part0 = v113;
                                    Weld.Part1 = v112;
                                    Weld.Parent = v113;
                                    v113.Parent = workspace_Thrown;

                                    for _, descendant in pairs(v113:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            descendant.Rate = 4;
                                            TweenService:Create(descendant, TweenInfo.new(0.584, Enum.EasingStyle.Sine), {
                                                Rate = 10
                                            }):Play();
                                            task.delay(1.1, function() -- Line: 783
                                                -- upvalues: TweenService (ref), descendant (copy)
                                                TweenService:Create(descendant, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                                                    Rate = 150
                                                }):Play();
                                            end);
                                        end;
                                    end;

                                    table.insert(v111, v113);
                                end;
                            end;

                            task_wait(1.6);

                            for _, v in pairs(v111) do
                                for _, descendant in pairs(v:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                        game.Debris:AddItem(descendant, 0.7);
                                    end;
                                end;
                            end;
                        end,

                        [111] = function() -- Line: 806
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v114 = QuickFX({
                                FX = BarrageFinisher["llsmears.013Real"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v114.CFrame = PrimaryPart.CFrame * v114:GetAttribute("Offset");
                            v114.Color = char["Right Arm"].Color;
                            v114.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v114, 0.04);
                            local v115 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real2"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v115.CFrame = PrimaryPart.CFrame * v115:GetAttribute("Offset");
                            v115.Color = char["Right Arm"].Color;
                            v115.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v115, 0.04);
                        end,

                        [112] = function() -- Line: 823
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v116 = QuickFX({
                                FX = BarrageFinisher["llsmears.013Real"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v116.CFrame = PrimaryPart.CFrame * v116:GetAttribute("Offset");
                            v116.Color = char["Right Arm"].Color;
                            v116.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v116, 0.04);
                        end,

                        [113] = function() -- Line: 834
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v117 = QuickFX({
                                FX = BarrageFinisher["llsmears.013Real"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v117.CFrame = PrimaryPart.CFrame * v117:GetAttribute("Offset");
                            v117.Color = char["Right Arm"].Color;
                            v117.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v117, 0.04);
                        end,

                        [114] = function() -- Line: 846
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v118 = QuickFX({
                                FX = BarrageFinisher["llsmears.012Real2"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v118.CFrame = PrimaryPart.CFrame * v118:GetAttribute("Offset");
                            v118.Color = char["Right Arm"].Color;
                            v118.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v118, 0.04);
                            local v119 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real3"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v119.CFrame = PrimaryPart.CFrame * v119:GetAttribute("Offset");
                            v119.Color = char["Right Arm"].Color;
                            v119.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v119, 0.04);
                        end,

                        [115] = function() -- Line: 862
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v120 = QuickFX({
                                FX = BarrageFinisher["llsmears.012Real2"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v120.CFrame = PrimaryPart.CFrame * v120:GetAttribute("Offset");
                            v120.Color = char["Right Arm"].Color;
                            v120.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v120, 0.04);
                            local v121 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real4"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v121.CFrame = PrimaryPart.CFrame * v121:GetAttribute("Offset");
                            v121.Color = char["Right Arm"].Color;
                            v121.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v121, 0.04);
                        end,

                        [116] = function() -- Line: 879
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v122 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real4"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v122.CFrame = PrimaryPart.CFrame * v122:GetAttribute("Offset");
                            v122.Color = char["Right Arm"].Color;
                            v122.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v122, 0.04);
                        end,

                        [117] = function() -- Line: 891
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v123 = QuickFX({
                                FX = BarrageFinisher["llsmears.015Real"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v123.CFrame = PrimaryPart.CFrame * v123:GetAttribute("Offset");
                            v123.Color = char["Right Arm"].Color;
                            v123.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v123, 0.04);
                        end,

                        [118] = function() -- Line: 903
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v124 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real5"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v124.CFrame = PrimaryPart.CFrame * v124:GetAttribute("Offset");
                            v124.Color = char["Right Arm"].Color;
                            v124.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v124, 0.04);
                        end,

                        [124] = function() -- Line: 915
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v125 = QuickFX({
                                FX = BarrageFinisher["llsmears.017Real2"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v125.CFrame = PrimaryPart.CFrame * v125:GetAttribute("Offset");
                            v125.Color = char["Right Arm"].Color;
                            v125.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v125, 0.04);
                        end,

                        [125] = function() -- Line: 927
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v126 = QuickFX({
                                FX = BarrageFinisher["llsmears.017Real2"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v126.CFrame = PrimaryPart.CFrame * v126:GetAttribute("Offset");
                            v126.Color = char["Right Arm"].Color;
                            v126.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v126, 0.04);
                            local v127 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real6"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v127.CFrame = PrimaryPart.CFrame * v127:GetAttribute("Offset");
                            v127.Color = char["Right Arm"].Color;
                            v127.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v127, 0.04);
                        end,

                        [126] = function() -- Line: 944
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v128 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real6"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v128.CFrame = PrimaryPart.CFrame * v128:GetAttribute("Offset");
                            v128.Color = char["Right Arm"].Color;
                            v128.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v128, 0.04);
                        end,

                        [130] = function() -- Line: 953
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v129 = QuickFX({
                                FX = BarrageFinisher["llsmears.012Real3"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v129.CFrame = PrimaryPart.CFrame * v129:GetAttribute("Offset");
                            v129.Color = char["Right Arm"].Color;
                            v129.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v129, 0.04);
                        end,

                        [141] = function() -- Line: 963
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v130 = QuickFX({
                                FX = BarrageFinisher["llsmears.011Real8"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v130.CFrame = PrimaryPart.CFrame * v130:GetAttribute("Offset");
                            v130.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v130, 0.04);
                        end,

                        [142] = function() -- Line: 972
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v131 = QuickFX({
                                FX = BarrageFinisher["llsmears.011Real8"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v131.CFrame = PrimaryPart.CFrame * v131:GetAttribute("Offset");
                            v131.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v131, 0.04);
                        end,

                        [148] = function() -- Line: 982
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v132 = QuickFX({
                                FX = BarrageFinisher["llsmears.013Real2"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v132.CFrame = PrimaryPart.CFrame * v132:GetAttribute("Offset");
                            v132.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v132, 0.04);
                            local v133 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real7"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v133.CFrame = PrimaryPart.CFrame * v133:GetAttribute("Offset");
                            v133.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v133, 0.04);
                        end,

                        [149] = function() -- Line: 997
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v134 = QuickFX({
                                FX = BarrageFinisher["llsmears.013Real2"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v134.CFrame = PrimaryPart.CFrame * v134:GetAttribute("Offset");
                            v134.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v134, 0.04);
                        end,

                        [150] = function() -- Line: 1006
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v135 = QuickFX({
                                FX = BarrageFinisher["llsmears.013Real2"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v135.CFrame = PrimaryPart.CFrame * v135:GetAttribute("Offset");
                            v135.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v135, 0.04);
                        end,

                        [151] = function() -- Line: 1016
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v136 = QuickFX({
                                FX = BarrageFinisher["llsmears.009Real3"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v136.CFrame = PrimaryPart.CFrame * v136:GetAttribute("Offset");
                            v136.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v136, 0.04);
                        end,

                        [152] = function() -- Line: 1025
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref), g_QuickWeldNew (ref), hit (ref), Able (ref), task_wait (ref)
                            local v137 = QuickFX({
                                FX = BarrageFinisher["llsmears.009Real3"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v137.CFrame = PrimaryPart.CFrame * v137:GetAttribute("Offset");
                            v137.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v137, 0.04);
                            local v138 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real8"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v138.CFrame = PrimaryPart.CFrame * v138:GetAttribute("Offset");
                            v138.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v138, 0.04);
                            local v139 = g_QuickWeldNew({
                                FX = BarrageFinisher.Glow,
                                Maid = u75._maid,
                                P = hit.Torso
                            });
                            Able({
                                On = true,
                                FX = v139
                            });
                            task_wait(1);
                            Able({
                                On = false,
                                FX = v139
                            });
                        end,

                        [153] = function() -- Line: 1046
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v140 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real9"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v140.CFrame = PrimaryPart.CFrame * v140:GetAttribute("Offset");
                            v140.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v140, 0.04);
                        end,

                        [155] = function() -- Line: 1055
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v141 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real10"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v141.CFrame = PrimaryPart.CFrame * v141:GetAttribute("Offset");
                            v141.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v141, 0.04);
                        end,

                        [162] = function() -- Line: 1064
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v142 = QuickFX({
                                FX = BarrageFinisher["llsmears.017Real3"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v142.CFrame = PrimaryPart.CFrame * v142:GetAttribute("Offset");
                            v142.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v142, 0.04);
                        end,

                        [163] = function() -- Line: 1073
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v143 = QuickFX({
                                FX = BarrageFinisher["llsmears.017Real3"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v143.CFrame = PrimaryPart.CFrame * v143:GetAttribute("Offset");
                            v143.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v143, 0.04);
                            local v144 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real11"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v144.CFrame = PrimaryPart.CFrame * v144:GetAttribute("Offset");
                            v144.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v144, 0.04);
                        end,

                        [164] = function() -- Line: 1087
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v145 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real11"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v145.CFrame = PrimaryPart.CFrame * v145:GetAttribute("Offset");
                            v145.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v145, 0.04);
                        end,

                        [168] = function() -- Line: 1098
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v146 = QuickFX({
                                FX = BarrageFinisher["llsmears.012Real4"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v146.CFrame = PrimaryPart.CFrame * v146:GetAttribute("Offset");
                            v146.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v146, 0.04);
                        end,

                        [188] = function() -- Line: 1108
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v147 = QuickFX({
                                FX = BarrageFinisher["llsmears.013Real3"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v147.CFrame = PrimaryPart.CFrame * v147:GetAttribute("Offset");
                            v147.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v147, 0.04);
                        end,

                        [189] = function() -- Line: 1119
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v148 = QuickFX({
                                FX = BarrageFinisher["llsmears.012Real5"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v148.CFrame = PrimaryPart.CFrame * v148:GetAttribute("Offset");
                            v148.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v148, 0.04);
                        end,

                        [190] = function() -- Line: 1129
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v149 = QuickFX({
                                FX = BarrageFinisher["llsmears.012Real6"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v149.CFrame = PrimaryPart.CFrame * v149:GetAttribute("Offset");
                            v149.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v149, 0.04);
                            local v150 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real12"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v150.CFrame = PrimaryPart.CFrame * v150:GetAttribute("Offset");
                            v150.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v150, 0.04);
                        end,

                        [191] = function() -- Line: 1144
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v151 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real12"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v151.CFrame = PrimaryPart.CFrame * v151:GetAttribute("Offset");
                            v151.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v151, 0.04);
                        end,

                        [192] = function() -- Line: 1155
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v152 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real13"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v152.CFrame = PrimaryPart.CFrame * v152:GetAttribute("Offset");
                            v152.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v152, 0.04);
                        end,

                        [193] = function() -- Line: 1165
                            -- upvalues: QuickFX (ref), BarrageFinisher (ref), u75 (ref), PrimaryPart (ref), char (ref)
                            local v153 = QuickFX({
                                FX = BarrageFinisher["llsmears.014Real14"],
                                Maid = u75._maid,
                                Anchor = CFrame.new(10000, 1000, 10000)
                            });
                            v153.CFrame = PrimaryPart.CFrame * v153:GetAttribute("Offset");
                            v153.Color = char["Right Arm"].Color;
                            game.Debris:AddItem(v153, 0.04);
                        end
                    };

                    local function FrameTime() -- Line: 1175
                        -- upvalues: BarrageFinisher (ref), char (ref), char (ref), lerp (ref), u154 (copy), u85 (copy), plr (ref), PrimaryPart (ref), Shared (ref)
                        local u155 = 10;
                        local u156 = nil;
                        local u157 = 0;
                        local workspace_CurrentCamera = workspace.CurrentCamera;
                        local u158 = BarrageFinisher["Untitled WITH FX"];
                        local u159 = tick();
                        local HumanoidRootPart = char.HumanoidRootPart;
                        local TweenService2 = game:GetService("TweenService");
                        local u160 = u158:FindFirstChild("FOV") and true or false;
                        local u161 = nil;
                        char.Humanoid.AutoRotate = false;
                        u156 = game:GetService("RunService").Heartbeat:Connect(function(p162) -- Line: 1198
                            -- upvalues: u155 (ref), u158 (copy), u160 (ref), u157 (ref), u159 (copy), workspace_CurrentCamera (copy), lerp (ref), HumanoidRootPart (copy), u161 (ref), u154 (ref), u85 (ref), u156 (ref), plr (ref), PrimaryPart (ref), Shared (ref), TweenService2 (copy)
                            local v163 = p162 * 60;
                            u155 = u155 + v163;

                            if u155 < 241 then
                                local Frames = u158.Frames;
                                local v164;

                                if Frames:IsA("ModuleScript") then
                                    local v165 = require(Frames);
                                    v164 = v165 and v165[math.ceil(u155)];
                                else
                                    local math_ceil_ret = math.ceil(u155);
                                    local v166 = Frames:FindFirstChild((tonumber(math_ceil_ret)));
                                    v164 = v166 and v166.Value;
                                end;

                                if u160 == true then
                                    u157 = u157 + v163;
                                    local FOV = u158.FOV;
                                    local v167;

                                    if FOV:IsA("ModuleScript") then
                                        v167 = require(FOV);

                                        if v167 then
                                            v167 = v167[math.ceil(u157)];
                                        end;
                                    else
                                        local math_ceil_ret = math.ceil(u157);
                                        v167 = FOV:FindFirstChild((tonumber(math_ceil_ret)));

                                        if v167 then
                                            v167 = v167.Value;
                                        end;
                                    end;

                                    if v167 then
                                        if tick() - u159 > 1.8 then
                                            workspace_CurrentCamera.FieldOfView = v167;
                                        else
                                            workspace_CurrentCamera.FieldOfView = lerp(workspace_CurrentCamera.FieldOfView, v167, 0.25);
                                        end;
                                    end;
                                end;

                                if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                                    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                                end;

                                local CFrame2 = HumanoidRootPart.CFrame;

                                if tick() - u159 > 0.8 then
                                    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(CFrame2 * v164, 0.9);
                                else
                                    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(CFrame2 * v164, 0.75);
                                end;

                                u161 = workspace_CurrentCamera.CFrame;

                                for i, v in pairs(u154) do
                                    if i <= u155 and not u85[i] then
                                        u85[i] = true;
                                        v();
                                    end;
                                end;

                                return;
                            end;

                            u156:Disconnect();
                            plr.CameraMinZoomDistance = 40;
                            plr.CameraMaxZoomDistance = 41;
                            local u168 = PrimaryPart.CFrame * CFrame.new(
                                0.121032715,
                                4.415802,
                                15.8661346,
                                0.999988973,
                                -0.000791892409,
                                0.00464361906,
                                -2.88034645e-8,
                                0.985767841,
                                0.168112651,
                                -0.00471064448,
                                -0.168110803,
                                0.985756874
                            );
                            workspace_CurrentCamera.CFrame = CFrame.new(u168.Position, (PrimaryPart.CFrame + PrimaryPart.CFrame.lookVector * 10).Position + Vector3.new(0, 2, 0));
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = 15,
                                Last = 1
                            });
                            local u169 = tick();
                            local u170 = nil;
                            u170 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 1254
                                -- upvalues: u169 (copy), plr (ref), u170 (ref), workspace_CurrentCamera (ref), u168 (copy), PrimaryPart (ref)
                                if tick() - u169 > 0.115 then
                                    plr.CameraMinZoomDistance = 0.5;
                                    plr.CameraMaxZoomDistance = 128;

                                    return u170:Disconnect();
                                end;

                                workspace_CurrentCamera.CFrame = CFrame.new(u168.Position, (PrimaryPart.CFrame + PrimaryPart.CFrame.lookVector * 10).Position);
                            end);

                            if u160 == true then
                                TweenService2:Create(workspace_CurrentCamera, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70
                                }):Play();
                            end;
                        end);
                    end;

                    if plr.Character == char or hit == plr.Character then
                        FrameTime();
                    end;
                end)();

                return CONTINUE;
            end,

            BlazeSurgeDebris = function(u171, p172, p173, p174) -- Line: 1291, Name: BlazeSurgeDebris
                -- upvalues: plr (copy), mobile__1064 (copy), rnum (copy), ray (copy), getavailablepart (copy), incam (copy), legacy (copy), smartEmit (copy), CONTINUE (copy)
                local CFrame2 = u171.CFrame;
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local u175 = Destruction.RideKeep(CFrame2);
                local u176 = u171.Scale or 1.2;
                local v177 = (plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 10 or 75;
                local u178 = {};
                local u179 = tick();
                local u180 = nil;
                u180 = shared.loop(function() -- Line: 1305
                    -- upvalues: Destruction (copy), u175 (copy), rnum (ref), ray (ref), u179 (copy), u171 (copy), u178 (copy), u180 (ref), getavailablepart (ref), u176 (copy), incam (ref), legacy (ref), smartEmit (ref)
                    local v181 = Destruction.RideGet(u175);
                    local v182 = v181 * CFrame.new(rnum(-75, 75), rnum(-75, 75), rnum(-65, 0));
                    local v183, _ = ray({
                        dir = Vector3.new(0, -20, 0),
                        orig = v182.Position
                    });

                    if tick() - u179 > 5.3 or not u171.Listener.Parent then
                        task.delay(10, function() -- Line: 1314
                            -- upvalues: u178 (ref)
                            for _, v in pairs(u178) do
                                v:Destroy();
                            end;
                        end);

                        return u180();
                    end;

                    if v183 then
                        local u184 = getavailablepart() or Instance.new("Part");

                        if u171.Scale then
                            u184.Color = Color3.new(0, 0, 0);
                            u184.Material = v183.Material;
                        else
                            u184.Color = v183.Color;
                            u184.Material = v183.Material;
                        end;

                        u184.Anchored = false;
                        u184.CanCollide = true;
                        local v185 = rnum(1, 3);
                        local v186 = rnum(1, 3);
                        u184.Size = Vector3.new(v185, v186, rnum(1, 3)) * rnum(1, 2) * 5 * u176;
                        u184.CanTouch = true;
                        u184.CanQuery = false;
                        u184.CollisionGroup = "nocol";
                        local CFrame_Angles = CFrame.Angles;
                        local v187 = rnum(-360, 360);
                        local math_rad_ret = math.rad(v187);
                        local v188 = rnum(-360, 360);
                        local math_rad_ret2 = math.rad(v188);
                        local v189 = rnum(-360, 360);
                        u184.CFrame = v182 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v189)));
                        u184.Parent = workspace.Thrown;
                        local BodyVelocity = Instance.new("BodyVelocity");
                        BodyVelocity.MaxForce = Vector3.new(2000000000, 2000000000, 2000000000);
                        BodyVelocity.Velocity = CFrame.new(u184.Position, v181.Position - v181.lookVector * 75).lookVector * -rnum(20, 50) * u176;
                        local Velocity = BodyVelocity.Velocity;
                        local v190 = rnum(60, 100) / 1.5;
                        BodyVelocity.Velocity = Velocity + Vector3.new(0, v190, 0);
                        BodyVelocity.Velocity = BodyVelocity.Velocity * (u171.Scale and 7.5 or 3.5);
                        BodyVelocity.Parent = u184;
                        game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                        local u191 = nil;
                        u191 = u184.Touched:Connect(function(p192) -- Line: 1389
                            -- upvalues: incam (ref), u184 (copy), ray (ref), legacy (ref), rnum (ref), smartEmit (ref), u191 (ref)
                            if not incam(u184.Position) then
                                return;
                            end;

                            if p192.CollisionGroup == "nocol" then
                                return;
                            end;

                            local v193 = u184;
                            local v194, v195 = ray({
                                orig = v193.Position,
                                dir = Vector3.new(0, -v193.Size.magnitude - 20, 0)
                            });

                            if v194 then
                                local Attachment = Instance.new("Attachment");
                                Attachment.Parent = workspace.Terrain;
                                Attachment.WorldPosition = v195;
                                game.Debris:AddItem(Attachment, 6);
                                local v196 = legacy.UpSmoke2:Clone();
                                v196.Color = ColorSequence.new(v194.Color);
                                v196.Enabled = false;
                                v196.Drag = v196.Drag + 2;
                                v196.Speed = NumberRange.new(0, rnum(142.5, 300));
                                shared.resizeparticle(v196, (math.clamp(u184.Size.magnitude / 2.75, 0, 100)));
                                v196.Parent = Attachment;
                                smartEmit(v196, math.random(1, 3));
                                shared.sfx({
                                    SoundId = "rbxassetid://14719101558",
                                    Volume = 3,
                                    CFrame = CFrame.new(v195),
                                    PlaybackSpeed = rnum(0.9, 1.3)
                                }):Play();
                                shared.sfx({
                                    Volume = 3,
                                    SoundId = ({ "rbxassetid://14718398266", "rbxassetid://14718398408", "rbxassetid://14718398537" })[math.random(1, 3)],
                                    PlaybackSpeed = rnum(0.9, 1.3),
                                    CFrame = CFrame.new(v195)
                                }):Play();
                            end;

                            u184.Transparency = 1;
                            u191:Disconnect();
                            u184.CanCollide = false;
                            game.Debris:AddItem(u184, 1);
                        end);
                        table.insert(u178, u184);
                    end;
                end, mobile__1064 and 1 or v177);

                return CONTINUE;
            end,

            DiveEvents = function(p197, p198, p199, p200) -- Line: 1449, Name: DiveEvents
                -- upvalues: CONTINUE (copy)
                require(game.ReplicatedStorage.Emotes.VFX.VfxMods.FirstMove)[p197.Event]({
                    Char = p197.Char,
                    Data = p197
                });

                return CONTINUE;
            end,

            SweepEvents = function(p201, p202, p203, p204) -- Line: 1458, Name: SweepEvents
                -- upvalues: CONTINUE (copy)
                require(game.ReplicatedStorage.Emotes.VFX.VfxMods.Sweep)[p201.Event]({
                    Character = p201.Char,
                    Data = p201
                });

                return CONTINUE;
            end,

            TremmorCam = function(p205, p206, p207, p208) -- Line: 1467, Name: TremmorCam
                -- upvalues: CONTINUE (copy)
                game:GetService("TweenService"):Create(game.Workspace.Camera, TweenInfo.new(0.6, Enum.EasingStyle.Sine), {
                    FieldOfView = 80
                }):Play();
                task.delay(0.8, function() -- Line: 1473
                    game:GetService("TweenService"):Create(game.Workspace.Camera, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                        FieldOfView = 50
                    }):Play();
                end);
                task.spawn(function() -- Line: 1476
                    task.wait(0.3);
                    local v209 = tick();

                    while tick() - v209 < 1 do
                        shared.addshake(tick() - v209 > 0.5 and 3 or 1);
                        task.wait(0.1);
                    end;

                    game:GetService("TweenService"):Create(game.Workspace.Camera, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                        FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70
                    }):Play();
                    shared.addshake(14);
                end);

                return CONTINUE;
            end,

            TownHall = function(p210, p211, p212, p213) -- Line: 1492, Name: TownHall
                -- upvalues: CONTINUE (copy)
                require(game.ReplicatedStorage.Emotes.VFX.VfxMods.TownHall)(p210.Char);

                return CONTINUE;
            end,

            ShatterEvents = function(p214, p215, p216, p217) -- Line: 1503, Name: ShatterEvents
                -- upvalues: CONTINUE (copy)
                require(game.ReplicatedStorage.Emotes.VFX.VfxMods.Shatter)[p214.Event]({
                    Character = p214.Char,
                    Data = p214
                });

                return CONTINUE;
            end,

            PhoenixFlareEvents = function(p218, p219, p220, p221) -- Line: 1512, Name: PhoenixFlareEvents
                -- upvalues: CONTINUE (copy)
                require(game.ReplicatedStorage.Emotes.VFX.VfxMods.Burst)[p218.Event]({
                    Character = p218.Char,
                    Data = p218
                });

                return CONTINUE;
            end,

            LightningKickEvents = function(p222, p223, p224, p225) -- Line: 1521, Name: LightningKickEvents
                -- upvalues: CONTINUE (copy)
                require(game.ReplicatedStorage.Emotes.VFX.VfxMods.Max3Events)[p222.Event]({
                    Character = p222.Char,
                    Data = p222
                });

                return CONTINUE;
            end,

            LightningKickEvents_2 = function(p226, p227, p228, p229) -- Line: 1530, Name: LightningKickEvents_2
                -- upvalues: CONTINUE (copy)
                require(game.ReplicatedStorage.Emotes.VFX.VfxMods.Max3Events)[p226.Event]({
                    Character = p226.Char,
                    Data = p226
                });

                return CONTINUE;
            end,

            JustMod = function(p230, p231, p232, p233) -- Line: 1540, Name: JustMod
                -- upvalues: vfxmods (copy), CONTINUE (copy)
                if not game.Players.LocalPlayer.Character then
                    return;
                end;

                if game.Players.LocalPlayer.Character:FindFirstChild("nojustmod") then
                    local Character = game.Players.LocalPlayer.Character;
                    local v234 = false;

                    for _, v in pairs({
                        p230.Char,
                        p230.char,
                        p230.Hit,
                        p230.hit,
                        p230.Victim,
                        p230.victim
                    }) do
                        if v and (v == Character or v:IsDescendantOf(Character)) then
                            v234 = true;
                            break;
                        end;
                    end;

                    if not v234 then
                        return;
                    end;
                end;

                local v235 = vfxmods[p230.Mod];

                if v235 and v235[p230.Event] then
                    v235[p230.Event]({
                        Character = p230.Char,
                        Data = p230
                    });

                    return CONTINUE;
                end;
            end
        };
    end)(),
    (function(...) -- Line: 1569
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local cs = Shared.cs;
        local ts = Shared.ts;
        local smartEmit = Shared.smartEmit;
        local legacy = Shared.legacy;
        local rnum = Shared.rnum;
        local incam = Shared.incam;
        local ray = Shared.ray;
        local PlayTween = Shared.PlayTween;
        local LifeScale = Shared.LifeScale;
        local QuickFX = Shared.QuickFX;
        local PlayAttachment = Shared.PlayAttachment;
        local Able = Shared.Able;
        local emulateEnvironment = Shared.emulateEnvironment;
        local aurabind = Shared.aurabind;
        local shermybind = Shared.shermybind;

        return {
            BestBrother = function(u236, p237, p238, p239) -- Line: 1595, Name: BestBrother
                -- upvalues: cs (copy), plr (copy), Shared (copy), ray (copy), smartEmit (copy), ts (copy), rnum (copy), CONTINUE (copy)
                local custom = u236.custom;
                local v240 = custom ~= nil;
                local Known = u236.Known;
                local char = u236.char;

                for _, v in pairs(cs:GetTagged("bestbrother" .. char.Name)) do
                    v:Destroy();
                end;

                local PrimaryPart = char.PrimaryPart;
                local u241 = nil;
                local Brother = game.ReplicatedStorage.Resources.Brother;
                local u242 = {};

                local function sd() -- Line: 1615
                    -- upvalues: u242 (copy)
                    for _, v in pairs(u242) do
                        if typeof(v) == "RBXScriptConnection" then
                            v:Disconnect();
                        elseif typeof(v) == "thread" then
                            task.cancel(v);
                        elseif typeof(v) == "Instance" then
                            v:Destroy();
                        elseif typeof(v) == "table" then
                            table.clear(v);
                        end;
                    end;
                end;

                local u243;

                if Known then
                    u243 = Known:Clone();
                else
                    u243 = Brother["#Friend"]:Clone();
                end;

                task.delay(350, function() -- Line: 1633
                    -- upvalues: sd (copy)
                    sd();
                end);
                char:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 1636
                    -- upvalues: u243 (ref)
                    if u243 and u243.Parent then
                        u243:Destroy();
                    end;
                end);
                table.insert(u242, u243);
                u243:AddTag("bestbrother" .. char.Name);
                u243:SetAttribute("NPC", true);
                local PropertyChangedSignal = char:GetPropertyChangedSignal("Parent");
                table.insert(u242, PropertyChangedSignal:Connect(function() -- Line: 1650
                    -- upvalues: char (copy), u243 (ref), sd (copy)
                    if not char.Parent then
                        if u243 then
                            u243:Destroy();
                        end;

                        sd();
                    end;
                end));
                local PropertyChangedSignal2 = PrimaryPart:GetPropertyChangedSignal("Parent");
                table.insert(u242, PropertyChangedSignal2:Connect(function() -- Line: 1656
                    -- upvalues: PrimaryPart (copy), u243 (ref), sd (copy)
                    if not PrimaryPart.Parent then
                        if u243 then
                            u243:Destroy();
                        end;

                        sd();
                    end;
                end));

                if char.Parent then
                    u243.PrimaryPart.Anchored = true;
                    u243.Parent = workspace.Live;
                    local ForceField = Instance.new("ForceField");
                    ForceField.Visible = false;
                    ForceField.Name = "AbsoluteImmortal";
                    ForceField.Parent = u243;
                    local PropertyChangedSignal3 = u243:GetPropertyChangedSignal("Parent");
                    table.insert(u242, PropertyChangedSignal3:Connect(function() -- Line: 1673
                        -- upvalues: u243 (ref), sd (copy)
                        if not u243.Parent then
                            sd();
                        end;
                    end));
                    local Humanoid = u243.Humanoid;
                    local u244 = {};
                    local u245 = u243;
                    local u246 = require(u245.CharacterHandler:FindFirstChild("AnimationPlayer") or u245.CharacterHandler:WaitForChild("AnimationPlayer"));

                    local function u248(p247) -- Line: 1686
                        -- upvalues: u246 (copy), u245 (copy)
                        return u246.playAnimation(u245:FindFirstChild("Humanoid"), p247);
                    end;

                    local u249 = nil;
                    local u250 = 0;
                    local u251 = 0;
                    local u252 = false;
                    local u253 = {};
                    local InstanceAddedSignal = cs:GetInstanceAddedSignal("playerdeath");
                    table.insert(u242, InstanceAddedSignal:Connect(function(p254) -- Line: 1697
                        -- upvalues: u253 (copy)
                        table.insert(u253, p254.Parent.PrimaryPart);
                    end));
                    local u255 = 1;
                    local u256 = nil;
                    local u257 = false;
                    local u258 = nil;
                    local u259 = not v240 and "Default" or custom;
                    local v284 = ({
                        Default = {
                            spawnin = 118375249301639,
                            spawnidle = 87060298208284,
                            canswap = true,

                            Startup = function() -- Line: 1709, Name: Startup
                                -- upvalues: u236 (copy), Humanoid (copy), Brother (copy), u243 (ref), u244 (copy)
                                local Id = u236.Id;
                                local success, result = pcall(function() -- Line: 1712
                                    -- upvalues: Id (copy)
                                    return game.Players:GetHumanoidDescriptionFromUserId(Id);
                                end);

                                if success and result then
                                    pcall(function() -- Line: 1716
                                        -- upvalues: Humanoid (ref), result (copy)
                                        Humanoid:ApplyDescription(result);
                                    end);
                                end;

                                for _, v in pairs({ "ImpactGlow", "WhiteFlash" }) do
                                    local v260 = Brother:FindFirstChild(v);

                                    if v260 and not v260:GetAttribute("dun") then
                                        v260:SetAttribute("dun", true);
                                        shared.resizeparticle(v260, 2.5);
                                    end;
                                end;

                                u243:ScaleTo(1.15);
                                shared.sfx({
                                    SoundId = "rbxassetid://83958053624885",
                                    Volume = 0.35,
                                    RollOffMaxDistance = 85,
                                    Parent = u243.PrimaryPart
                                }):Play();
                                local shared_sfx_ret = shared.sfx({
                                    SoundId = "rbxassetid://128268839117776",
                                    Volume = 1,
                                    RollOffMaxDistance = 85,
                                    Parent = u243.Torso
                                });
                                shared_sfx_ret:Play();
                                local shared_sfx_ret2 = shared.sfx({
                                    SoundId = "rbxassetid://79230968965565",
                                    Volume = 1,
                                    RollOffMaxDistance = 85,
                                    Parent = u243.Torso
                                });
                                shared_sfx_ret2:Play();
                                table.insert(u244, shared_sfx_ret);
                                table.insert(u244, shared_sfx_ret2);
                            end,

                            KillFunction = function(u261, u262) -- Line: 1756, Name: KillFunction
                                -- upvalues: u248 (copy), u251 (ref), u243 (ref), u258 (ref), u256 (ref), u252 (ref), plr (ref), char (copy), Shared (ref), ray (ref), u257 (ref)
                                local AnimationPlayer = require(u261.CharacterHandler:WaitForChild("AnimationPlayer"));

                                local function v264(p263) -- Line: 1760
                                    -- upvalues: AnimationPlayer (copy), u261 (copy)
                                    return AnimationPlayer.playAnimation(u261:FindFirstChild("Humanoid"), p263);
                                end;

                                local Accessory = Instance.new("Accessory");
                                Accessory.Name = "KillEmoteFinished";
                                Accessory.Parent = u262;
                                local v265 = u248(127844007178207);
                                v265:Play();
                                v265:Stop();
                                local u266 = v264(123385899051447);
                                u266:Play();
                                u266:Stop();
                                v265:Play();
                                u251 = tick() + 3;
                                shared.sfx({
                                    SoundId = "rbxassetid://97075052502560",
                                    Volume = 4,
                                    Parent = u243.Torso
                                }):Play();
                                local u267 = nil;
                                v265:GetMarkerReachedSignal("grab"):Once(function() -- Line: 1787
                                    -- upvalues: u262 (copy), u267 (ref), u261 (copy), u258 (ref), u266 (copy), u243 (ref)
                                    u262:SetAttribute("ClonedChar", true);
                                    u267 = Instance.new("Folder");
                                    u267.Name = "RootAnchor";
                                    u267.Parent = u261;
                                    u258:Stop();
                                    u261.PrimaryPart = u261:FindFirstChild("HumanoidRootPart") or u261.PrimaryPart;
                                    task.spawn(function() -- Line: 1795
                                        -- upvalues: u267 (ref), u261 (ref)
                                        while task.wait() and u267.Parent do
                                            u261.PrimaryPart.Anchored = true;
                                        end;
                                    end);

                                    for _, descendant in pairs(u262:GetDescendants()) do
                                        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                            descendant.Transparency = 1;
                                        end;
                                    end;

                                    u266:Play(0);
                                    u266.TimePosition = 0.317;
                                    u261:PivotTo(u262.PrimaryPart.CFrame);
                                    shared.repfire({
                                        Effect = "Smooth Grab",
                                        Lerpspeed = 0.35,
                                        Hit = u261,
                                        From = u243.PrimaryPart,
                                        StartOffset = u262.PrimaryPart.CFrame,
                                        Offset = CFrame.new(0, 0, -3),
                                        Anchor = u267
                                    });
                                end);
                                local u268 = v264(117735774347347);
                                u268:Play();
                                u268:Stop();
                                v265:GetMarkerReachedSignal("landed"):Once(function() -- Line: 1822
                                    -- upvalues: u267 (ref), u266 (copy), u243 (ref), u268 (copy), u261 (copy), u256 (ref), u252 (ref), plr (ref), u262 (copy), char (ref), Shared (ref), ray (ref), u257 (ref), u251 (ref)
                                    u267:Destroy();
                                    u266:Stop(0);
                                    local v269 = u243.PrimaryPart.CFrame * CFrame.new(
                                        -0.000629425049,
                                        -0.0000610351562,
                                        2.99977112,
                                        -1.00000441,
                                        0,
                                        5.96046448e-8,
                                        0,
                                        1,
                                        0,
                                        0,
                                        0,
                                        -1.00000024
                                    ) + Vector3.new(0, -0.275, 0);
                                    u268:Play(0);
                                    u261:PivotTo(v269);
                                    u256 = nil;
                                    u252 = false;
                                    game:GetService("Debris"):AddItem(u261, 6);
                                    shared.sfx({
                                        SoundId = "rbxassetid://137653594608406",
                                        Volume = 6,
                                        CFrame = v269
                                    }):Play();

                                    if plr.Character == u262 or plr.Character == char then
                                        Shared.repfire({
                                            Effect = "Camshake",
                                            Intensity = 5,
                                            Last = 0.5
                                        });
                                    end;

                                    local v270, v271 = ray({
                                        dir = Vector3.new(0, -25, 0),
                                        orig = u261.PrimaryPart.Position
                                    });

                                    if v270 then
                                        shared.repfire({
                                            Effect = "Ground Crater",
                                            Seed = math.random(1, 2000000000),
                                            start = v271 + Vector3.new(0, 0.3, 0),
                                            ["end"] = Vector3.new(0, -14, 0),
                                            amount = 3,
                                            size = 0.5,
                                            dontcollide = plr,
                                            nosmoke = true,
                                            nosound = true
                                        });

                                        for i = 2, 3 do
                                            shared.repfire({
                                                Effect = "Ground Crater",
                                                Seed = math.random(1, 2000000000),
                                                start = v271 + Vector3.new(0, 0.3, 0),
                                                ["end"] = Vector3.new(0, -14, 0),
                                                size = i,
                                                dontcollide = plr,
                                                amount = 9,
                                                nosound = true,
                                                nosmoke = true
                                            });
                                            local _ = i;
                                        end;
                                    end;

                                    task.delay(1.45, function() -- Line: 1879
                                        -- upvalues: u257 (ref), u251 (ref)
                                        u257 = false;
                                        u251 = tick();
                                    end);
                                end);
                            end
                        },
                        Emerge = {
                            CustomRun = 85815072913806,
                            M1Sfx = { "rbxassetid://120274240804213", "rbxassetid://107527961587768", "rbxassetid://131366724127069" },
                            HitSfx = { "rbxassetid://99489369341967", "rbxassetid://85264293077207", "rbxassetid://123698346581497" },

                            Startup = function() -- Line: 1905, Name: Startup
                                -- upvalues: u243 (ref), u236 (copy), PrimaryPart (copy)
                                local v272 = game.ReplicatedStorage.Resources.EmergeSword:Clone();
                                v272.Parent = u243;
                                local Handle = v272.Handle.Handle;
                                Handle.Part0 = u243["Right Arm"];
                                Handle.Part1 = v272.Handle;
                                Handle.Parent = u243["Right Arm"];
                                local TimePosition = u236.ExtraData.TimePosition;

                                if not TimePosition or typeof(TimePosition) ~= "number" then
                                    u243:PivotTo(PrimaryPart.CFrame * CFrame.new(0, 0, u236.ExtraData.Distance));
                                    u243:PivotTo(CFrame.new(u243.PrimaryPart.Position, PrimaryPart.Position));

                                    return;
                                end;

                                local Animation = Instance.new("Animation");
                                Animation.AnimationId = "rbxassetid://79286058656616";
                                local v273 = u243.Humanoid:LoadAnimation(Animation);
                                v273:Play(0);
                                v273.TimePosition = TimePosition;
                                shared.sfx({
                                    SoundId = "rbxassetid://91730738334467",
                                    Volume = 2,
                                    Parent = u243.PrimaryPart
                                }):Play();
                                local u274 = nil;
                                v273.Stopped:Once(function() -- Line: 1931
                                    -- upvalues: u274 (ref)
                                    u274 = true;
                                end);
                                local v275 = tick();

                                repeat
                                    task.wait();
                                until u274 or tick() - v275 >= 2;
                            end,

                            KillFunction = function(p276, u277) -- Line: 1947, Name: KillFunction
                                -- upvalues: u257 (ref), u258 (ref), u243 (ref), u248 (copy), u251 (ref), smartEmit (ref), char (copy), Shared (ref), u252 (ref), ts (ref), rnum (ref), u256 (ref)
                                u257 = true;
                                u258:Stop(0);

                                for _, v in pairs(u243.Humanoid:GetPlayingAnimationTracks()) do
                                    v:Stop();
                                end;

                                local v278 = u248(123154992896333);
                                v278:Play();
                                v278.Stopped:Connect(function() -- Line: 1957
                                    -- upvalues: u257 (ref)
                                    u257 = false;
                                end);
                                u251 = tick() + 3;
                                local FinisherEmerge = game.ReplicatedStorage.Resources.FinisherEmerge;

                                local function parent(p279, p280) -- Line: 1965
                                    -- upvalues: FinisherEmerge (copy), u243 (ref), smartEmit (ref)
                                    local v281 = FinisherEmerge[tostring(p279)]:Clone();
                                    game.Debris:AddItem(v281, 10);
                                    v281.Parent = workspace.Thrown;
                                    v281.Anchored = true;

                                    if v281:IsA("BasePart") then
                                        v281.Transparency = 1;
                                        v281.CFrame = u243.PrimaryPart.CFrame * v281:GetAttribute("scriptable");
                                    end;

                                    for _, descendant in pairs(v281:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));

                                            if p280 then
                                                descendant.Enabled = true;
                                                task.delay(0.35, function() -- Line: 1980
                                                    -- upvalues: descendant (copy)
                                                    descendant.Enabled = false;
                                                end);
                                            end;
                                        end;
                                    end;

                                    return v281;
                                end;

                                for _, v in pairs({ "rbxassetid://129776208913038", "rbxassetid://91471665346895" }) do
                                    shared.sfx({
                                        Volume = 7,
                                        SoundId = v,
                                        Parent = u243.PrimaryPart
                                    }):Play();
                                end;

                                for i, v in pairs({
                                    jump = function() -- Line: 1999
                                        -- upvalues: parent (copy), u243 (ref), char (ref), Shared (ref)
                                        parent("Pre", true);

                                        if shared.OnScreen(u243.PrimaryPart.Position) and char == game.Players.LocalPlayer.Character then
                                            Shared.repfire({
                                                Effect = "Camshake",
                                                Intensity = 2
                                            });
                                        end;

                                        shared.sfx({
                                            SoundId = ""
                                        });
                                    end,

                                    sec = function() -- Line: 2013
                                        -- upvalues: parent (copy)
                                        parent("Jump");
                                    end,

                                    impact = function() -- Line: 2016
                                        -- upvalues: u243 (ref), parent (copy), char (ref), Shared (ref), u252 (ref), u277 (copy), ts (ref), rnum (ref), u256 (ref)
                                        shared.sfx({
                                            SoundId = "rbxassetid://114339538286133",
                                            Volume = 7,
                                            CFrame = u243.PrimaryPart.CFrame
                                        }):Play();
                                        parent("impact");

                                        if shared.OnScreen(u243.PrimaryPart.Position) and char == game.Players.LocalPlayer.Character then
                                            Shared.repfire({
                                                Effect = "Camshake",
                                                Intensity = 13
                                            });
                                        end;

                                        task.delay(5, function() -- Line: 2033
                                            -- upvalues: u252 (ref)
                                            u252 = false;
                                        end);
                                        task.delay(0.1, function() -- Line: 2037
                                            -- upvalues: u243 (ref)
                                            for _, descendant in pairs(u243.EmergeSword.PlaneEffects:GetDescendants()) do
                                                if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                                                    descendant.Enabled = true;
                                                end;
                                            end;
                                        end);
                                        local v282 = u277:FindFirstChildOfClass("BodyColors");

                                        if v282 then
                                            v282:Destroy();
                                        end;

                                        for _, descendant in pairs(u277:GetDescendants()) do
                                            if descendant:IsA("BasePart") then
                                                ts:Create(descendant, TweenInfo.new(rnum(0.2, 0.3), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                                    Color = Color3.new(0, 0, 0)
                                                }):Play();
                                            elseif descendant:IsA("SpecialMesh") then
                                                descendant.TextureId = "";
                                            elseif descendant:IsA("Decal") or (descendant:IsA("Pants") or descendant:IsA("Shirt")) then
                                                ts:Create(descendant, TweenInfo.new(rnum(0.2, 0.3), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                                    Color3 = Color3.new(0, 0, 0)
                                                }):Play();
                                            end;
                                        end;

                                        u277:SetAttribute("Done", true);
                                        u256 = nil;
                                    end,

                                    enable = function() -- Line: 2068
                                        -- upvalues: u243 (ref)
                                        for _, descendant in pairs(u243.EmergeSword.PlaneEffects:GetDescendants()) do
                                            if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                                                descendant.Enabled = true;
                                            end;
                                        end;
                                    end
                                }) do
                                    local u283 = nil;
                                    u283 = v278:GetMarkerReachedSignal(i):Connect(function() -- Line: 2077
                                        -- upvalues: u283 (ref), v (copy)
                                        u283:Disconnect();

                                        return v();
                                    end);
                                    task.delay(10, function() -- Line: 2080
                                        -- upvalues: u283 (ref)
                                        if u283 then
                                            u283:Disconnect();
                                        end;
                                    end);
                                end;
                            end
                        }
                    })[u259];

                    if v284 then
                        v284.Startup();
                    end;

                    local u285 = v284 or {};
                    u258 = u248(not u285.CustomRun and 7815618175 or u285.CustomRun);

                    local function clap(p286, p287) -- Line: 2112
                        -- upvalues: Brother (copy), smartEmit (ref)
                        local Attachment = Instance.new("Attachment");
                        Attachment.Parent = workspace.Terrain;
                        Attachment.WorldPosition = p286;

                        for _, v in pairs({ "ImpactGlow", "WhiteFlash" }) do
                            local v288 = Brother:FindFirstChild(v);

                            if v288 then
                                v288:Clone().Parent = Attachment;
                            end;
                        end;

                        for _, child in pairs(Attachment:GetChildren()) do
                            smartEmit(child, 1);
                        end;

                        if not p287 then
                            shared.sfx({
                                SoundId = "rbxassetid://113466731536633",
                                Volume = 2,
                                PlaybackSpeed = Random.new():NextNumber(0.89, 1.15),
                                CFrame = CFrame.new(p286)
                            }):Play();
                        end;

                        shared.sfx({
                            SoundId = "rbxassetid://118990949934747",
                            Volume = p287 and 0.5 or 1,
                            PlaybackSpeed = Random.new():NextNumber(0.89, 1.15),
                            CFrame = CFrame.new(p286)
                        }):Play();
                        game:GetService("Debris"):AddItem(Attachment, 1);
                    end;

                    local task_spawn_ret = task.spawn(function() -- Line: 2144
                        -- upvalues: u243 (ref), Shared (ref)
                        local u289 = u243;
                        local u290 = nil;
                        local u291 = nil;
                        local Torso = u289:WaitForChild("Torso");
                        local u292 = Torso:WaitForChild("Right Shoulder");
                        local u293 = Torso:WaitForChild("Left Shoulder");
                        local u294 = Torso:WaitForChild("Right Hip");
                        local u295 = Torso:WaitForChild("Left Hip");
                        Torso:WaitForChild("Neck");
                        local Humanoid2 = u289:WaitForChild("Humanoid");
                        local u296 = "Standing";
                        local u297 = "";
                        local u298 = nil;
                        local u299 = nil;
                        local u300 = nil;
                        local u301 = 1;
                        local u302 = {};
                        local u303 = {
                            idle = { {
                                    id = "http://www.roblox.com/asset/?id=14516273501",
                                    weight = 9
                                } },
                            walk = { {
                                    id = "http://www.roblox.com/asset/?id=7807831448",
                                    weight = 10
                                } },
                            run = { {
                                    id = "run.xml",
                                    weight = 10
                                } },
                            jump = { {
                                    id = "http://www.roblox.com/asset/?id=125750702",
                                    weight = 10
                                } },
                            fall = { {
                                    id = "http://www.roblox.com/asset/?id=180436148",
                                    weight = 10
                                } },
                            climb = { {
                                    id = "http://www.roblox.com/asset/?id=180436334",
                                    weight = 10
                                } },
                            sit = { {
                                    id = "http://www.roblox.com/asset/?id=178130996",
                                    weight = 10
                                } },
                            toolnone = { {
                                    id = "http://www.roblox.com/asset/?id=182393478",
                                    weight = 10
                                } },
                            toolslash = { {
                                    id = "http://www.roblox.com/asset/?id=129967390",
                                    weight = 10
                                } },
                            toollunge = { {
                                    id = "http://www.roblox.com/asset/?id=129967478",
                                    weight = 10
                                } },
                            wave = { {
                                    id = "http://www.roblox.com/asset/?id=128777973",
                                    weight = 10
                                } },
                            point = { {
                                    id = "http://www.roblox.com/asset/?id=128853357",
                                    weight = 10
                                } },
                            dance1 = { {
                                    id = "http://www.roblox.com/asset/?id=182435998",
                                    weight = 10
                                }, {
                                    id = "http://www.roblox.com/asset/?id=182491037",
                                    weight = 10
                                }, {
                                    id = "http://www.roblox.com/asset/?id=182491065",
                                    weight = 10
                                } },
                            dance2 = { {
                                    id = "http://www.roblox.com/asset/?id=182436842",
                                    weight = 10
                                }, {
                                    id = "http://www.roblox.com/asset/?id=182491248",
                                    weight = 10
                                }, {
                                    id = "http://www.roblox.com/asset/?id=182491277",
                                    weight = 10
                                } },
                            dance3 = { {
                                    id = "http://www.roblox.com/asset/?id=182436935",
                                    weight = 10
                                }, {
                                    id = "http://www.roblox.com/asset/?id=182491368",
                                    weight = 10
                                }, {
                                    id = "http://www.roblox.com/asset/?id=182491423",
                                    weight = 10
                                } },
                            laugh = { {
                                    id = "http://www.roblox.com/asset/?id=129423131",
                                    weight = 10
                                } },
                            cheer = { {
                                    id = "http://www.roblox.com/asset/?id=129423030",
                                    weight = 10
                                } }
                        };
                        local u304 = {
                            wave = false,
                            point = false,
                            dance1 = true,
                            dance2 = true,
                            dance3 = true,
                            laugh = false,
                            cheer = false
                        };

                        local function configureAnimationSet(u305, u306) -- Line: 2226
                            -- upvalues: u302 (copy), Shared (ref), configureAnimationSet (ref)
                            if u302[u305] ~= nil then
                                for _, v in pairs(u302[u305].connections) do
                                    v:disconnect();
                                end;
                            end;

                            u302[u305] = {};
                            u302[u305].count = 0;
                            u302[u305].totalWeight = 0;
                            u302[u305].connections = {};
                            local v307 = Shared.script:FindFirstChild(u305);

                            if v307 ~= nil then
                                table.insert(u302[u305].connections, v307.ChildAdded:connect(function(p308) -- Line: 2241
                                    -- upvalues: configureAnimationSet (ref), u305 (copy), u306 (copy)
                                    configureAnimationSet(u305, u306);
                                end));
                                table.insert(u302[u305].connections, v307.ChildRemoved:connect(function(p309) -- Line: 2242
                                    -- upvalues: configureAnimationSet (ref), u305 (copy), u306 (copy)
                                    configureAnimationSet(u305, u306);
                                end));
                                local v310 = 1;

                                for _, child in pairs(v307:GetChildren()) do
                                    if child:IsA("Animation") then
                                        table.insert(u302[u305].connections, child.Changed:connect(function(p311) -- Line: 2246
                                            -- upvalues: configureAnimationSet (ref), u305 (copy), u306 (copy)
                                            configureAnimationSet(u305, u306);
                                        end));
                                        u302[u305][v310] = {};
                                        u302[u305][v310].anim = child;
                                        local Weight = child:FindFirstChild("Weight");

                                        if Weight == nil then
                                            u302[u305][v310].weight = 1;
                                        else
                                            u302[u305][v310].weight = Weight.Value;
                                        end;

                                        u302[u305].count = u302[u305].count + 1;
                                        u302[u305].totalWeight = u302[u305].totalWeight + u302[u305][v310].weight;
                                        v310 = v310 + 1;
                                    end;
                                end;
                            end;

                            if u302[u305].count <= 0 then
                                for i, v in pairs(u306) do
                                    u302[u305][i] = {};
                                    u302[u305][i].anim = Instance.new("Animation");
                                    u302[u305][i].anim.Name = u305;
                                    u302[u305][i].anim.AnimationId = v.id;
                                    u302[u305][i].weight = v.weight;
                                    u302[u305].count = u302[u305].count + 1;
                                    u302[u305].totalWeight = u302[u305].totalWeight + v.weight;
                                end;
                            end;
                        end;

                        local function scriptChildModified(p312) -- Line: 2279
                            -- upvalues: u303 (copy), configureAnimationSet (ref)
                            local v313 = u303[p312.Name];

                            if v313 ~= nil then
                                configureAnimationSet(p312.Name, v313);
                            end;
                        end;

                        local v314;

                        if Humanoid2 then
                            v314 = Humanoid2:FindFirstChildOfClass("Animator");
                        else
                            v314 = nil;
                        end;

                        if v314 then
                            local PlayingAnimationTracks = v314:GetPlayingAnimationTracks();

                            for _, v in ipairs(PlayingAnimationTracks) do
                                v:Stop(0);
                                v:Destroy();
                            end;
                        end;

                        for i, v in pairs(u303) do
                            configureAnimationSet(i, v);
                        end;

                        local u315 = "None";
                        local u316 = 0;
                        local u317 = 0;

                        local function stopAllAnimations() -- Line: 2317
                            -- upvalues: u297 (ref), u304 (copy), u298 (ref), u300 (ref), u299 (ref)
                            local v318 = u297;
                            local v319 = u304[v318] ~= nil and u304[v318] == false and "idle" or v318;
                            u297 = "";
                            u298 = nil;

                            if u300 ~= nil then
                                u300:disconnect();
                            end;

                            if u299 ~= nil then
                                u299:Stop();
                                u299:Destroy();
                                u299 = nil;
                            end;

                            return v319;
                        end;

                        local function setAnimationSpeed(p320) -- Line: 2339
                            -- upvalues: u301 (ref), u299 (ref)
                            if p320 ~= u301 then
                                u301 = p320;
                                u299:AdjustSpeed(u301);
                            end;
                        end;

                        local function keyFrameReachedFunc(p321) -- Line: 2346
                            -- upvalues: u297 (ref), u304 (copy), u301 (ref), u290 (ref), Humanoid2 (copy), setAnimationSpeed (ref)
                            if p321 == "End" then
                                local v322 = u297;
                                u290(u304[v322] ~= nil and u304[v322] == false and "idle" or v322, 0, Humanoid2);
                                setAnimationSpeed(u301);
                            end;
                        end;

                        u290 = function(p323, p324, p325) -- Line: 2362, Name: playAnimationFriend
                            -- upvalues: u302 (copy), u298 (ref), u299 (ref), u301 (ref), u297 (ref), u300 (ref), keyFrameReachedFunc (ref)
                            local math_random_ret = math.random(1, u302[p323].totalWeight);
                            local v326 = 1;

                            while u302[p323][v326].weight < math_random_ret do
                                math_random_ret = math_random_ret - u302[p323][v326].weight;
                                v326 = v326 + 1;
                            end;

                            local anim = u302[p323][v326].anim;

                            if anim ~= u298 then
                                if u299 ~= nil then
                                    u299:Stop(p324);
                                    u299:Destroy();
                                end;

                                u301 = 1;
                                u299 = p325:LoadAnimation(anim);
                                u299.Priority = Enum.AnimationPriority.Core;
                                u299:Play(p324);
                                u297 = p323;
                                u298 = anim;

                                if u300 ~= nil then
                                    u300:disconnect();
                                end;

                                u300 = u299.KeyframeReached:connect(keyFrameReachedFunc);
                            end;
                        end;

                        local u327 = "";
                        local u328 = nil;
                        local u329 = nil;
                        local u330 = nil;

                        local function toolKeyFrameReachedFunc(p331) -- Line: 2411
                            -- upvalues: u291 (ref), u327 (ref), Humanoid2 (copy)
                            if p331 == "End" then
                                u291(u327, 0, Humanoid2);
                            end;
                        end;

                        u291 = function(p332, p333, p334, p335) -- Line: 2419, Name: playToolAnimation
                            -- upvalues: u302 (copy), u329 (ref), u328 (ref), u327 (ref), u330 (ref), toolKeyFrameReachedFunc (ref)
                            local math_random_ret = math.random(1, u302[p332].totalWeight);
                            local v336 = 1;

                            while u302[p332][v336].weight < math_random_ret do
                                math_random_ret = math_random_ret - u302[p332][v336].weight;
                                v336 = v336 + 1;
                            end;

                            local anim = u302[p332][v336].anim;

                            if u329 ~= anim then
                                if u328 ~= nil then
                                    u328:Stop();
                                    u328:Destroy();
                                    p333 = 0;
                                end;

                                u328 = p334:LoadAnimation(anim);

                                if p335 then
                                    u328.Priority = p335;
                                end;

                                u328:Play(p333);
                                u327 = p332;
                                u329 = anim;
                                u330 = u328.KeyframeReached:connect(toolKeyFrameReachedFunc);
                            end;
                        end;

                        local function stopToolAnimations() -- Line: 2454
                            -- upvalues: u327 (ref), u330 (ref), u329 (ref), u328 (ref)
                            local v337 = u327;

                            if u330 ~= nil then
                                u330:disconnect();
                            end;

                            u327 = "";
                            u329 = nil;

                            if u328 ~= nil then
                                u328:Stop();
                                u328:Destroy();
                                u328 = nil;
                            end;

                            return v337;
                        end;

                        local function onRunning(p338) -- Line: 2476
                            -- upvalues: u290 (ref), Humanoid2 (copy), u298 (ref), setAnimationSpeed (ref), u296 (ref), u304 (copy), u297 (ref)
                            if p338 <= 0.01 then
                                if u304[u297] == nil then
                                    u290("idle", 0.1, Humanoid2);
                                    u296 = "Standing";
                                end;

                                return;
                            end;

                            u290("walk", 0.1, Humanoid2);

                            if u298 and u298.AnimationId == "rbxassetid://7807831448" then
                                setAnimationSpeed(p338 / 14.5);
                            end;

                            u296 = "Running";
                        end;

                        local function onDied() -- Line: 2491
                            -- upvalues: u296 (ref)
                            u296 = "Dead";
                        end;

                        local function onJumping() -- Line: 2495
                            -- upvalues: u290 (ref), Humanoid2 (copy), u317 (ref), u296 (ref)
                            u290("jump", 0.1, Humanoid2);
                            u317 = 0.3;
                            u296 = "Jumping";
                        end;

                        local function onClimbing(p339) -- Line: 2501
                            -- upvalues: u290 (ref), Humanoid2 (copy), setAnimationSpeed (ref), u296 (ref)
                            u290("climb", 0.1, Humanoid2);
                            setAnimationSpeed(p339 / 12);
                            u296 = "Climbing";
                        end;

                        local function onGettingUp() -- Line: 2507
                            -- upvalues: u296 (ref)
                            u296 = "GettingUp";
                        end;

                        local function onFreeFall() -- Line: 2511
                            -- upvalues: u317 (ref), u290 (ref), Humanoid2 (copy), u296 (ref)
                            if u317 <= 0 then
                                u290("fall", 0.3, Humanoid2);
                            end;

                            u296 = "FreeFall";
                        end;

                        local function onFallingDown() -- Line: 2518
                            -- upvalues: u296 (ref)
                            u296 = "FallingDown";
                        end;

                        local function onSeated() -- Line: 2522
                            -- upvalues: u296 (ref)
                            u296 = "Seated";
                        end;

                        local function onPlatformStanding() -- Line: 2526
                            -- upvalues: u296 (ref)
                            u296 = "PlatformStanding";
                        end;

                        local function onSwimming(p340) -- Line: 2530
                            -- upvalues: u296 (ref)
                            if p340 > 0 then
                                u296 = "Running";

                                return;
                            end;

                            u296 = "Standing";
                        end;

                        local function getTool() -- Line: 2538
                            -- upvalues: u289 (copy)
                            for _, child in ipairs(u289:GetChildren()) do
                                if child.className == "Tool" then
                                    return child;
                                end;
                            end;

                            return nil;
                        end;

                        local function getToolAnim(p341) -- Line: 2545
                            for _, child in ipairs(p341:GetChildren()) do
                                if child.Name == "toolanim" and child.className == "StringValue" then
                                    return child;
                                end;
                            end;

                            return nil;
                        end;

                        local function animateTool() -- Line: 2554
                            -- upvalues: u315 (ref), u291 (ref), Humanoid2 (copy)
                            if u315 == "None" then
                                u291("toolnone", 0.1, Humanoid2, Enum.AnimationPriority.Idle);

                                return;
                            end;

                            if u315 == "Slash" then
                                u291("toolslash", 0, Humanoid2, Enum.AnimationPriority.Action);

                                return;
                            end;

                            if u315 ~= "Lunge" then
                                return;
                            end;

                            u291("toollunge", 0, Humanoid2, Enum.AnimationPriority.Action);
                        end;

                        local function moveSit() -- Line: 2572
                            -- upvalues: u292 (copy), u293 (copy), u294 (copy), u295 (copy)
                            u292.MaxVelocity = 0.15;
                            u293.MaxVelocity = 0.15;
                            u292:SetDesiredAngle(1.57);
                            u293:SetDesiredAngle(-1.57);
                            u294:SetDesiredAngle(1.57);
                            u295:SetDesiredAngle(-1.57);
                        end;

                        local u342 = 0;

                        local function move(p343) -- Line: 2583
                            -- upvalues: u342 (ref), u317 (ref), u296 (ref), u290 (ref), Humanoid2 (copy), stopAllAnimations (ref), u292 (copy), u293 (copy), u294 (copy), u295 (copy), getTool (ref), getToolAnim (ref), u315 (ref), u316 (ref), animateTool (ref), stopToolAnimations (ref), u329 (ref)
                            local v344 = 1;
                            local v345 = 1;
                            local v346 = p343 - u342;
                            u342 = p343;
                            local v347 = false;

                            if u317 > 0 then
                                u317 = u317 - v346;
                            end;

                            if u296 == "FreeFall" and u317 <= 0 then
                                u290("fall", 0.3, Humanoid2);
                            else
                                if u296 == "Seated" then
                                    u290("sit", 0.5, Humanoid2);

                                    return;
                                end;

                                if u296 == "Running" then
                                    u290("walk", 0.1, Humanoid2);
                                elseif u296 == "Dead" or (u296 == "GettingUp" or (u296 == "FallingDown" or (u296 == "Seated" or u296 == "PlatformStanding"))) then
                                    stopAllAnimations();
                                    v347 = true;
                                    v345 = 1;
                                    v344 = 0.1;
                                end;
                            end;

                            if v347 then
                                local v348 = v344 * math.sin(p343 * v345);
                                u292:SetDesiredAngle(v348 + 0);
                                u293:SetDesiredAngle(v348 - 0);
                                u294:SetDesiredAngle(-v348);
                                u295:SetDesiredAngle(-v348);
                            end;

                            local v349 = getTool();

                            if v349 and v349:FindFirstChild("Handle") then
                                local v350 = getToolAnim(v349);

                                if v350 then
                                    u315 = v350.Value;
                                    v350.Parent = nil;
                                    u316 = p343 + 0.3;
                                end;

                                if u316 < p343 then
                                    u316 = 0;
                                    u315 = "None";
                                end;

                                animateTool();

                                return;
                            end;

                            stopToolAnimations();
                            u315 = "None";
                            u329 = nil;
                            u316 = 0;
                        end;

                        Humanoid2.Died:connect(onDied);
                        Humanoid2.Running:connect(onRunning);
                        Humanoid2.Jumping:connect(onJumping);
                        Humanoid2.Climbing:connect(onClimbing);
                        Humanoid2.GettingUp:connect(onGettingUp);
                        Humanoid2.FreeFalling:connect(onFreeFall);
                        Humanoid2.FallingDown:connect(onFallingDown);
                        Humanoid2.Seated:connect(onSeated);
                        Humanoid2.PlatformStanding:connect(onPlatformStanding);
                        Humanoid2.Swimming:connect(onSwimming);
                        u290("idle", 0.1, Humanoid2);
                        u296 = "Standing";

                        while u289.Parent ~= nil do
                            local _, v351 = wait(0.1);
                            move(v351);
                        end;
                    end);
                    table.insert(u242, task_spawn_ret);
                    char.Humanoid:GetAppliedDescription();
                    local u352 = false;
                    local u353 = nil;
                    local u354 = {};
                    local u355 = nil;
                    local v356;

                    if u285.spawnin then
                        v356 = u248(u285.spawnin);
                    else
                        v356 = nil;
                    end;

                    if u285.spawnidle then
                        u355 = u248(u285.spawnidle);
                    end;

                    if u355 then
                        u355:Play(0);
                        u355:Stop(0);
                    end;

                    if v356 then
                        v356:Play();
                        v356.Stopped:Once(function() -- Line: 2698
                            -- upvalues: u355 (ref)
                            if u355 then
                                u355:Play(0);
                            end;
                        end);
                    end;

                    local function switch(p357) -- Line: 2706
                        -- upvalues: u352 (ref), u353 (ref), u354 (copy), u248 (copy), char (copy), clap (copy), PrimaryPart (copy)
                        u352 = not p357;

                        if u352 then
                            if u353 then
                                u353:Disconnect();
                                u353 = nil;
                            end;

                            table.clear(u354);
                        elseif not u353 then
                            local function copy(p358) -- Line: 2712
                                -- upvalues: u248 (ref), u354 (ref)
                                local v359 = u248(p358.Animation.AnimationId);
                                v359:Play();
                                u354[v359] = p358;
                                v359.Priority = p358.Priority;
                                v359.TimePosition = p358.TimePosition;
                            end;

                            for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                                local v360 = u248(v.Animation.AnimationId);
                                v360:Play();
                                u354[v360] = v;
                                v360.Priority = v.Priority;
                                v360.TimePosition = v.TimePosition;
                            end;

                            u353 = char.Humanoid.AnimationPlayed:Connect(copy);
                        end;

                        u352 = not u352;
                        clap(PrimaryPart.Position);
                    end;

                    local u361 = 1;
                    local u362 = { { "rbxassetid://136238477290134", "rbxassetid://95784648884204" }, { "rbxassetid://101970328198418", "rbxassetid://120580606714300" }, { "rbxassetid://129938791369845", "rbxassetid://106685388989349" }, { "rbxassetid://128937983184646", "rbxassetid://133545429803881" } };
                    local u363, u364, u365;

                    if u259 == "Default" then
                        u363 = nil;
                        u364 = { 0.35, 0.35, 0.467 };
                        u365 = { 105509665019040, 112557609215008, 91771160499452, 120026952948332 };
                    else
                        u363 = function(p366) -- Line: 2753
                            -- upvalues: u243 (ref)
                            for _, descendant in pairs(u243.EmergeSword.PlaneEffects:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                                    descendant.Enabled = p366;
                                end;
                            end;
                        end;

                        u364 = { 0.75, 0.75, 0.85 };
                        u365 = { 132868185794966, 116239885597558, 89443748022966 };
                    end;

                    for i, v in pairs(u365) do
                        u365[i] = u248(v);
                        u365[i]:Play();
                        u365[i]:Stop();
                    end;

                    local u367 = nil;
                    local v370 = char.Humanoid.AnimationPlayed:Connect(function(p368) -- Line: 2782
                        -- upvalues: u241 (ref), u367 (ref), u248 (copy), u243 (ref)
                        if p368.Animation.AnimationId == "rbxassetid://7815618175" and not u241 then
                            u241 = p368;
                        end;

                        if ({
                            ["rbxassetid://10491993682"] = true,
                            ["rbxassetid://10480796021"] = true,
                            ["rbxassetid://10480793962"] = true
                        })[p368.Animation.AnimationId] then
                            if u367 then
                                return;
                            end;

                            local v369 = u248(p368.Animation.AnimationId:gsub("rbxassetid://", ""));
                            task.wait(0.1);

                            if p368.Animation.AnimationId == "rbxassetid://10491993682" then
                                shared.sfx({
                                    SoundId = "rbxassetid://94392627666880",
                                    Volume = 2,
                                    Parent = u243.Torso
                                }):Play();
                            else
                                shared.sfx({
                                    Volume = 1,
                                    SoundId = ({ "rbxassetid://75653349394278", "rbxassetid://73804785943332" })[math.random(1, 2)],
                                    Parent = u243.Torso
                                }):Play();
                            end;

                            v369:Play();
                        end;
                    end);
                    table.insert(u242, v370);

                    for _, descendant in pairs(u243:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.CanCollide = false;
                            descendant.CanTouch = false;
                            descendant.CanQuery = false;
                            descendant.CollisionGroup = "untouchable";
                        end;
                    end;

                    table.insert(u242, char.ChildAdded:Connect(function(p371) -- Line: 2822
                        -- upvalues: u367 (ref)
                        if p371.Name ~= "RecentM1Hit" then
                            local _ = p371.Name == "BeingGrabbed";

                            return;
                        end;

                        local _ = p371.Value;
                        u367 = p371;
                    end));
                    table.insert(u242, PrimaryPart.ChildAdded:Connect(function(u372) -- Line: 2842
                        -- upvalues: u367 (ref), u243 (ref), PrimaryPart (copy)
                        if u372.Name == "dodgevelocity" then
                            if u367 then
                                return;
                            end;

                            task.wait(0.1);
                            local u373 = u372:Clone();
                            u373.Velocity = u372.Velocity;
                            u373.Parent = u243.PrimaryPart;
                            local u374 = nil;
                            u374 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 2850
                                -- upvalues: u372 (copy), u373 (copy), u374 (ref), u243 (ref), PrimaryPart (ref)
                                if not u372.Parent then
                                    u373:Destroy();

                                    return u374:Disconnect();
                                end;

                                if not (u243 and u243.PrimaryPart) then
                                    return u374:Disconnect();
                                end;

                                u373.Velocity = u372.Velocity * 1.1;
                                local v375 = {
                                    PrimaryPart.CFrame:GetComponents(),
                                    u243.PrimaryPart.Position.X,
                                    u243.PrimaryPart.Position.Y,
                                    u243.PrimaryPart.Position.Z
                                };
                                local CFrame_new_ret = CFrame.new(unpack(v375));
                                u243.PrimaryPart.CFrame = CFrame_new_ret;
                            end);
                        end;
                    end));

                    local function m1splaying(p376) -- Line: 2869
                        -- upvalues: u365 (ref), u364 (ref)
                        for i, v in pairs(u365) do
                            if v.IsPlaying and (v.TimePosition < (u364[i] or 1) or p376) then
                                return true;
                            end;
                        end;

                        return false;
                    end;

                    local function m1() -- Line: 2880
                        -- upvalues: m1splaying (copy), u250 (ref), u365 (ref), u361 (ref), u363 (ref), u362 (copy), u259 (ref), u285 (ref), u243 (ref), u251 (ref), u242 (copy), u249 (ref), char (copy), Shared (ref), smartEmit (ref)
                        if m1splaying() then
                            return;
                        end;

                        if tick() - u250 < 2 then
                            return;
                        end;

                        local v377 = u365[u361];

                        if u361 == #u365 then
                            for _, v in pairs(u365) do
                                v:Stop();
                            end;
                        end;

                        v377:Play();

                        if u363 then
                            u363(true);
                        end;

                        local u378 = u362[u361];
                        local v379 = u378[1];

                        if u259 ~= "Default" then
                            v379 = u285.M1Sfx[u361];
                        end;

                        shared.sfx({
                            Volume = 1.35,
                            SoundId = v379,
                            Parent = u243.Torso
                        }):Play();
                        u251 = tick();
                        local MarkerReachedSignal = v377:GetMarkerReachedSignal("hitreg");
                        table.insert(u242, MarkerReachedSignal:Once(function() -- Line: 2911
                            -- upvalues: u249 (ref), u363 (ref), u243 (ref), char (ref), Shared (ref), u361 (ref), smartEmit (ref), u378 (copy), u259 (ref), u285 (ref)
                            local u380 = u249;
                            local Humanoid2 = u380.Humanoid;

                            if u363 then
                                u363(false);

                                if shared.OnScreen(u243.PrimaryPart.Position) and char == game.Players.LocalPlayer.Character then
                                    Shared.repfire({
                                        Effect = "Camshake",
                                        Intensity = 2
                                    });
                                end;

                                (function(p381, p382) -- Line: 2925, Name: sl
                                    -- upvalues: u380 (copy), char (ref), Shared (ref), u361 (ref), smartEmit (ref)
                                    local Attachment = Instance.new("Attachment");
                                    Attachment.Parent = u380.PrimaryPart or u380:FindFirstChild("Torso");
                                    Attachment.WorldCFrame = CFrame.new(Vector3.new(u380.PrimaryPart.Position.X, char.PrimaryPart.Position.Y, u380.PrimaryPart.Position.Z), char.PrimaryPart.Position);

                                    if p381 then
                                        Attachment.CFrame = Attachment.CFrame * p381;
                                    end;

                                    if p382 then
                                        Attachment.CFrame = CFrame.new();
                                    end;

                                    local v383 = Shared.script.Slashh:Clone();

                                    if p382 then
                                        local v384 = ({ 90, 0, 90 })[u361];
                                        v383.Rotation = NumberRange.new(v384, v384);
                                    end;

                                    v383.Parent = Attachment;
                                    smartEmit(v383, 1);
                                    game:GetService("Debris"):AddItem(Attachment, 1);
                                end)(nil, ({ 80, 80, 0 })[u361]);
                            end;

                            local v385 = u380:GetAttribute("LastReact") or "rbxassetid://10473653782";
                            local v386 = { "rbxassetid://10473653782", "rbxassetid://10473654583", "rbxassetid://10473655082", "rbxassetid://10473655645" };

                            for _, v in pairs(Humanoid2:GetPlayingAnimationTracks()) do
                                if v.Animation and table.find(v386, v.Animation.AnimationId) then
                                    v:Stop();
                                end;
                            end;

                            local AnimationPlayer = require(u380.CharacterHandler:WaitForChild("AnimationPlayer"));

                            local function v388(p387) -- Line: 2980
                                -- upvalues: AnimationPlayer (copy), u380 (copy)
                                return AnimationPlayer.playAnimation(u380:FindFirstChild("Humanoid"), p387);
                            end;

                            table.remove(v386, table.find(v386, v385));
                            local v389 = v386[Random.new():NextInteger(1, #v386)];
                            local v390 = v388(v389);
                            v390.Priority = Enum.AnimationPriority.Idle;
                            u380:SetAttribute("LastReact", v389);
                            local v391 = workspace:GetServerTimeNow() - (u380:GetAttribute("LastSkill") or 0) > 1 and 1.5 or 0.5;

                            if not (u380:FindFirstChild("Ragdoll") or (u380:GetAttribute("NoUp") or (u380:GetAttribute("Blocking") or v391 ~= 1.5))) then
                                v390:Play();
                            end;

                            if not u380:GetAttribute("Blocking") then
                                local v392 = u378[2];

                                if u259 ~= "Default" then
                                    v392 = u285.HitSfx[u361];
                                end;

                                shared.sfx({
                                    SoundId = v392,
                                    Volume = v391,
                                    Parent = u380.Torso
                                }):Play();
                            end;

                            return v390;
                        end));
                        u361 = u361 + 1;

                        if u361 >= #u365 + 1 then
                            u361 = 1;
                            u250 = tick();
                        end;
                    end;

                    local BodyGyro = Instance.new("BodyGyro");
                    table.insert(u242, BodyGyro);
                    BodyGyro.MaxTorque = Vector3.new(40000, 40000, 40000);
                    BodyGyro.Parent = Shared.script;
                    BodyGyro.D = 250;
                    local v393 = PrimaryPart.CFrame * CFrame.new(-5, 0, 0);

                    if not v240 then
                        clap(v393.Position);
                        u243:PivotTo(v393);
                    end;

                    u243.PrimaryPart.Anchored = false;
                    u243.Humanoid:ChangeState(Enum.HumanoidStateType.Landed);
                    u243.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true);
                    u243.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);

                    repeat
                        task.wait();
                    until not char:FindFirstChild("DoingEmote");

                    if v356 then
                        v356:Stop();
                    end;

                    if u355 then
                        u355:Stop();
                    end;

                    for _, v in pairs(u244) do
                        ts:Create(v, TweenInfo.new(1), {
                            Volume = 0
                        }):Play();
                    end;

                    local function find_death() -- Line: 3059
                        -- upvalues: m1splaying (copy), u253 (copy), char (copy), u243 (ref), u256 (ref)
                        if m1splaying() then
                            return;
                        end;

                        for i, v in pairs(u253) do
                            if v.Parent and (v.Parent ~= char and not (v.Parent:FindFirstChild("RootAnchor") or v.Parent:FindFirstChild("nonetworkownership"))) then
                                local magnitude = (v.Velocity * Vector3.new(1, 0, 1)).magnitude;
                                local v394 = (v.Parent:FindFirstChild("RootAnchor") or v.Parent:FindFirstChild("Freeze")) and true or false;

                                if not (v.Parent:GetAttribute("LimbsExploded") or (v.Parent:GetAttribute("BreakJointed") or (v394 or (v.Parent:FindFirstChild("DelayRespawn") or ((v.Position - u243.PrimaryPart.Position).magnitude >= 40 or (magnitude >= 0.3 or v.Parent:GetAttribute("supplexed"))))))) then
                                    u256 = v.Parent;

                                    return true;
                                end;
                            else
                                u253[i] = nil;
                            end;
                        end;
                    end;

                    local Heartbeat = game:GetService("RunService").Heartbeat;
                    table.insert(u242, Heartbeat:Connect(function() -- Line: 3079
                        -- upvalues: PrimaryPart (copy), char (copy), u243 (ref), sd (copy), u352 (ref), u354 (copy), u255 (ref), u367 (ref), BodyGyro (copy), u250 (ref), m1splaying (copy), u285 (ref), clap (copy), u249 (ref), m1 (copy), u256 (ref), find_death (copy), u252 (ref), u251 (ref), u257 (ref), Shared (ref), u361 (ref), u241 (ref), u258 (ref), Humanoid (copy)
                        if not (PrimaryPart.Parent and (char.Parent and (u243.Parent and (u243.PrimaryPart and u243.PrimaryPart.Parent)))) then
                            return sd();
                        end;

                        if u352 then
                            u243:PivotTo(PrimaryPart.CFrame);

                            for i, v in pairs(u354) do
                                if i.Speed ~= v.Speed then
                                    i:AdjustSpeed(v.Speed);
                                end;

                                if i.TimePosition < v.TimePosition then
                                    i.TimePosition = v.TimePosition;
                                end;

                                if not v.IsPlaying then
                                    i:Stop();
                                end;
                            end;

                            return;
                        end;

                        local Attribute = game.Players.LocalPlayer:GetAttribute("S_CompanionDisable");

                        if game.Players.LocalPlayer.Character == char then
                            Attribute = nil;
                        end;

                        local v395 = 16;
                        local v396 = false;
                        local Position = (PrimaryPart.CFrame * CFrame.new(u255 * 5, 0, 0)).Position;
                        local v397 = u367;

                        if u367 and (u367.Parent and not Attribute) then
                            local Value = u367.Value;

                            if Value then
                                local Humanoid2 = Value:FindFirstChild("Humanoid");

                                if Humanoid2 and Humanoid2.Health <= 0 then
                                    v397.Value = nil;
                                    v397:Destroy();

                                    return;
                                end;

                                local PrimaryPart2 = Value.PrimaryPart;

                                if PrimaryPart2 then
                                    BodyGyro.CFrame = CFrame.new(u243.PrimaryPart.Position, (Vector3.new(PrimaryPart2.Position.X, u243.PrimaryPart.Position.Y, PrimaryPart2.Position.Z)));
                                    BodyGyro.Parent = u243.PrimaryPart;

                                    if not (Value:FindFirstChild("Ragdoll") or Value:FindFirstChild("BeingLaunched")) then
                                        if tick() - u250 > 2 or m1splaying(true) then
                                            Position = PrimaryPart2.Position + (PrimaryPart2.Position - Position).Unit * -4;
                                            v396 = true;
                                        end;

                                        local magnitude = (PrimaryPart2.Position - u243.PrimaryPart.Position).magnitude;

                                        if u285.canswap and not (Attribute or (magnitude < 30 or Value:GetAttribute("Blocking"))) then
                                            u250 = 0;
                                            local v398 = PrimaryPart2.CFrame * CFrame.new(0, 0, -7);
                                            local CFrame_lookAlong_ret = CFrame.lookAlong(v398.Position, v398.LookVector * Vector3.new(1, 0, 1));
                                            clap(CFrame_lookAlong_ret.Position);
                                            clap(u243.PrimaryPart.Position, true);
                                            u243:PivotTo(CFrame_lookAlong_ret);
                                        end;

                                        if magnitude <= 6 and not Attribute then
                                            u249 = Value;
                                            m1();

                                            if Value:GetAttribute("Blocking") then
                                                v397:Destroy();
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        elseif u256 or not find_death() then
                            if u256 and not u252 then
                                if not (u256.PrimaryPart and u285.KillFunction) then
                                    warn("here");
                                    u256 = nil;

                                    return;
                                end;

                                local v399 = u256;
                                local PrimaryPart2 = v399.PrimaryPart;
                                Position = PrimaryPart2.Position + (PrimaryPart2.Position - u243.PrimaryPart.Position).Unit * -3;
                                v396 = true;

                                if (u243.PrimaryPart.Position - PrimaryPart2.Position).magnitude <= 5 and not u252 then
                                    v399:SetAttribute("supplexed", true);
                                    u252 = true;
                                    u251 = tick();
                                    u257 = true;
                                    v399:SetAttribute("ClonedCharS", true);
                                    local u400 = v399:Clone();
                                    task.delay(5, function() -- Line: 3173
                                        -- upvalues: u400 (copy)
                                        if u400 then
                                            u400:Destroy("");
                                        end;
                                    end);
                                    u400.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);
                                    u400.Parent = u243.Parent;
                                    u400.Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp);
                                    u400.Humanoid.PlatformStand = false;

                                    for i = 1, 5 do
                                        local RagdollRootWeld = u400.PrimaryPart:FindFirstChild("RagdollRootWeld");
                                        local v401;

                                        if RagdollRootWeld then
                                            RagdollRootWeld:Destroy();
                                            v401 = i;
                                        else
                                            v401 = i;
                                        end;
                                    end;

                                    for i = 1, 10 do
                                        local Weld = u400.Head:FindFirstChild("Weld");
                                        local v402;

                                        if Weld and Weld:GetAttribute("RagWeld") then
                                            Weld:Destroy();
                                            v402 = i;
                                        else
                                            v402 = i;
                                        end;
                                    end;

                                    local Ragdoll = u400:FindFirstChild("Ragdoll");

                                    if Ragdoll then
                                        Ragdoll:Destroy();
                                    end;

                                    u400:PivotTo(CFrame.new(0, 10000, 0));
                                    local v403 = game.StarterPlayer.StarterCharacter.HumanoidRootPart.RootJoint:Clone();
                                    v403.Part0 = u400.PrimaryPart;
                                    v403.Part1 = u400.Torso;
                                    local v404 = u400.PrimaryPart:FindFirstChild(v403.Name);

                                    if v404 then
                                        v404:Destroy();
                                    end;

                                    v403.Parent = u400.PrimaryPart;

                                    for _, child in pairs(game.StarterPlayer.StarterCharacter.Torso:GetChildren()) do
                                        if child:IsA("Motor6D") then
                                            local v405 = child:Clone();
                                            v405.Part0 = u400[child.Part0.Name];
                                            v405.Part1 = u400[child.Part1.Name];
                                            local v406 = u400.Torso:FindFirstChild(v405.Name);

                                            if v406 then
                                                v406:Destroy();
                                            end;

                                            v405.Parent = u400.Torso;
                                        end;
                                    end;

                                    for _, descendant in pairs(u400:GetDescendants()) do
                                        if descendant:IsA("BasePart") then
                                            descendant.Anchored = false;
                                            descendant.CollisionGroup = "untouchable";
                                        end;
                                    end;

                                    if u285.KillFunction then
                                        u285.KillFunction(u400, v399);
                                    end;
                                end;
                            else
                                if BodyGyro.Parent ~= Shared.script and not m1splaying(true) then
                                    BodyGyro.Parent = Shared.script;
                                end;

                                u361 = 1;
                                u367 = nil;

                                if (u243.PrimaryPart.Position - (PrimaryPart.CFrame * CFrame.new(1, 0, 0)).Position).magnitude < (u243.PrimaryPart.Position - (PrimaryPart.CFrame * CFrame.new(-1, 0, 0)).Position).magnitude then
                                    u255 = 1;
                                else
                                    u255 = -1;
                                end;
                            end;
                        end;

                        if u241 then
                            if (u241.IsPlaying or u367 and v396) and (not m1splaying(true) and tick() - u251 > 0.5) then
                                if not u258.IsPlaying then
                                    u258:Play();
                                end;

                                v395 = 16 + (u367 and v396 and 16 or 12);
                            elseif u258.IsPlaying then
                                u258:Stop();
                                v395 = 16;
                            else
                                v395 = 16;
                            end;
                        end;

                        Humanoid.WalkSpeed = v395;

                        if not u257 then
                            Humanoid:MoveTo(Position);
                        end;
                    end));

                    return CONTINUE;
                end;
            end,

            AuraBind = function(p407, p408, p409, p410) -- Line: 3273, Name: AuraBind
                -- upvalues: aurabind (copy), CONTINUE (copy)
                aurabind(p407.bind, p407.char, p407.model);

                return CONTINUE;
            end,

            ShermyBind = function(p411, p412, p413, p414) -- Line: 3282, Name: ShermyBind
                -- upvalues: shermybind (copy), CONTINUE (copy)
                shermybind(p411.bind, p411.char, p411.model);

                return CONTINUE;
            end,

            BlinkEmote = function(u415, p416, p417, p418) -- Line: 3291, Name: BlinkEmote
                -- upvalues: plr (copy), ts (copy), incam (copy), CONTINUE (copy)
                local u419 = plr.Character == u415.char;
                local PrimaryPart = u415.char.PrimaryPart;
                local char = u415.char;
                local bind = u415.bind;
                local u420 = { "rbxassetid://128266708335736", "rbxassetid://98480479919802", "rbxassetid://83688076191030", "rbxassetid://85568483940067", "rbxassetid://75629359313261", "rbxassetid://140499400846349", "rbxassetid://82852810153524", "rbxassetid://106430030274684", "rbxassetid://110660205183796", "rbxassetid://86978776191540", "rbxassetid://105073357413530", "rbxassetid://81419067295210", "rbxassetid://94316417025910", "rbxassetid://136059769446133", "rbxassetid://134139923878710", "rbxassetid://122810312782521", "rbxassetid://88817086365029", "rbxassetid://117939222804823", "rbxassetid://117473392186257", "rbxassetid://71492104699033", "rbxassetid://118054504721332" };
                local workspace_CurrentCamera = workspace.CurrentCamera;
                local u421;

                if u419 then
                    for i, v in pairs(u420) do
                        local ImageLabel = Instance.new("ImageLabel");
                        ImageLabel.Size = UDim2.new(0, 1, 0, 1);
                        ImageLabel.Image = v;
                        ImageLabel.Parent = plr.PlayerGui.MobileJunk;
                        u420[i] = ImageLabel;
                    end;

                    local u422 = nil;
                    task.spawn(function() -- Line: 3334
                        -- upvalues: u420 (copy), bind (copy), u422 (ref), ts (ref)
                        for _, v in pairs(u420) do
                            if not bind.Parent then
                                break;
                            end;

                            if u422 then
                                u422:Destroy();
                            end;

                            v.Size = UDim2.new(1, 0, 1, 0);
                            u422 = v;
                            task.wait(0.03);
                        end;

                        if not bind.Parent then
                            for _, v in pairs(u420) do
                                v:Destroy();
                            end;
                        end;

                        ts:Create(u422, TweenInfo.new(0.2), {
                            ImageTransparency = 1,
                            BackgroundTransparency = 1
                        }):Play();
                        game:GetService("Debris"):AddItem(u422, 0.2);
                    end);
                    u421 = Instance.new("ColorCorrectionEffect");
                    u421.Parent = game.Lighting;
                    ts:Create(workspace_CurrentCamera, TweenInfo.new(0.25), {
                        FieldOfView = (game.Players.LocalPlayer:GetAttribute("S_FOV") or 70) + 35
                    }):Play();
                    ts:Create(u421, TweenInfo.new(0.25), {
                        Brightness = -0.1,
                        TintColor = Color3.new(0.670588, 1, 0.694118)
                    }):Play();
                else
                    u421 = nil;
                end;

                local NinjaUlt = game.ReplicatedStorage.Resources.NinjaUlt;
                local u423 = nil;

                local function makerig() -- Line: 3365
                    -- upvalues: u423 (ref), NinjaUlt (copy), u415 (copy)
                    u423 = NinjaUlt.Clone_Rig:Clone();
                    u423.PrimaryPart = u423:FindFirstChild("HumanoidRootPart");
                    u423.PrimaryPart.Anchored = true;
                    u423:PivotTo(CFrame.new(1000, 1000, 1000));
                    u423.Parent = workspace.Thrown;
                    u423.Humanoid:ApplyDescription(u415.char.Humanoid:GetAppliedDescription());

                    for _, descendant in pairs(u423:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.CollisionGroup = "untouchable";

                            if descendant.Parent == u423 or descendant.Parent:IsA("Accessory") then
                                descendant.CanCollide = false;
                                descendant.CanTouch = false;
                                descendant.CanQuery = false;
                                descendant.CastShadow = false;
                                descendant.Transparency = 0;
                                descendant.Anchored = true;
                                descendant.Material = Enum.Material.Neon;
                            end;
                        end;
                    end;

                    for _, descendant in pairs(u423.Head:GetDescendants()) do
                        if descendant:IsA("Decal") or descendant:IsA("Texture") then
                            descendant:Destroy();
                        end;
                    end;
                end;

                if u419 then
                    makerig();
                end;

                local function convert_rgb_to_vertex(p424) -- Line: 3397
                    return Vector3.new(p424.R, p424.G, p424.B);
                end;

                local u425 = nil;
                local u426 = tick() + 1;
                local u427 = 1;

                local function changecolor(p428) -- Line: 3404
                    -- upvalues: ts (ref), u425 (ref)
                    ts:Create(u425, TweenInfo.new(0.8), {
                        Value = p428
                    }):Play();
                end;

                u425 = Instance.new("Color3Value");
                u425.Value = Color3.fromRGB(105, 255, 5);
                local u429 = {
                    Color3.new(0.0313725, 1, 0.917647),
                    Color3.new(0.701961, 0.454902, 1),
                    Color3.new(1, 0.0784314, 0.909804),
                    Color3.new(1, 0.0470588, 0.0627451),
                    Color3.new(0.411765, 1, 0.0196078)
                };
                local u430 = {};

                local function u431() -- Line: 3420
                    -- upvalues: u421 (ref), u419 (copy), ts (ref), workspace_CurrentCamera (copy), u425 (ref), u423 (ref), u430 (copy)
                    if u421 then
                        u421:Destroy();
                    end;

                    if u419 then
                        ts:Create(workspace_CurrentCamera, TweenInfo.new(0.25), {
                            FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70
                        }):Play();
                    end;

                    u425:Destroy();

                    if u423 then
                        u423:Destroy();
                    end;

                    for _, v in pairs(u430) do
                        v:Destroy();
                    end;
                end;

                local TweenInfo_new_ret = TweenInfo.new(0.325, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0.325);
                local TweenInfo_new_ret2 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.5);
                local u432 = {
                    FillTransparency = 1
                };
                local u433 = {
                    Transparency = 1
                };
                local u434 = nil;
                u434 = shared.loop(function() -- Line: 3442
                    -- upvalues: bind (copy), char (copy), PrimaryPart (copy), u431 (copy), u434 (ref), u426 (ref), u427 (ref), u429 (copy), ts (ref), u425 (ref), plr (ref), incam (ref), u423 (ref), makerig (copy), TweenInfo_new_ret (copy), u432 (copy), u430 (copy), TweenInfo_new_ret2 (copy), u433 (copy), u415 (copy)
                    if not (bind and (bind.Parent and (char and (PrimaryPart and (char.Parent and PrimaryPart.Parent))))) then
                        u431();

                        return u434();
                    end;

                    if tick() - u426 > 0 then
                        u426 = tick() + (u427 == 5 and 1 or 0.7);
                        local v435 = u429[u427];
                        ts:Create(u425, TweenInfo.new(0.8), {
                            Value = v435
                        }):Play();
                        u427 = u427 + 1;

                        if u427 >= 6 then
                            u427 = 1;
                        end;
                    end;

                    local v436 = plr.Character and plr.Character.PrimaryPart;
                    local v437 = v436 and incam(PrimaryPart.Position) and (PrimaryPart.Position - v436.Position).magnitude <= 20;

                    if PrimaryPart.Velocity.Magnitude > 1 and v437 then
                        if not u423 then
                            makerig();

                            if not (bind.Parent and (char.Parent and PrimaryPart.Parent)) then
                                return;
                            end;
                        end;

                        local v438 = u423:Clone();
                        local Highlight = Instance.new("Highlight");
                        Highlight.FillColor = u425.Value;
                        Highlight.FillTransparency = 0.5;
                        Highlight.OutlineTransparency = 1;
                        Highlight.Parent = v438;
                        Highlight.Adornee = v438;
                        game.Debris:AddItem(v438, 0.65);
                        v438.Parent = workspace.Thrown;
                        ts:Create(Highlight, TweenInfo_new_ret, u432):Play();
                        v438:PivotTo(char.PrimaryPart.CFrame * CFrame.new(0, 0, 0.35));
                        v438.HumanoidRootPart:Destroy();
                        table.insert(u430, v438);

                        for _, child in pairs(v438:GetChildren()) do
                            if child:IsA("Accessory") then
                                local v439 = child:FindFirstChildOfClass("Part");
                                local v440 = char:FindFirstChild("FakeHead") and char.FakeHead:FindFirstChild("#ACCESSORY_" .. child.Name);

                                if v439 and v440 then
                                    v439.CFrame = (v440:FindFirstChildOfClass("Part") or v439).CFrame;
                                    v439.Color = Highlight.FillColor;
                                    ts:Create(v439, TweenInfo_new_ret2, u433):Play();

                                    if v439:IsA("FileMesh") or v439:IsA("SpecialMesh") then
                                        local FillColor = Highlight.FillColor;
                                        v439.VertexColor = Vector3.new(FillColor.R, FillColor.G, FillColor.B);
                                    end;
                                end;
                            elseif child:IsA("BasePart") then
                                local v441 = u415.char:FindFirstChild(child.Name);

                                if v441 then
                                    child.Color = Highlight.FillColor;
                                    child.CFrame = v441.CFrame;
                                    ts:Create(child, TweenInfo_new_ret2, u433):Play();
                                end;
                            end;
                        end;
                    end;

                    task.wait(0.075);
                end, u419 and 60 or 30);

                return CONTINUE;
            end,

            FrozenLock = function(p442, p443, p444, p445) -- Line: 3510, Name: FrozenLock
                -- upvalues: emulateEnvironment (copy), Shared (copy), ts (copy), smartEmit (copy), Able (copy), QuickFX (copy), PlayAttachment (copy), legacy (copy), CONTINUE (copy)
                local hit = p442.hit;
                local lock = p442.lock;
                local PrimaryPart = hit.PrimaryPart;
                local v446 = PrimaryPart.CFrame:toObjectSpace(lock.PrimaryPart.CFrame);
                local IceMeteor = game.ReplicatedStorage.Resources.IceMeteor;
                local u447, u448 = emulateEnvironment(IceMeteor, {}, 15);
                local CFrameValue = Instance.new("CFrameValue");
                local workspace_Thrown = workspace.Thrown;
                local g_QuickWeldNew = Shared.g_QuickWeldNew;
                local PrimaryPart2 = hit.PrimaryPart;
                local task_wait = task.wait;
                CFrameValue.Value = v446;
                ts:Create(CFrameValue, TweenInfo.new(1, Enum.EasingStyle.Quad), {
                    Value = CFrame.new(0, -3, 0)
                }):Play();

                local function FirstEvent() -- Line: 3529
                    -- upvalues: hit (copy), ts (ref), lock (copy), smartEmit (ref)
                    for _, descendant in pairs(hit:GetDescendants()) do
                        if descendant:IsA("Sound") and (descendant:HasTag("UltimateMusic") and not descendant:GetAttribute("Marked")) then
                            ts:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Volume = 0
                            }):Play();
                            game:GetService("Debris"):AddItem(descendant, 1);
                        end;
                    end;

                    local Lock = lock:FindFirstChild("Lock");
                    game:GetService("TweenService"):Create(Lock.PointLight, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                        Brightness = 9.5
                    }):Play();

                    for _, descendant in pairs(Lock.Charge:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));

                            if descendant:GetAttribute("EmitDuration") then
                                task.spawn(function() -- Line: 3546
                                    -- upvalues: descendant (copy)
                                    descendant.Enabled = true;
                                    task.wait(descendant:GetAttribute("EmitDuration"));
                                    descendant.Enabled = false;
                                end);
                            end;
                        end;
                    end;
                end;

                local function Boom() -- Line: 3564
                    -- upvalues: QuickFX (ref), u447 (copy), u448 (copy), lock (copy), PlayAttachment (ref), legacy (ref), workspace_Thrown (copy), g_QuickWeldNew (copy), task_wait (copy)
                    PlayAttachment((QuickFX({
                        FX = u447.FlakeSummon,
                        Maid = u448._maid,
                        Anchor = lock.Cube.CFrame
                    })));
                    local TweenService = game:GetService("TweenService");
                    local Lock = lock:FindFirstChild("Lock");

                    if Lock then
                        TweenService:Create(Lock.PointLight, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                            Brightness = 2
                        }):Play();
                    end;

                    local meshemit = require(legacy.meshemit);
                    local v449 = u448._maid:give(u447.summon:Clone());
                    v449:PivotTo(lock.PrimaryPart.CFrame * CFrame.new(-0.014759063720703125, 6.6, -6.318353652954102) * CFrame.Angles(1.5707963267948966, 0, 0));
                    v449.Parent = workspace_Thrown;

                    for _, child in v449:GetChildren() do
                        meshemit(child.Start);
                    end;

                    local v450 = g_QuickWeldNew({
                        FX = u447.Flake,
                        Maid = u448._maid,
                        P = lock.Snowflake
                    });
                    v450.PointLight.Brightness = 5;
                    TweenService:Create(v450.PointLight, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Brightness = 1
                    }):Play();
                    task_wait(1.4);
                    PlayAttachment((QuickFX({
                        FX = u447.LockEnd,
                        Maid = u448._maid,
                        Anchor = lock.PrimaryPart.CFrame * CFrame.new(0.286346435546875, 0.5, -20.092927932739258) * CFrame.Angles(0, 0, 0)
                    })));
                end;

                local function Inside() -- Line: 3595
                    -- upvalues: QuickFX (ref), u447 (copy), u448 (copy), PrimaryPart2 (copy), PlayAttachment (ref)
                    PlayAttachment((QuickFX({
                        FX = u447.FlakeHit,
                        Maid = u448._maid,
                        Anchor = PrimaryPart2.CFrame * CFrame.new(-0.1157989501953125, -0.26137709617614746, 0.26779651641845703)
                    })));
                end;

                task.spawn(function() -- Line: 3556, Name: AuraEvent
                    -- upvalues: g_QuickWeldNew (copy), IceMeteor (copy), u448 (copy), lock (copy), Able (ref), task_wait (copy)
                    local v451 = g_QuickWeldNew({
                        FX = IceMeteor.Lock,
                        Maid = u448._maid,
                        P = lock.Cube,
                        C0 = CFrame.new(0, 0, -1)
                    });
                    Able({
                        On = true,
                        FX = v451
                    });
                    v451.Parent = lock;
                    task_wait(5);
                    Able({
                        On = false,
                        FX = v451
                    });
                end);
                task.delay(0.417, FirstEvent);
                task.delay(2.183, Boom);
                task.delay(8.017, Inside);
                local u452 = nil;
                u452 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 3606
                    -- upvalues: lock (copy), hit (copy), u452 (ref), PrimaryPart (copy), CFrameValue (copy)
                    if not (lock and (lock.Parent and (hit and hit.Parent))) then
                        return u452:Disconnect();
                    end;

                    lock:PivotTo(PrimaryPart.CFrame * CFrameValue.Value);
                end);
                task.delay(15, function() -- Line: 3611
                    -- upvalues: u452 (ref)
                    if u452 then
                        return u452:Disconnect();
                    end;
                end);

                return CONTINUE;
            end,

            IceSpawn = function(u453, p454, p455, p456) -- Line: 3620, Name: IceSpawn
                -- upvalues: emulateEnvironment (copy), ts (copy), rnum (copy), QuickFX (copy), PlayTween (copy), incam (copy), plr (copy), Shared (copy), LifeScale (copy), PlayAttachment (copy), CONTINUE (copy)
                local IceMeteor = game.ReplicatedStorage.Resources.IceMeteor;
                local u457, u458 = emulateEnvironment(IceMeteor, {}, 20);
                local TweenService = game:GetService("TweenService");
                local _ = workspace.Thrown;
                local task_wait = task.wait;
                Random.new();
                local LandTime = u453.LandTime;
                task.spawn(function() -- Line: 3635, Name: FirstEvent
                    -- upvalues: u453 (copy), rnum (ref), QuickFX (ref), IceMeteor (copy), u458 (copy), TweenService (copy), LandTime (copy), task_wait (copy), PlayTween (ref), incam (ref), plr (ref), Shared (ref), u457 (copy), LifeScale (ref), PlayAttachment (ref)
                    local Land = u453.Land;
                    local CFrame_new_ret = CFrame.new(Land * CFrame.new(rnum(-676, 676), 1000, rnum(-676, 676)).Position, Land.Position);
                    local u459 = QuickFX({
                        FX = IceMeteor.LockTotal,
                        Anchor = CFrame_new_ret * CFrame.Angles(1.5707963267948966, 0, 0),
                        Maid = u458._maid
                    });
                    local shared_sfx_ret = shared.sfx({
                        SoundId = "rbxassetid://79149979711140",
                        RollOffMinDistance = 100000,
                        RollOffMaxDistance = 1000000,
                        Parent = u459.PrimaryPart
                    });
                    shared_sfx_ret:Play();
                    local shared_sfx_ret2 = shared.sfx({
                        SoundId = "rbxassetid://88402137704380",
                        Volume = 0,
                        Looped = true,
                        RollOffMinDistance = 100000,
                        RollOffMaxDistance = 1000000,
                        Parent = u459.PrimaryPart
                    });
                    shared_sfx_ret2:Play();
                    local shared_sfx_ret3 = shared.sfx({
                        SoundId = "rbxassetid://110990709378709",
                        Volume = 0,
                        Looped = true,
                        RollOffMinDistance = 100000,
                        RollOffMaxDistance = 1000000,
                        Parent = u459.PrimaryPart
                    });
                    shared_sfx_ret3:Play();
                    TweenService:Create(shared_sfx_ret3, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                        Volume = 0.025
                    }):Play();
                    TweenService:Create(shared_sfx_ret2, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                        Volume = 0.1
                    }):Play();
                    TweenService:Create(u459.PrimaryPart, TweenInfo.new(LandTime, Enum.EasingStyle.Linear), {
                        CFrame = CFrame.new(Land.Position, CFrame_new_ret.Position) * CFrame.Angles(-1.5707963267948966, 0, 0)
                    }):Play();
                    task.delay(LandTime - 2.01, function() -- Line: 3707
                        -- upvalues: u459 (copy)
                        shared.sfx({
                            SoundId = "rbxassetid://123528694050740",
                            Volume = 0.375,
                            RollOffMinDistance = 100000,
                            RollOffMaxDistance = 1000000,
                            Parent = u459.PrimaryPart
                        }):Play();
                    end);
                    task_wait(LandTime);

                    for _, descendant in pairs(u459:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        elseif descendant:IsA("Beam") then
                            PlayTween(descendant, {
                                Time = 0.2,
                                EasingStyle = "Sine",
                                Goal = {
                                    Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                }
                            });
                            game.Debris:AddItem(descendant, 0.2);
                        elseif descendant:IsA("PointLight") then
                            TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                Brightness = 0
                            }):Play();
                        end;
                    end;

                    if incam(Land.Position) or (plr.Character.PrimaryPart.Position - Land.Position).magnitude <= 100 then
                        Shared.repfire({
                            Effect = "Camshake",
                            Intensity = 15,
                            Last = 1
                        });
                    end;

                    for i = 2, 6 do
                        Shared.repfire({
                            Effect = "Ground Crater",
                            Seed = math.random(1, 2000000000),
                            start = Land.Position + Vector3.new(0, 0.2, 0),
                            ["end"] = Vector3.new(0, -14, 0),
                            size = i,
                            sizemult = i * 0.25,
                            amount = i + 3,
                            nodebris = true,
                            notiles = true,
                            NoUpSmoke = true,
                            nosound = true,
                            stronger = {
                                size1 = 2,
                                size2 = 2,
                                speed1 = NumberRange.new(2, 30),
                                speed2 = NumberRange.new(1, 30)
                            },
                            nosmoke = true
                        });
                        local _ = i;
                    end;

                    u459["2"]:Destroy();
                    local v460 = QuickFX({
                        FX = u457.Explode,
                        Maid = u458._maid,
                        Anchor = Land * CFrame.new(0, 0.1, 0)
                    });
                    LifeScale({
                        Scale = 2,
                        FX = v460
                    });
                    v460:ScaleTo(2);
                    PlayAttachment(v460);
                    shared_sfx_ret:Destroy();
                    shared_sfx_ret3:Destroy();
                    shared_sfx_ret2:Destroy();
                end);

                return CONTINUE;
            end
        };
    end)(),
    (function(...) -- Line: 3778
        local Parent = script.Parent.Parent;
        local Shared = require(Parent.Shared);
        local Lib = require(Parent.Lib);
        local CONTINUE = Shared.CONTINUE;
        local ts = Shared.ts;
        local smartEmit = Shared.smartEmit;
        local legacy = Shared.legacy;
        local PlayMesh = Shared.PlayMesh;
        local LifeScale = Shared.LifeScale;
        local QuickFX = Shared.QuickFX;
        local PlayAttachment = Shared.PlayAttachment;
        local Able = Shared.Able;
        local emulateEnvironment = Shared.emulateEnvironment;

        return {
            Airstrike = function(u461, p462, p463, p464) -- Line: 3798, Name: Airstrike
                -- upvalues: ts (copy), Lib (copy), smartEmit (copy), CONTINUE (copy)
                local _ = u461.hit;
                local PrimaryPart = u461.char.PrimaryPart;
                local CarpetBomb = game.ReplicatedStorage.Resources.CarpetBomb;
                local TweenService = game:GetService("TweenService");
                local _ = workspace.Thrown;
                local _ = task.wait;
                Random.new();
                game:GetService("ReplicatedStorage");
                local TweenService2 = game:GetService("TweenService");
                local Debris = game:GetService("Debris");
                local RunService = game:GetService("RunService");
                local HighlightEmit = Lib.HighlightEmit;

                local function beam_emit_util(p465: userdata, u466: any, p467: any) -- Line: 3826
                    -- upvalues: TweenService2 (copy), RunService (copy), Debris (copy)
                    local u468 = p465:Clone();
                    u468.Parent = workspace.Thrown;
                    local v469 = p467 or u468.CFrame;

                    for _, descendant in u468:GetDescendants() do
                        if descendant:IsA("Beam") then
                            descendant.Enabled = true;
                            local u470 = {
                                Width0 = descendant.Width0,
                                Width1 = descendant.Width1,
                                TextureSpeed = descendant.TextureSpeed,
                                Brightness = descendant.Brightness,
                                LightEmission = descendant.LightEmission
                            };
                            local v471 = TweenService2:Create(descendant, TweenInfo.new(u466.Duration, Enum.EasingStyle[u466.Easing], Enum.EasingDirection[u466.EasingDirection]), u466.Properties);
                            v471:Play();
                            v471.Completed:Once(function() -- Line: 3854
                                -- upvalues: descendant (copy), u470 (copy)
                                descendant.Enabled = false;

                                for i, v in u470 do
                                    descendant[i] = v;
                                end;
                            end);
                        end;
                    end;

                    if u466.ShouldTweenPosition or u466.ShouldTweenPosition == nil then
                        TweenService2:Create(u468, TweenInfo.new(u466.Duration, Enum.EasingStyle[u466.Easing], Enum.EasingDirection[u466.EasingDirection]), {
                            Position = (v469 * u466.Offset).Position
                        }):Play();
                    end;

                    local u472 = 0;
                    local u473 = nil;
                    u473 = RunService.Heartbeat:Connect(function(p474) -- Line: 3876
                        -- upvalues: u466 (copy), u468 (copy), u472 (ref), u473 (ref)
                        if u466.ShouldTweenRotation or u466.ShouldTweenRotation == nil then
                            local v475 = u468;
                            v475.CFrame = v475.CFrame * CFrame.Angles(0, 0, (math.rad(u466.RotationSpeed)));
                        end;

                        u472 = u472 + p474;

                        if u472 > 5 and u473 then
                            u473:Disconnect();
                        end;
                    end);
                    Debris:AddItem(u468, 5);

                    return u468;
                end;

                local mesh_emit = require(game.ReplicatedStorage.Resources.mesh_emit);
                local weld_spawner = require(game.ReplicatedStorage.Resources.weld_spawner);

                local function tweenscaler_util(p476: userdata, p477: userdata, p478: number) -- Line: 3901
                    -- upvalues: Debris (copy), TweenService2 (copy)
                    local Model = Instance.new("Model", workspace.Thrown);
                    p476.Parent = Model;
                    Debris:AddItem(Model, 5);
                    local NumberValue = Instance.new("NumberValue", Model);
                    NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 3908
                        -- upvalues: Model (copy), NumberValue (copy)
                        Model:ScaleTo(NumberValue.Value);
                    end);
                    TweenService2:Create(NumberValue, p477, {
                        Value = p478
                    }):Play();
                end;

                local function createAdvancedWeld(p479: userdata, p480: userdata, p481, p482: string?, p483: number?) -- Line: 3915
                    if p481 then
                        p480.CFrame = p479.CFrame * p481;
                    end;

                    local WeldConstraint = Instance.new("WeldConstraint");
                    WeldConstraint.Part0 = p479;
                    WeldConstraint.Part1 = p480;
                    WeldConstraint.Name = p482 or "AdvancedVFXWeld";
                    WeldConstraint.Parent = p479;

                    if p483 and p483 > 0 then
                        task.delay(p483, function() -- Line: 3937
                            -- upvalues: WeldConstraint (copy)
                            WeldConstraint:Destroy();
                        end);
                    end;

                    return WeldConstraint;
                end;

                local function explosion(p484) -- Line: 4006
                    -- upvalues: CarpetBomb (copy), mesh_emit (copy), smartEmit (ref), beam_emit_util (copy), tweenscaler_util (copy)
                    local v485 = p484 * CFrame.new(0, 0, 50);
                    local v486 = CarpetBomb.Explosion.Mesh.WindStomp:Clone();
                    smartEmit(mesh_emit.new(v486), v485 * CFrame.new(v486:GetAttribute("Offset")));
                    local v487 = CarpetBomb.Explosion.Mesh.WindDecal2:Clone();
                    smartEmit(mesh_emit.new(v487), v485 * CFrame.new(v487:GetAttribute("Offset")));
                    local v488 = CarpetBomb.Explosion.Mesh.ImpactShockwave:Clone();
                    smartEmit(mesh_emit.new(v488), v485 * CFrame.new(v488:GetAttribute("Offset")));
                    local Root = CarpetBomb.Explosion.Mesh.FullGBeams.Root;
                    Root.CFrame = p484;
                    tweenscaler_util(beam_emit_util(Root, {
                        RotationSpeed = 0,
                        Rotation = true,
                        Duration = 1.9,
                        Easing = "Sine",
                        EasingDirection = "Out",
                        Properties = {
                            Brightness = 0,
                            LightEmission = 1,
                            TextureSpeed = -0.15,
                            Width0 = 11,
                            Width1 = 33
                        },
                        Offset = CFrame.new(0, 11, 0)
                    }), TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), 2);
                    local ExplBeams = CarpetBomb.Explosion.Mesh.ExplBeams.ExplBeams;
                    ExplBeams.CFrame = p484;
                    tweenscaler_util(beam_emit_util(ExplBeams, {
                        RotationSpeed = 0,
                        Rotation = true,
                        Duration = 1.3,
                        Easing = "Sine",
                        EasingDirection = "Out",
                        Properties = {
                            Brightness = 0,
                            LightEmission = 1,
                            TextureSpeed = 0.8,
                            Width0 = 9,
                            Width1 = 76
                        },
                        Offset = CFrame.new(0, 11, 0)
                    }), TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), 2);
                end;

                local _ = PrimaryPart.Position;

                local function missile(p489) -- Line: 3945
                    -- upvalues: u461 (copy), HighlightEmit (copy), CarpetBomb (copy), beam_emit_util (copy), weld_spawner (copy), mesh_emit (copy)
                    local PrimaryPart2 = p489.PrimaryPart;
                    local Scale = u461.Scale;

                    local function grow(p490) -- Line: 3948
                        -- upvalues: Scale (copy)
                        if Scale then
                            if p490:IsA("Model") then
                                p490:ScaleTo(p490:GetScale() * Scale);

                                return p490;
                            end;

                            local Model = Instance.new("Model");
                            p490.Parent = Model;
                            Model.PrimaryPart = p490;
                            Model:ScaleTo(Scale);
                            p490.Parent = nil;
                            Model:Destroy();
                        end;

                        return p490;
                    end;

                    if not u461.NoHighlight then
                        HighlightEmit(PrimaryPart2.Parent, Color3.fromRGB(255, 255, 255), Color3.fromRGB(188, 188, 188), 0.3, Enum.HighlightDepthMode.Occluded, 0);
                    end;

                    local v491 = Scale and grow(CarpetBomb.Fall.Mesh.RunBeams:Clone()) or CarpetBomb.Fall.Mesh.RunBeams;
                    local v492 = beam_emit_util(v491, {
                        RotationSpeed = 0,
                        Rotation = true,
                        Duration = 3,
                        Easing = "Sine",
                        EasingDirection = "Out",
                        ShouldTweenPosition = false,
                        ShouldTweenRotation = false,
                        Properties = {
                            Brightness = 0,
                            LightEmission = 1,
                            TextureSpeed = 0.5,
                            Width0 = 2 * (Scale or 1),
                            Width1 = 8 * (Scale or 1)
                        },
                        Offset = CFrame.new(0, 0, -0)
                    });

                    if Scale then
                        v491:Destroy();
                    end;

                    local v493 = CFrame.new(0, 0, 0) * CFrame.Angles(-1.5707963267948966, 0, 0);
                    weld_spawner.createAdvancedWeld(PrimaryPart2.Parent.Circle, v492, v493, "SwirlBeamsWeld", 3);
                    local v494 = grow(CarpetBomb.Fall.Mesh.RingMesh:Clone());
                    local v495 = mesh_emit.new(v494):EmitRate(7, 2, PrimaryPart2.Parent.Circle);
                    local v496 = grow(CarpetBomb.Fall.Mesh.ImpactShockwave:Clone());

                    return mesh_emit.new(v496):EmitRate(3, 2, PrimaryPart2.Parent.Circle), v495;
                end;

                for i = 1, 1 do
                    local From = u461.From;

                    if u461.Plane and u461.Plane.PrimaryPart then
                        local _ = u461.Plane:GetPivot() * CFrame.new(0, 3, 0);
                        From = u461.Plane.PrimaryPart.Position;
                        u461.Plane.PrimaryPart.Anchored = true;
                    end;

                    local To = u461.To;
                    local u497 = CarpetBomb.Bomb:Clone();

                    if u461.Scale then
                        u497:ScaleTo(u497:GetScale() * u461.Scale);
                    end;

                    local _ = u461.NoHighlight or not Instance.new("Highlight", u497);
                    local v498 = CFrame.new(From, To.Position) * CFrame.Angles(1.5707963267948966, 0, 0);
                    game.Debris:AddItem(u497, 5);
                    u497:PivotTo(v498 * CFrame.new(0, 0, -13));
                    u497.Parent = game.Workspace.Thrown;
                    local _ = (u497:GetPivot().Position - To.Position).Magnitude;
                    local explosiontime = u461.explosiontime;
                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local u499 = Destruction.RideKeep(To);
                    local CFrame_new_ret = CFrame.new(To.Position, To.Position + v498.LookVector * 100000);
                    local v500, v501 = Destruction.RidePart(To.Position);

                    if v500 and v501 then
                        local CFrameValue = Instance.new("CFrameValue");
                        CFrameValue.Value = u497.PrimaryPart.CFrame;
                        game.Debris:AddItem(CFrameValue, explosiontime + 1);
                        TweenService:Create(CFrameValue, TweenInfo.new(explosiontime, Enum.EasingStyle.Linear), {
                            Value = CFrame_new_ret
                        }):Play();
                        Destruction.RideFollow(u497.PrimaryPart, CFrameValue, v500, v501:Inverse(), explosiontime);
                    else
                        TweenService:Create(u497.PrimaryPart, TweenInfo.new(explosiontime, Enum.EasingStyle.Linear), {
                            CFrame = CFrame_new_ret
                        }):Play();
                    end;

                    local u502 = nil;
                    local u503 = nil;
                    task.spawn(function() -- Line: 4105
                        -- upvalues: u502 (ref), u503 (ref), missile (copy), u497 (copy)
                        local v504, v505 = missile(u497);
                        u502 = v504;
                        u503 = v505;
                    end);
                    task.spawn(function() -- Line: 4109
                        -- upvalues: explosiontime (copy), u461 (copy), explosion (copy), Destruction (copy), u499 (copy), u497 (copy), u502 (ref), u503 (ref)
                        task.wait(explosiontime);

                        if not u461.NoExplosion then
                            explosion(Destruction.RideGet(u499) * CFrame.Angles(0, 0, 0));
                        end;

                        game.Debris:AddItem(u497, 0.0065);

                        if u502 then
                            u502:Disconnect();
                            u503:Disconnect();
                        end;
                    end);
                    local _ = i;
                end;

                return CONTINUE;
            end,

            IceSpear = function(u506, p507, p508, p509) -- Line: 4128, Name: IceSpear
                -- upvalues: emulateEnvironment (copy), ts (copy), PlayAttachment (copy), QuickFX (copy), PlayMesh (copy), Shared (copy), Able (copy), legacy (copy), smartEmit (copy), CONTINUE (copy)
                local char = u506.char;
                local _ = u506.hit;
                local PrimaryPart = char.PrimaryPart;
                local IceSpear = game.ReplicatedStorage.Resources.IceSpear;
                local u510, u511 = emulateEnvironment(IceSpear, {}, 10);
                local TweenService = game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                local Random_new_ret = Random.new();
                local u512 = ts;
                local u513 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == u506.id then
                        u513 = v;
                        break;
                    end;
                end;

                if u506.explode then
                    task.spawn(function() -- Line: 4154, Name: Explode
                        -- upvalues: u512 (copy), task_wait (copy), IceSpear (copy), workspace_Thrown (copy), PlayAttachment (ref), Random_new_ret (copy), u506 (copy), QuickFX (ref), u510 (copy), u511 (copy), PlayMesh (ref)
                        local function IceShard(u514) -- Line: 4156
                            -- upvalues: u512 (ref), task_wait (ref), IceSpear (ref), workspace_Thrown (ref), PlayAttachment (ref), Random_new_ret (ref)
                            local u515, u516 = require(game.ReplicatedStorage.Destruction).RidePart(u514.Position);
                            local u517 = setmetatable({}, {
                                __mode = "k"
                            });

                            local function shardTween(p518, p519, p520) -- Line: 4159
                                -- upvalues: u515 (copy), u517 (copy), u516 (copy), u512 (ref)
                                local Destruction = require(game.ReplicatedStorage.Destruction);
                                local v521, v522;

                                if Destruction.RideStuck then
                                    v521, v522 = Destruction.RideStuck(p518);
                                else
                                    v521 = nil;
                                    v522 = nil;
                                end;

                                if not (v521 or (not u515 or u517[p518])) then
                                    local v523 = Destruction.RideFrame(u515);

                                    if v523 and Destruction.RidePart((v523 * u516:Inverse() * p520).Position) then
                                        v521 = u515;
                                        v522 = u516;
                                    end;
                                end;

                                u517[p518] = true;

                                if not (v521 and v522) then
                                    u512:Create(p518, p519, {
                                        CFrame = p520
                                    }):Play();

                                    return;
                                end;

                                local CFrameValue = Instance.new("CFrameValue");
                                CFrameValue.Value = p518.CFrame;
                                u512:Create(CFrameValue, p519, {
                                    Value = p520
                                }):Play();
                                Destruction.RideFollow(p518, CFrameValue, v521, v522:Inverse(), p519.Time);
                                game.Debris:AddItem(CFrameValue, p519.Time + 1);
                            end;

                            ({}).Flipbook = function(u524, u525, u526) -- Line: 4184, Name: Flipbook
                                -- upvalues: task_wait (ref)
                                if u524 then
                                    task.spawn(function() -- Line: 4186
                                        -- upvalues: u525 (copy), u524 (copy), task_wait (ref), u526 (copy)
                                        for _, v in ipairs(u525) do
                                            if u524.Decal then
                                                u524.Decal.Texture = v;
                                                task_wait(u526 / #u525);
                                            end;
                                        end;
                                    end);
                                end;
                            end;

                            local v527 = IceSpear.Fx:Clone();
                            v527.CFrame = CFrame.new(u514.Position) * CFrame.new(0, 0, 0);
                            v527.Parent = workspace_Thrown;
                            PlayAttachment(v527);
                            game.Debris:AddItem(v527, 3);
                            local u528 = {};
                            task.spawn(function() -- Line: 4206
                                -- upvalues: IceSpear (ref), u514 (copy), workspace_Thrown (ref), u528 (copy), Random_new_ret (ref), task_wait (ref), shardTween (copy), u512 (ref)
                                local v529 = IceSpear.IceShards:Clone();
                                v529:PivotTo(u514);
                                v529.Parent = workspace_Thrown;
                                game.Debris:AddItem(v529, 3);

                                for _, descendant in v529:GetDescendants() do
                                    if descendant:IsA("Model") then
                                        u528[tonumber(descendant.Name)] = {};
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
                                        local v530 = u528[tonumber(descendant.Parent.Name)];
                                        table.insert(v530, descendant);
                                    end;
                                end;

                                for _, v in u528 do
                                    task.spawn(function() -- Line: 4235
                                        -- upvalues: v (copy), Random_new_ret (ref), task_wait (ref), shardTween (ref), u512 (ref)
                                        for _, v2 in v do
                                            local u531 = { "rbxassetid://18628247694", "rbxassetid://18628247824", "rbxassetid://18628248192", "rbxassetid://18628248844", "rbxassetid://18628249510", "rbxassetid://18628250280", "rbxassetid://18628250961", "rbxassetid://18628251843", "rbxassetid://18628252635", "rbxassetid://18628253986", "rbxassetid://18628254567", "rbxassetid://18628255248", "rbxassetid://18628255857", "rbxassetid://18628256889", "rbxassetid://18628257569", "rbxassetid://18628258325" };
                                            local CFrame2 = v2.CFrame;
                                            local CFrame_Angles = CFrame.Angles;
                                            local v532 = Random_new_ret:NextNumber(-15, 15);
                                            v2.CFrame = CFrame2 * CFrame_Angles(0, 0, (math.rad(v532))) * CFrame.new(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 0), Random_new_ret:NextNumber(-10, 10));

                                            if v2 then
                                                local u533 = 0.256;
                                                task.spawn(function() -- Line: 4186
                                                    -- upvalues: u531 (copy), v2 (copy), task_wait (ref), u533 (copy)
                                                    for _, v3 in ipairs(u531) do
                                                        if v2.Decal then
                                                            v2.Decal.Texture = v3;
                                                            task_wait(u533 / #u531);
                                                        end;
                                                    end;
                                                end);
                                            end;

                                            shardTween(v2, TweenInfo.new(0.25, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), v2.CFrame * CFrame.new(0, 25, -5));
                                            u512:Create(v2.Decal, TweenInfo.new(0.0875, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, true), {
                                                Color3 = Color3.fromRGB(9999, 9999, 9999)
                                            }):Play();
                                            task.wait(0.0006250000000000001);
                                        end;

                                        task.wait(0.025);
                                    end);
                                end;
                            end);
                            task.delay(1, function() -- Line: 4284
                                -- upvalues: u528 (copy), PlayAttachment (ref), shardTween (copy), u512 (ref)
                                task.spawn(function() -- Line: 4287
                                    -- upvalues: u528 (ref), PlayAttachment (ref), shardTween (ref), u512 (ref)
                                    for _, v in u528 do
                                        for _, v2 in v do
                                            PlayAttachment(v2);
                                            shardTween(v2, TweenInfo.new(0.25, Enum.EasingStyle.Circular, Enum.EasingDirection.In), v2.CFrame * CFrame.new(0, -12.5, 2.5));
                                            u512:Create(v2.Mesh, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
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

                        local CFrame_new_ret = CFrame.new((typeof(u506.At) == "CFrame" and require(game.ReplicatedStorage.Destruction).RidePart(u506.At.Position) and u506.At or u506.explode.CFrame).Position);
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Whitelist;
                        RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };

                        if game.Workspace:Raycast(CFrame_new_ret.Position + Vector3.new(0, 0.5, 0), Vector3.new(0, -5, 0), RaycastParams_new_ret) then
                            for i = 1, 5 do
                                IceShard(CFrame_new_ret * CFrame.new(0, 0, 0) * CFrame.Angles(0, 3.183098861837907 * i, 0) * CFrame.new(-20, 0, 0) * CFrame.Angles(0.7853981633974483, 0, 0));
                                local _ = i;
                            end;
                        end;

                        PlayAttachment((QuickFX({
                            FX = u510.explode,
                            Maid = u511._maid,
                            Anchor = CFrame_new_ret
                        })));

                        for i = 1, 8 do
                            local v534 = u510.WindTime:Clone();
                            v534:ScaleTo(Random_new_ret:NextNumber(1, 3) * 1.4);
                            local v535 = {
                                T = 0.9,
                                Model = v534
                            };
                            local CFrame_Angles = CFrame.Angles;
                            local v536 = Random_new_ret:NextNumber(-15, 15);
                            local math_rad_ret = math.rad(v536);
                            local v537 = Random_new_ret:NextNumber(0, 360);
                            local math_rad_ret2 = math.rad(v537);
                            local v538 = Random_new_ret:NextNumber(-15, 15);
                            v535.Anchor = CFrame_new_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v538)));
                            v535.Info = TweenInfo.new(Random_new_ret:NextNumber(0.3, 0.4), Enum.EasingStyle.Sine);
                            PlayMesh(v535);

                            if i % 2 == 0 then
                                local v539 = u510.OHNO:Clone();
                                v539:ScaleTo(i * 0.9);
                                local v540 = {
                                    T = 1,
                                    Model = v539
                                };
                                local v541 = CFrame_new_ret * CFrame.new(0, 0, 0);
                                local CFrame_Angles2 = CFrame.Angles;
                                local v542 = Random_new_ret:NextNumber(0, 360);
                                v540.Anchor = v541 * CFrame_Angles2(0, math.rad(v542), 1.5707963267948966);
                                v540.Info = TweenInfo.new(Random_new_ret:NextNumber(0.35, 0.37), Enum.EasingStyle.Exponential);
                                PlayMesh(v540);
                            end;

                            task_wait(0.02);
                            local _ = i;
                        end;
                    end);

                    return;
                end;

                if not u506.spear then
                    task.spawn(function() -- Line: 4425, Name: FirstEvent
                        -- upvalues: u513 (ref), legacy (ref), u511 (copy), IceSpear (copy), PrimaryPart (copy), workspace_Thrown (copy), QuickFX (ref), u510 (copy), smartEmit (ref), Shared (ref), char (copy), task_wait (copy), PlayAttachment (ref)
                        if not (u513 and u513.IsPlaying) then
                            return;
                        end;

                        local meshemit = require(legacy.meshemit);
                        local v543 = u511._maid:give(IceSpear.meshes.jump:Clone());
                        v543:PivotTo(PrimaryPart.CFrame * CFrame.new(0.22036528587341309, -0.5433468818664551, -0.43516719341278076));
                        v543.Parent = workspace_Thrown;

                        for _, child in v543:GetChildren() do
                            meshemit(child.Start);
                        end;

                        if not (u513 and u513.IsPlaying) then
                            return;
                        end;

                        local v544 = QuickFX({
                            FX = u510.Jump,
                            Maid = u511._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0.2442021369934082, -2.9000000953674316, 0.003643512725830078)
                        });

                        for _, descendant in pairs(v544:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        local v545 = Shared.g_QuickWeldNew({
                            FX = IceSpear.Spin,
                            Maid = u511._maid,
                            P = char.Torso
                        });

                        if not (u513 and u513.IsPlaying) then
                            return;
                        end;

                        for _, descendant in pairs(v545:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("EmitDuration") then
                                task.spawn(function() -- Line: 4450
                                    -- upvalues: descendant (copy)
                                    descendant.Enabled = true;
                                    task.wait(descendant:GetAttribute("EmitDuration"));
                                    descendant.Enabled = false;
                                end);
                            end;
                        end;

                        task_wait(1);

                        if not (u513 and u513.IsPlaying) then
                            return;
                        end;

                        PlayAttachment((QuickFX({
                            FX = u510.Throw,
                            Maid = u511._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0.14348936080932617, 0.5908288955688477, -3.7234954833984375)
                        })));
                        local v546 = u511._maid:give(IceSpear.meshes.throw:Clone());
                        v546:PivotTo(PrimaryPart.CFrame * CFrame.new(0.6421892642974854, 1.1246538162231445, -0.22670269012451172) * CFrame.Angles(0, -1.5707963267948966, 0));
                        v546.Parent = workspace_Thrown;

                        for _, child in v546:GetChildren() do
                            meshemit(child.Start);
                        end;
                    end);

                    return CONTINUE;
                end;

                if not (u513 and u513.IsPlaying) then
                    return;
                end;

                local v547 = Shared.g_QuickWeldNew({
                    FX = u510.Aura,
                    Maid = u511._maid,
                    P = u506.spear
                });
                Able({
                    On = true,
                    FX = v547
                });
                task_wait(1);

                if not (u513 and u513.IsPlaying) then
                    return;
                end;

                PlayAttachment(v547);
                task_wait(1);

                for _, descendant in pairs(v547:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    elseif descendant:IsA("PointLight") then
                        TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                            Brightness = 0
                        }):Play();
                    end;
                end;
            end,

            IceHammer = function(u548, p549, p550, p551) -- Line: 4481, Name: IceHammer
                -- upvalues: emulateEnvironment (copy), ts (copy), QuickFX (copy), PlayAttachment (copy), Shared (copy), LifeScale (copy), Able (copy), CONTINUE (copy)
                local char = u548.char;
                local _ = u548.hit;
                local PrimaryPart = char.PrimaryPart;
                local u552, u553 = emulateEnvironment(game.ReplicatedStorage.Resources.IceHammer, {}, 10);
                local TweenService = game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                Random.new();

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. u548.id then
                        break;
                    end;
                end;

                task.delay(4.5329999999999995, function() -- Line: 4507
                    -- upvalues: QuickFX (ref), u552 (copy), u553 (copy), PrimaryPart (copy), PlayAttachment (ref), task_wait (copy)
                    local v554 = QuickFX({
                        FX = u552.Swing,
                        Maid = u553._maid,
                        Anchor = PrimaryPart.CFrame * CFrame.Angles(0, -1.5707963267948966, 0)
                    });
                    v554:ScaleTo(2);
                    PlayAttachment(v554);
                    task_wait(0.15);
                    local v555 = QuickFX({
                        FX = u552.ex,
                        Maid = u553._maid,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -10) * CFrame.Angles(0, 1.5707963267948966, 0)
                    });
                    v555:ScaleTo(2);
                    PlayAttachment(v555);
                end);
                task.spawn(function() -- Line: 4518, Name: FirstEvent
                    -- upvalues: u548 (copy), u553 (copy), u552 (copy), workspace_Thrown (copy), Shared (ref), QuickFX (ref), LifeScale (ref), TweenService (copy), task_wait (copy), char (copy), Able (ref)
                    local Hammer = u548.Hammer;
                    local u556 = u553._maid:give(u552.aura1:Clone());
                    u556.Weld.Part0 = Hammer;
                    u556.Weld.Part1 = u556;
                    u556.Parent = workspace_Thrown;
                    local v557 = u553._maid:give(u552.aura2:Clone());
                    v557.Weld.Part0 = Hammer;
                    v557.Weld.Part1 = v557;
                    v557.Parent = workspace_Thrown;
                    local u558 = Shared.g_QuickWeldNew({
                        FX = u552.HammerExtra,
                        Maid = u553._maid,
                        P = Hammer,
                        C0 = CFrame.Angles(0, 0, 0)
                    });
                    task.delay(0.5, function() -- Line: 4539
                        -- upvalues: QuickFX (ref), u552 (ref), u553 (ref), Hammer (copy), LifeScale (ref), u556 (copy), TweenService (ref), u558 (copy), task_wait (ref), Shared (ref), char (ref), Able (ref)
                        LifeScale({
                            Scale = 0.8,
                            FX = QuickFX({
                                FX = u552.spawn,
                                Maid = u553._maid,
                                Anchor = Hammer.CFrame * CFrame.Angles(-1.5707963267948966, 1.5707963267948966, 0) * CFrame.new(-3, 0, 0)
                            })
                        });
                        u556.PointLight.Brightness = 0;
                        TweenService:Create(u556.PointLight, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                            Brightness = 1.5
                        }):Play();
                        u556.PointLight.Enabled = true;
                        u558.Transparency = 0;
                        task_wait(0.35);
                        local u559 = Shared.g_QuickWeldNew({
                            FX = u552.spinner,
                            Maid = u553._maid,
                            P = Hammer,
                            C0 = CFrame.Angles(0, 0, 0)
                        });
                        Hammer.Transparency = 1;
                        TweenService:Create(u558, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                            Size = u558.Size * 2
                        }):Play();

                        for _, descendant in pairs(u558:GetDescendants()) do
                            if descendant:IsA("Trail") or descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = true;
                            end;
                        end;

                        local u560 = Shared.g_QuickWeldNew({
                            FX = u552.SecondSpinner,
                            Maid = u553._maid,
                            P = char.Torso,
                            C0 = CFrame.Angles(0, 0, 0)
                        });
                        task.delay(0.992, function() -- Line: 4565
                            -- upvalues: Able (ref), u559 (copy), u560 (copy)
                            Able({
                                On = true,
                                FX = u559
                            });
                            Able({
                                On = true,
                                FX = u560
                            });
                        end);
                        local u561 = u553._maid:give(Instance.new("NumberValue"));
                        u561.Value = 1;
                        u553._maid:giveTask(u561.Changed:Connect(function() -- Line: 4573
                            -- upvalues: u560 (copy), u561 (copy), u559 (copy)
                            u560:ScaleTo(u561.Value);
                            u559:ScaleTo(u561.Value);
                        end));
                        TweenService:Create(u561, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                            Value = 2
                        }):Play();
                        task_wait(2.8);
                        Able({
                            On = false,
                            FX = u559
                        });
                        Able({
                            On = false,
                            FX = u560
                        });

                        for _, descendant in pairs(u558:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;

                        task.delay(0.4, function() -- Line: 4596
                            -- upvalues: u558 (ref)
                            for _, descendant in pairs(u558:GetDescendants()) do
                                if descendant:IsA("Trail") then
                                    descendant.Enabled = false;
                                end;
                            end;
                        end);
                    end);
                    task_wait(4.5);

                    for _, descendant in pairs(u556:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        elseif descendant:IsA("PointLight") then
                            TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                                Brightness = 0
                            }):Play();
                        end;
                    end;

                    for _, descendant in pairs(v557:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        elseif descendant:IsA("PointLight") then
                            TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                                Brightness = 0
                            }):Play();
                        end;
                    end;
                end);

                return CONTINUE;
            end,

            JudgementChain = function(p562, p563, p564, p565) -- Line: 4632, Name: JudgementChain
                -- upvalues: emulateEnvironment (copy), ts (copy), Shared (copy), legacy (copy), QuickFX (copy), smartEmit (copy), LifeScale (copy), PlayAttachment (copy), CONTINUE (copy)
                local char = p562.char;
                local hit = p562.hit;
                local PrimaryPart = char.PrimaryPart;
                local Chain = game.ReplicatedStorage.Resources.Chain;
                local u566, u567 = emulateEnvironment(Chain, {}, 10);
                local TweenService = game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local _ = task.wait;
                Random.new();
                local g_QuickWeldNew = Shared.g_QuickWeldNew;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == p562.id then
                        break;
                    end;
                end;

                if p562.finalhit then
                    task.spawn(function() -- Line: 4660, Name: FinalHitEvent
                        -- upvalues: legacy (ref), u567 (copy), Chain (copy), PrimaryPart (copy), workspace_Thrown (copy), QuickFX (ref), u566 (copy), smartEmit (ref), LifeScale (ref)
                        local meshemit = require(legacy.meshemit);
                        local v568 = u567._maid:give(Chain.meshes.chainthrow:Clone());
                        v568:ScaleTo(2);
                        v568:PivotTo(PrimaryPart.CFrame * v568:GetAttribute("Offset"));
                        v568.Parent = workspace_Thrown;

                        for _, child in v568:GetChildren() do
                            meshemit(child.Start);
                        end;

                        game:GetService("TweenService");
                        local v569 = QuickFX({
                            FX = u566.Throw2,
                            Maid = u567._maid,
                            Anchor = PrimaryPart.CFrame * Chain.Throw2:GetAttribute("Offset") * CFrame.new(0, 0, -5)
                        });
                        v569:ScaleTo(2);

                        for _, descendant in pairs(v569:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        local v570 = QuickFX({
                            FX = u566.Slam2Fx,
                            Maid = u567._maid,
                            Anchor = PrimaryPart.CFrame * Chain.Throw2:GetAttribute("Offset") * CFrame.new(0, 0, -5) * CFrame.Angles(1.5707963267948966, 0, 0)
                        });
                        v570:ScaleTo(1);
                        LifeScale({
                            Scale = 0.5,
                            FX = v570
                        });

                        for _, descendant in pairs(v570:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        local v571 = u567._maid:give(Chain.meshes.slam:Clone());
                        v571:ScaleTo(2);
                        v571:PivotTo(PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, 0, 0));
                        v571.Parent = workspace_Thrown;

                        for _, child in v571:GetChildren() do
                            meshemit(child.Start);
                        end;
                    end);

                    return;
                end;

                if p562.dash then
                    task.spawn(function() -- Line: 4705, Name: DashEvent
                        -- upvalues: legacy (ref), u567 (copy), Chain (copy), PrimaryPart (copy), workspace_Thrown (copy), QuickFX (ref), u566 (copy), smartEmit (ref), char (copy), hit (copy), TweenService (copy), PlayAttachment (ref), g_QuickWeldNew (copy)
                        local meshemit = require(legacy.meshemit);
                        local v572 = u567._maid:give(Chain.meshes.chainthrow:Clone());
                        v572:ScaleTo(2);
                        v572:PivotTo(PrimaryPart.CFrame * v572:GetAttribute("Offset"));
                        v572.Parent = workspace_Thrown;

                        for _, child in v572:GetChildren() do
                            meshemit(child.Start);
                        end;

                        game:GetService("TweenService");
                        local v573 = QuickFX({
                            FX = u566.Throw2,
                            Maid = u567._maid,
                            Anchor = PrimaryPart.CFrame * Chain.Throw2:GetAttribute("Offset") * CFrame.new(0, 0, -5)
                        });
                        v573:ScaleTo(2);

                        for _, descendant in pairs(v573:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        local v574 = {};

                        for _, v in pairs({ "Left Arm", "Right Arm" }) do
                            local v575 = u567._maid:give(Instance.new("Attachment"));
                            v575.Parent = char[v];
                            local v576 = u567._maid:give(Instance.new("Attachment"));
                            v576.Parent = hit.Torso;
                            local v577 = u567._maid:give(u566.Chain:Clone());
                            v577.Parent = workspace_Thrown;
                            game.Debris:AddItem(v577, 0.75);

                            for _, descendant in pairs(v577:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    descendant.Enabled = true;
                                    descendant.Attachment0 = v575;
                                    descendant.Attachment1 = v576;
                                end;
                            end;

                            table.insert(v574, v577);
                        end;

                        for _, v in pairs(v574) do
                            v.MainChain.TextureSpeed = 15;
                            TweenService:Create(v.MainChain, TweenInfo.new(0.54, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                TextureSpeed = 0
                            }):Play();
                        end;

                        local v578 = QuickFX({
                            FX = u566.ChainHit,
                            Maid = u567._maid,
                            Anchor = hit.Torso.CFrame
                        });
                        v578:ScaleTo(2);
                        PlayAttachment(v578);
                        local u579 = g_QuickWeldNew({
                            FX = u566.Chained,
                            Maid = u567._maid,
                            P = hit.Torso
                        });
                        game.Debris:AddItem(u579, 3);
                        task.delay(0.7, function() -- Line: 4767
                            -- upvalues: u579 (copy), TweenService (ref)
                            for _, descendant in pairs(u579:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    descendant.Enabled = false;
                                end;
                            end;

                            TweenService:Create(u579.PrimaryPart.PointLight, TweenInfo.new(1.54, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Brightness = 0
                            }):Play();
                        end);

                        for _, descendant in pairs(u579:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                descendant.Enabled = true;
                            end;
                        end;

                        u579.PrimaryPart.PointLight.Brightness = 7;
                        TweenService:Create(u579.PrimaryPart.PointLight, TweenInfo.new(0.54, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Brightness = 2
                        }):Play();
                    end);

                    return;
                end;

                if p562.slam then
                    task.spawn(function() -- Line: 4796, Name: SlamEvent
                        -- upvalues: PrimaryPart (copy), QuickFX (ref), u566 (copy), u567 (copy), smartEmit (ref), TweenService (copy), legacy (ref), Chain (copy), workspace_Thrown (copy)
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                        RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };
                        local v580 = game.Workspace:Raycast(PrimaryPart.Position + Vector3.new(0, 3, 0), Vector3.new(0, -150, 0), RaycastParams_new_ret);

                        if v580 then
                            local v581 = QuickFX({
                                FX = u566.Slam,
                                Maid = u567._maid,
                                Anchor = CFrame.new(v580.Position)
                            });
                            v581:ScaleTo(2);

                            for _, descendant in pairs(v581:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end;
                            end;

                            v581.PrimaryPart.PointLight.Brightness = 5;
                            TweenService:Create(v581.PrimaryPart.PointLight, TweenInfo.new(0.54, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Brightness = 0
                            }):Play();
                            local meshemit = require(legacy.meshemit);
                            local v582 = u567._maid:give(Chain.meshes.slam:Clone());
                            v582:ScaleTo(2);
                            v582:PivotTo(CFrame.new(v580.Position + Vector3.new(0, 3, 0)));
                            v582.Parent = workspace_Thrown;

                            for _, child in v582:GetChildren() do
                                meshemit(child.Start);
                            end;
                        end;
                    end);

                    return;
                end;

                if p562.punch then
                    task.spawn(function() -- Line: 4831, Name: PunchEvent
                        -- upvalues: QuickFX (ref), u566 (copy), u567 (copy), PrimaryPart (copy), Chain (copy), smartEmit (ref), legacy (ref), workspace_Thrown (copy)
                        local v583 = QuickFX({
                            FX = u566.Punch,
                            Maid = u567._maid,
                            Anchor = PrimaryPart.CFrame * Chain.Punch:GetAttribute("Offset")
                        });

                        for _, descendant in pairs(v583:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        local meshemit = require(legacy.meshemit);
                        local v584 = u567._maid:give(Chain.meshes.punch:Clone());
                        v584:PivotTo(PrimaryPart.CFrame * v584:GetAttribute("Offset"));
                        v584.Parent = workspace_Thrown;

                        for _, child in v584:GetChildren() do
                            meshemit(child.Start);
                        end;
                    end);

                    return;
                end;

                if not p562.jump then
                    if p562.up then
                        return task.spawn(function() -- Line: 4893, Name: UpEvent
                            -- upvalues: g_QuickWeldNew (copy), u566 (copy), u567 (copy), hit (copy), legacy (ref), Chain (copy), workspace_Thrown (copy), QuickFX (ref), smartEmit (ref)
                            local v585 = g_QuickWeldNew({
                                FX = u566.Spin2,
                                Maid = u567._maid,
                                P = hit.PrimaryPart
                            });

                            for _, descendant in pairs(v585:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("EmitDuration") then
                                    task.spawn(function() -- Line: 4899
                                        -- upvalues: descendant (copy)
                                        descendant.Enabled = true;
                                        task.wait(descendant:GetAttribute("EmitDuration"));
                                        descendant.Enabled = false;
                                    end);
                                end;
                            end;

                            local meshemit = require(legacy.meshemit);
                            local v586 = u567._maid:give(Chain.meshes.UP:Clone());
                            v586:PivotTo(hit.PrimaryPart.CFrame * CFrame.new(0, 21, 0));
                            v586.Parent = workspace_Thrown;

                            for _, child in v586:GetChildren() do
                                meshemit(child.Start);
                            end;

                            local v587 = QuickFX({
                                FX = u566.Throw3,
                                Maid = u567._maid,
                                Anchor = hit.PrimaryPart.CFrame * CFrame.new(0, 4, 0) * CFrame.Angles(1.5707963267948966, 0, 0)
                            });

                            for _, descendant in pairs(v587:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end;
                            end;
                        end);
                    end;

                    task.spawn(function() -- Line: 4936, Name: FirstEvent
                        -- upvalues: legacy (ref), u567 (copy), Chain (copy), PrimaryPart (copy), workspace_Thrown (copy), QuickFX (ref), u566 (copy), smartEmit (ref), char (copy), hit (copy), PlayAttachment (ref), g_QuickWeldNew (copy)
                        local meshemit = require(legacy.meshemit);
                        local v588 = u567._maid:give(Chain.meshes.chainthrow:Clone());
                        v588:PivotTo(PrimaryPart.CFrame * v588:GetAttribute("Offset"));
                        v588.Parent = workspace_Thrown;

                        for _, child in v588:GetChildren() do
                            meshemit(child.Start);
                        end;

                        local TweenService2 = game:GetService("TweenService");
                        local v589 = QuickFX({
                            FX = u566.Throw2,
                            Maid = u567._maid,
                            Anchor = PrimaryPart.CFrame * Chain.Throw2:GetAttribute("Offset")
                        });

                        for _, descendant in pairs(v589:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        local v590 = u567._maid:give(Instance.new("Attachment"));
                        v590.Parent = char["Left Arm"];
                        local v591 = u567._maid:give(Instance.new("Attachment"));
                        v591.Parent = hit.Torso;
                        local v592 = u567._maid:give(u566.Chain:Clone());
                        v592.Parent = workspace_Thrown;
                        game.Debris:AddItem(v592, 0.75);

                        for _, descendant in pairs(v592:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                descendant.Enabled = true;
                                descendant.Attachment0 = v590;
                                descendant.Attachment1 = v591;
                            end;
                        end;

                        v592.MainChain.TextureSpeed = 15;
                        TweenService2:Create(v592.MainChain, TweenInfo.new(0.54, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            TextureSpeed = 0
                        }):Play();
                        PlayAttachment((QuickFX({
                            FX = u566.ChainHit,
                            Maid = u567._maid,
                            Anchor = hit.Torso.CFrame
                        })));
                        local u593 = g_QuickWeldNew({
                            FX = u566.Chained,
                            Maid = u567._maid,
                            P = hit.Torso
                        });
                        game.Debris:AddItem(u593, 3);
                        task.delay(1, function() -- Line: 4983
                            -- upvalues: u593 (copy), TweenService2 (copy)
                            for _, descendant in pairs(u593:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    descendant.Enabled = false;
                                end;
                            end;

                            TweenService2:Create(u593.PrimaryPart.PointLight, TweenInfo.new(1.54, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Brightness = 0
                            }):Play();
                        end);

                        for _, descendant in pairs(u593:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                descendant.Enabled = true;
                            end;
                        end;

                        u593.PrimaryPart.PointLight.Brightness = 7;
                        TweenService2:Create(u593.PrimaryPart.PointLight, TweenInfo.new(0.54, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Brightness = 2
                        }):Play();
                    end);

                    return CONTINUE;
                end;

                task.spawn(function() -- Line: 4859, Name: JumpEvent
                    -- upvalues: legacy (ref), u567 (copy), Chain (copy), PrimaryPart (copy), workspace_Thrown (copy), QuickFX (ref), u566 (copy), smartEmit (ref)
                    local meshemit = require(legacy.meshemit);
                    local v594 = u567._maid:give(Chain.meshes.jump2:Clone());
                    v594:PivotTo(PrimaryPart.CFrame * v594:GetAttribute("Offset"));
                    v594.Parent = workspace_Thrown;

                    for _, child in v594:GetChildren() do
                        meshemit(child.Start);
                    end;

                    local v595 = QuickFX({
                        FX = u566.Jump2,
                        Maid = u567._maid,
                        Anchor = PrimaryPart.CFrame * Chain.Jump2:GetAttribute("Offset")
                    });

                    for _, descendant in pairs(v595:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;
                end);
            end,

            IcePath = function(u596, p597, p598, p599) -- Line: 5015, Name: IcePath
                -- upvalues: emulateEnvironment (copy), ts (copy), smartEmit (copy), Shared (copy), PlayAttachment (copy), Able (copy), CONTINUE (copy)
                local char = u596.char;
                local _ = u596.hit;
                local PrimaryPart = char.PrimaryPart;
                local IcePath = game.ReplicatedStorage.Resources.IcePath;
                local u600, u601 = emulateEnvironment(IcePath, {}, 10);
                game:GetService("TweenService");
                local _ = workspace.Thrown;
                local task_wait = task.wait;
                Random.new();
                local u602 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == u596.id then
                        u602 = v;
                        break;
                    end;
                end;

                local task_delay = task.delay;
                local v605 = {
                    spawn = task.spawn,
                    wait = task.wait,

                    delay = function(p603, u604) -- Line: 5046
                        -- upvalues: task_delay (copy), u602 (ref)
                        task_delay(p603, function() -- Line: 5047
                            -- upvalues: u602 (ref), u604 (copy)
                            if not (u602 and u602.IsPlaying) then
                                return warn("anim isnt playing");
                            end;

                            u604();
                        end);
                    end
                };

                local function EmitSpecific(p606, p607) -- Line: 5053
                    -- upvalues: smartEmit (ref)
                    for _, child in pairs(p606:GetChildren()) do
                        if child.Name == p607 then
                            smartEmit(child, child:GetAttribute("EmitCount"));
                        end;
                    end;
                end;

                local g_QuickWeldNew = Shared.g_QuickWeldNew;

                local function v609() -- Line: 5062
                    -- upvalues: task_wait (copy), g_QuickWeldNew (copy), u600 (copy), u601 (copy), char (copy), EmitSpecific (copy), PlayAttachment (ref)
                    task_wait(0.15);
                    local v608 = g_QuickWeldNew({
                        FX = u600.Start,
                        Maid = u601._maid,
                        P = char.Torso
                    });
                    EmitSpecific(v608["1"], "start1 [3]");
                    EmitSpecific(v608["1"], "start3 [6]");
                    EmitSpecific(v608["1"], "start4 [1]");
                    task_wait(0.25);
                    PlayAttachment(v608[1]);
                end;

                local function DashEvent() -- Line: 5075
                    -- upvalues: g_QuickWeldNew (copy), u600 (copy), u601 (copy), PrimaryPart (copy), PlayAttachment (ref)
                    PlayAttachment((g_QuickWeldNew({
                        FX = u600.Dash,
                        Maid = u601._maid,
                        P = PrimaryPart
                    })));
                end;

                local function UpEvent() -- Line: 5080
                    -- upvalues: g_QuickWeldNew (copy), u600 (copy), u601 (copy), PrimaryPart (copy), PlayAttachment (ref)
                    PlayAttachment((g_QuickWeldNew({
                        FX = u600.BottomSmoke,
                        Maid = u601._maid,
                        P = PrimaryPart
                    })));
                end;

                local function Skate(p610) -- Line: 5088
                    -- upvalues: g_QuickWeldNew (copy), u600 (copy), u601 (copy), PrimaryPart (copy), Able (ref), IcePath (copy), char (copy), task_wait (copy)
                    local v611 = {};
                    local v612 = g_QuickWeldNew({
                        FX = u600.Skate,
                        Maid = u601._maid,
                        P = PrimaryPart
                    });
                    table.insert(v611, v612);
                    Able({
                        On = true,
                        FX = v612
                    });

                    for _, child in pairs(IcePath.Limbs:GetChildren()) do
                        local v613 = char:FindFirstChild(child.Name);

                        if v613 then
                            local v614 = g_QuickWeldNew({
                                FX = child,
                                Maid = u601._maid,
                                P = v613
                            });
                            table.insert(v611, v614);

                            if child.Name == "Left Arm" then
                                for _, child2 in pairs(v614.skate7:GetChildren()) do
                                    if child2:IsA("Beam") then
                                        child2.Attachment1 = v612.skate8;
                                    end;
                                end;
                            end;
                        end;
                    end;

                    task_wait(p610 or 1.1);

                    for _, v in pairs(v611) do
                        Able({
                            On = false,
                            FX = v
                        });

                        for _, descendant in pairs(v:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end;
                end;

                local function Up2() -- Line: 5129
                    -- upvalues: g_QuickWeldNew (copy), u600 (copy), u601 (copy), char (copy), PlayAttachment (ref), PrimaryPart (copy)
                    PlayAttachment((g_QuickWeldNew({
                        FX = u600.Up2,
                        Maid = u601._maid,
                        P = char.Torso
                    })));
                    PlayAttachment((g_QuickWeldNew({
                        FX = u600.BottomSmoke,
                        Maid = u601._maid,
                        P = PrimaryPart
                    })));
                end;

                local function Crater(p615) -- Line: 5138
                    -- upvalues: u596 (copy), Shared (ref)
                    local hit = u596.hit;

                    for i = 1 + p615, 2 + p615 do
                        Shared.repfire({
                            Effect = "Ground Crater",
                            Seed = math.random(1, 2000000000),
                            start = hit.Torso.Position + Vector3.new(0, 0.2, 0),
                            ["end"] = Vector3.new(0, -14, 0),
                            size = i / 2,
                            sizemult = i * 0.25,
                            amount = i + 2,
                            nodebris = true,
                            notiles = true,
                            NoUpSmoke = true,
                            nosound = true,
                            stronger = {
                                size1 = 2,
                                size2 = 2,
                                speed1 = NumberRange.new(2, 30),
                                speed2 = NumberRange.new(1, 30)
                            },
                            nosmoke = true
                        });
                        local _ = i;
                    end;
                end;

                local function v616() -- Line: 5163
                    -- upvalues: Crater (copy), g_QuickWeldNew (copy), u600 (copy), u601 (copy), PrimaryPart (copy), PlayAttachment (ref)
                    Crater(0);
                    PlayAttachment((g_QuickWeldNew({
                        FX = u600.Boom,
                        Maid = u601._maid,
                        P = PrimaryPart
                    })));
                end;

                local function Boom2() -- Line: 5169
                    -- upvalues: Crater (copy), g_QuickWeldNew (copy), u600 (copy), u601 (copy), PrimaryPart (copy), PlayAttachment (ref)
                    Crater(1);
                    PlayAttachment((g_QuickWeldNew({
                        FX = u600.Boom2,
                        Maid = u601._maid,
                        P = PrimaryPart
                    })));
                end;

                local function Boom3() -- Line: 5175
                    -- upvalues: Crater (copy), g_QuickWeldNew (copy), u600 (copy), u601 (copy), PrimaryPart (copy), PlayAttachment (ref)
                    Crater(2);
                    PlayAttachment((g_QuickWeldNew({
                        FX = u600.Boom3,
                        Maid = u601._maid,
                        P = PrimaryPart
                    })));
                end;

                local function Boom4() -- Line: 5181
                    -- upvalues: Crater (copy), g_QuickWeldNew (copy), u600 (copy), u601 (copy), PrimaryPart (copy), PlayAttachment (ref)
                    Crater(3);
                    PlayAttachment((g_QuickWeldNew({
                        FX = u600.Boom3,
                        Maid = u601._maid,
                        P = PrimaryPart
                    })));
                end;

                local function Kick() -- Line: 5187
                    -- upvalues: g_QuickWeldNew (copy), u600 (copy), u601 (copy), PrimaryPart (copy), PlayAttachment (ref)
                    PlayAttachment((g_QuickWeldNew({
                        FX = u600.Kick,
                        Maid = u601._maid,
                        P = PrimaryPart
                    })));
                end;

                if u596.startup then
                    v605.spawn(v609);
                    v605.delay(0.767, DashEvent);
                    v605.delay(1.317, UpEvent);
                    v605.delay(1.817, function() -- Line: 5197
                        -- upvalues: Skate (copy)
                        Skate(1.85);
                    end);
                else
                    v605.delay(0.06699999999999995, UpEvent);
                    v605.delay(0.484, function() -- Line: 5202
                        -- upvalues: Skate (copy)
                        Skate(1.85);
                    end);
                    v605.delay(1.9669999999999999, Up2);
                    v605.delay(2.75, v616);
                    v605.delay(3.3339999999999996, Boom2);
                    v605.delay(4.084, Boom3);
                    v605.delay(4.667, Boom4);
                    v605.delay(5.867, Kick);
                end;

                return CONTINUE;
            end,

            IceStomp = function(u617, p618, p619, p620) -- Line: 5217, Name: IceStomp
                -- upvalues: emulateEnvironment (copy), ts (copy), QuickFX (copy), LifeScale (copy), PlayAttachment (copy), CONTINUE (copy)
                local char = u617.char;
                local _ = u617.hit;
                local _ = char.PrimaryPart;
                local u621, u622 = emulateEnvironment(game.ReplicatedStorage.Resources.Ice, {}, 10);
                game:GetService("TweenService");
                local _ = workspace.Thrown;
                local task_wait = task.wait;
                Random.new();
                local u623 = ts;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. u617.id then
                        break;
                    end;
                end;

                (function() -- Line: 5243, Name: balls
                    -- upvalues: char (copy), u617 (copy), u623 (copy), QuickFX (ref), u621 (copy), u622 (copy), task_wait (copy), LifeScale (ref), PlayAttachment (ref)
                    local Position = char.PrimaryPart.Position;
                    local CFrame2 = char.PrimaryPart.CFrame;
                    local _ = char.PrimaryPart.Position;

                    if u617.cframe then
                        Position = u617.cframe.Position;
                        CFrame2 = u617.cframe;
                        local _ = u617.cframe.Position;
                    end;

                    local u624, u625 = require(game.ReplicatedStorage.Destruction).RidePart(Position);
                    local u626 = setmetatable({}, {
                        __mode = "k"
                    });

                    local function stompTween(p627, p628, p629) -- Line: 5255
                        -- upvalues: u624 (copy), u626 (copy), u625 (copy), u623 (ref)
                        local Destruction = require(game.ReplicatedStorage.Destruction);
                        local v630, v631;

                        if Destruction.RideStuck then
                            v630, v631 = Destruction.RideStuck(p627);
                        else
                            v630 = nil;
                            v631 = nil;
                        end;

                        if not (v630 or (not u624 or u626[p627])) then
                            local v632 = Destruction.RideFrame(u624);

                            if v632 and Destruction.RidePart((v632 * u625:Inverse() * p629).Position) then
                                v630 = u624;
                                v631 = u625;
                            end;
                        end;

                        u626[p627] = true;

                        if not (v630 and v631) then
                            u623:Create(p627, p628, {
                                CFrame = p629
                            }):Play();

                            return;
                        end;

                        local CFrameValue = Instance.new("CFrameValue");
                        CFrameValue.Value = p627.CFrame;
                        u623:Create(CFrameValue, p628, {
                            Value = p629
                        }):Play();
                        Destruction.RideFollow(p627, CFrameValue, v630, v631:Inverse(), p628.Time);
                        game.Debris:AddItem(CFrameValue, p628.Time + 1);
                    end;

                    local u633 = CFrame2 * CFrame.new(0, 1.5, 15) * CFrame.Angles(0, 3.141592653589793, 0);
                    local u634 = QuickFX({
                        FX = u621.IceStomp,
                        Maid = u622._maid,
                        Anchor = u633
                    });
                    u634:ScaleTo(1.5);
                    u634.Parent = workspace.Thrown;

                    ({}).Flipbook = function(u635, u636, u637) -- Line: 5286, Name: Flipbook
                        -- upvalues: task_wait (ref)
                        if u635 then
                            task.spawn(function() -- Line: 5288
                                -- upvalues: u636 (copy), u635 (copy), task_wait (ref), u637 (copy)
                                for _, v in ipairs(u636) do
                                    if u635.Decal then
                                        u635.Decal.Texture = v;
                                        task_wait(u637 / #u636);
                                    end;
                                end;
                            end);
                        end;
                    end;

                    for _, descendant in pairs(u634:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            local Attribute = descendant:GetAttribute("EmitDuration");

                            if Attribute then
                                descendant:SetAttribute("EmitDuration", Attribute * 0.3);
                            end;

                            descendant.Rate = descendant.Rate * 2;
                        end;
                    end;

                    local GroundIce = u634.Floor.GroundIce;

                    if u617.startup then
                        LifeScale({
                            Scale = 0.4,
                            FX = u634
                        });
                        PlayAttachment(u634);
                        task.spawn(function() -- Line: 5325
                            -- upvalues: u634 (copy), u623 (ref)
                            task.delay(0.051, function() -- Line: 5328
                            end);
                            task.delay(0.4, function() -- Line: 5352
                            end);
                            task.spawn(function() -- Line: 5366
                                -- upvalues: u634 (ref), u623 (ref)
                                local beams = u634.beams;
                                task.spawn(function() -- Line: 5370
                                    -- upvalues: beams (copy)
                                    local v638 = tick();

                                    for i = 1, 40000 do
                                        if tick() - v638 > 1 then
                                            break;
                                        end;

                                        local v639 = beams;
                                        v639.CFrame = v639.CFrame * CFrame.Angles(0, 0.08726646259971647, 0);
                                        task.wait(0.01);
                                        local _ = i;
                                    end;
                                end);

                                for _, child in beams:GetChildren() do
                                    for _, child2 in child:GetChildren() do
                                        if child2:IsA("Beam") then
                                            u623:Create(child2, TweenInfo.new(1.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
                                                CurveSize0 = 0,
                                                CurveSize1 = 0,
                                                Width0 = child2.Width0 * 5,
                                                Width1 = child2.Width1 * 5
                                            }):Play();
                                            task.spawn(function() -- Line: 5387
                                                NumberSequence.new({
                                                    NumberSequenceKeypoint.new(0, 1),
                                                    NumberSequenceKeypoint.new(0.0437, 0.65),
                                                    NumberSequenceKeypoint.new(0.279, 0.156),
                                                    NumberSequenceKeypoint.new(0.499, 0),
                                                    NumberSequenceKeypoint.new(0.7, 0.137),
                                                    NumberSequenceKeypoint.new(0.95, 0.594),
                                                    NumberSequenceKeypoint.new(1, 1)
                                                });
                                            end);
                                        end;

                                        if child2:IsA("Attachment") then
                                            u623:Create(child2, TweenInfo.new(1.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
                                                CFrame = CFrame.new()
                                            }):Play();
                                        end;
                                    end;
                                end;

                                task.delay(0.4, function() -- Line: 5407
                                    -- upvalues: beams (copy)
                                    beams:Destroy();
                                end);
                            end);
                        end);
                    end;

                    if u617.explode then
                        local u640 = {};
                        task.spawn(function() -- Line: 5418
                            -- upvalues: u634 (copy), u640 (copy), task_wait (ref), stompTween (copy), u623 (ref), QuickFX (ref), u621 (ref), u622 (ref), u633 (ref), PlayAttachment (ref), GroundIce (copy)
                            for _, descendant in u634.IceShards:GetDescendants() do
                                if descendant:IsA("Model") then
                                    u640[tonumber(descendant.Name)] = {};
                                end;

                                if descendant:IsA("BasePart") and descendant.Name == "IceShard" then
                                    local CFrame3 = descendant.CFrame;
                                    local CFrame_new_ret = CFrame.new(0, -25, 5);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(-2.5, 2.5);
                                    local math_rad_ret = math.rad(math_random_ret);
                                    local math_random_ret2 = math.random(-2.5, 2.5);
                                    local math_rad_ret2 = math.rad(math_random_ret2);
                                    local math_random_ret3 = math.random(-2.5, 2.5);
                                    descendant.CFrame = CFrame3 * (CFrame_new_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))));
                                    descendant.Decal.Color3 = Color3.fromRGB(-250, 500, 1000);
                                    local v641 = u640[tonumber(descendant.Parent.Name)];
                                    table.insert(v641, descendant);
                                end;
                            end;

                            for _, v in u640 do
                                task.spawn(function() -- Line: 5444
                                    -- upvalues: v (copy), task_wait (ref), stompTween (ref), u623 (ref)
                                    for _, v2 in v do
                                        local u642 = { "rbxassetid://18628247694", "rbxassetid://18628247824", "rbxassetid://18628248192", "rbxassetid://18628248844", "rbxassetid://18628249510", "rbxassetid://18628250280", "rbxassetid://18628250961", "rbxassetid://18628251843", "rbxassetid://18628252635", "rbxassetid://18628253986", "rbxassetid://18628254567", "rbxassetid://18628255248", "rbxassetid://18628255857", "rbxassetid://18628256889", "rbxassetid://18628257569", "rbxassetid://18628258325" };

                                        if v2 then
                                            local u643 = 0.256;
                                            task.spawn(function() -- Line: 5288
                                                -- upvalues: u642 (copy), v2 (copy), task_wait (ref), u643 (copy)
                                                for _, v3 in ipairs(u642) do
                                                    if v2.Decal then
                                                        v2.Decal.Texture = v3;
                                                        task_wait(u643 / #u642);
                                                    end;
                                                end;
                                            end);
                                        end;

                                        stompTween(v2, TweenInfo.new(0.25, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), v2.CFrame * CFrame.new(0, 25, -5));
                                        u623:Create(v2.Decal, TweenInfo.new(0.0875, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, true), {
                                            Color3 = Color3.fromRGB(9999, 9999, 9999)
                                        }):Play();
                                        task.wait(0.0006250000000000001);
                                    end;

                                    task.wait(0.025);
                                end);
                            end;

                            local u644 = QuickFX({
                                FX = u621.StompFX,
                                Maid = u622._maid,
                                Anchor = u633
                            });
                            u644:ScaleTo(1.5);
                            u644.Parent = workspace.Thrown;
                            PlayAttachment(u644);
                            task.spawn(function() -- Line: 5493
                                -- upvalues: u644 (copy), u623 (ref)
                                local Ring = u644.Ring;
                                local Destruction = require(game.ReplicatedStorage.Destruction);
                                local v645, v646 = Destruction.RidePart(Ring.Position);

                                if not (v645 and v646) then
                                    u623:Create(Ring, TweenInfo.new(0.16, Enum.EasingStyle.Linear), {
                                        Size = Vector3.new(45, 5, 45),
                                        Transparency = 1,
                                        Position = Ring.Position + Vector3.new(0, -10, 0)
                                    }):Play();

                                    return;
                                end;

                                local CFrameValue = Instance.new("CFrameValue");
                                CFrameValue.Value = Ring.CFrame;
                                u623:Create(CFrameValue, TweenInfo.new(0.16, Enum.EasingStyle.Linear), {
                                    Value = Ring.CFrame + Vector3.new(0, -10, 0)
                                }):Play();
                                Destruction.RideFollow(Ring, CFrameValue, v645, v646:Inverse(), 0.16);
                                game.Debris:AddItem(CFrameValue, 1.16);
                                u623:Create(Ring, TweenInfo.new(0.16, Enum.EasingStyle.Linear), {
                                    Size = Vector3.new(45, 5, 45),
                                    Transparency = 1
                                }):Play();
                            end);
                            GroundIce.Mesh.Scale = Vector3.new(5, GroundIce.Mesh.Scale.Y, 5);
                            u623:Create(GroundIce.Mesh, TweenInfo.new(0.4, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                                Scale = Vector3.new(4, GroundIce.Mesh.Scale.Y, 4)
                            }):Play();
                        end);
                        task.delay(1.25, function() -- Line: 5514
                            -- upvalues: u617 (ref), u634 (copy), u640 (copy), PlayAttachment (ref), stompTween (copy), u623 (ref)
                            shared.sfx({
                                SoundId = "rbxassetid://110858831476675",
                                Volume = 2,
                                Parent = u617.att
                            }):Play();
                            task.spawn(function() -- Line: 5522
                                -- upvalues: u634 (ref), u640 (ref), PlayAttachment (ref), stompTween (ref), u623 (ref)
                                local _ = u634.IceShards;

                                for _, v in u640 do
                                    for _, v2 in v do
                                        PlayAttachment(v2);
                                        stompTween(v2, TweenInfo.new(0.25, Enum.EasingStyle.Circular, Enum.EasingDirection.In), v2.CFrame * CFrame.new(0, -12.5, 2.5));
                                        u623:Create(v2.Mesh, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                            Scale = Vector3.new(0.0001, v2.Mesh.Scale.Y, 0.0001)
                                        }):Play();
                                        game.Debris:AddItem(v2, 0.5);
                                        task.wait(0.00025);
                                    end;

                                    task.wait(0.025);
                                end;
                            end);
                            task.spawn(function() -- Line: 5582
                                task.wait(0.45);
                            end);
                        end);
                    end;
                end)();

                return CONTINUE;
            end,

            SeriousSlap = function(p647, p648, p649, p650) -- Line: 5621, Name: SeriousSlap
                -- upvalues: emulateEnvironment (copy), QuickFX (copy), LifeScale (copy), PlayAttachment (copy), PlayMesh (copy), CONTINUE (copy)
                local char = p647.char;
                local _ = p647.hit;
                local PrimaryPart = char.PrimaryPart;
                local u651, u652 = emulateEnvironment(game.ReplicatedStorage.Resources.Slap, {}, 10);
                local TweenService = game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                local Random_new_ret = Random.new();

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. p647.id then
                        break;
                    end;
                end;

                local u653 = QuickFX({
                    FX = u651.Hit,
                    Maid = u652._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(-0.7, 0.2, -5)
                });
                u653:ScaleTo(1);
                LifeScale({
                    Scale = 0.5,
                    FX = u653
                });

                for _, descendant in pairs(u653:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        TweenService:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                            TimeScale = 0.02
                        }):Play();
                    end;
                end;

                PlayAttachment(u653);
                local v654 = QuickFX({
                    FX = u651.Ground,
                    Maid = u652._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -5)
                });
                PlayAttachment(v654);
                LifeScale({
                    Scale = 0.5,
                    FX = v654.Part.Throw
                });

                for _, descendant in pairs(v654:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                            TimeScale = 0.01
                        }):Play();
                    end;
                end;

                local v655 = u651.NextRing:Clone();
                v655:ScaleTo(1.2);
                PlayMesh({
                    Model = v655,
                    Anchor = u653.PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, 0, 0),
                    Info = TweenInfo.new(2.8, Enum.EasingStyle.Exponential)
                });
                local v656 = QuickFX({
                    FX = u651.beam0,
                    Maid = u652._maid,
                    Anchor = u653.PrimaryPart.CFrame * CFrame.new(0, 0, -1) * CFrame.Angles(0, 1.5707963267948966, 0)
                });
                local PointLight = Instance.new("PointLight");
                PointLight.Color = Color3.new(1, 0.737255, 0.615686);
                PointLight.Range = 20;
                PointLight.Brightness = 0.3;
                PointLight.Parent = char.Torso;
                game.Debris:AddItem(PointLight, 3);
                task_wait(0.1);
                TweenService:Create(PointLight, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                    Brightness = 0
                }):Play();
                v655:Destroy();
                v656:Destroy();
                local u657 = QuickFX({
                    FX = u651.e,
                    Anchor = u653.PrimaryPart.CFrame,
                    Maid = u652._maid
                });
                u657:ScaleTo(2.8);
                LifeScale({
                    Scale = 5,
                    FX = u657
                });
                task.delay(0.25, function() -- Line: 5697
                    -- upvalues: PlayAttachment (ref), u657 (copy)
                    PlayAttachment(u657);
                end);
                local v658 = u651.Close:Clone();
                v658:ScaleTo(2.8);
                PlayMesh({
                    T = 0,
                    EndT = 0,
                    Model = v658,
                    Anchor = u653.PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, 0, 0),
                    Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                });
                local v659 = u651.RingStart:Clone();
                v659:ScaleTo(2.0999999999999996);
                PlayMesh({
                    T = 0,
                    EndT = 0,
                    Model = v659,
                    Anchor = u653.PrimaryPart.CFrame * CFrame.new(0, 0, -15) * CFrame.Angles(1.5707963267948966, 0, 0),
                    Info = TweenInfo.new(0.1, Enum.EasingStyle.Exponential)
                });
                task.delay(0.05, function() -- Line: 5711
                    -- upvalues: u651 (copy), PlayMesh (ref), u653 (copy), QuickFX (ref), u652 (copy), LifeScale (ref), PlayAttachment (ref), task_wait (copy)
                    local v660 = u651.Open:Clone();
                    v660:ScaleTo(1.4);
                    PlayMesh({
                        T = 0,
                        EndT = 1,
                        Model = v660,
                        Anchor = u653.PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                    local v661 = u651.Bright:Clone();
                    v661:ScaleTo(2.0999999999999996);
                    PlayMesh({
                        T = 0,
                        EndT = 1,
                        Model = v661,
                        Anchor = u653.PrimaryPart.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                    });
                    local v662 = u651.FasterShard:Clone();
                    v662:ScaleTo(2.0999999999999996);
                    PlayMesh({
                        T = 0,
                        EndT = 0,
                        Model = v662,
                        Anchor = u653.PrimaryPart.CFrame * CFrame.Angles(0, 1.5707963267948966, 0),
                        Info = TweenInfo.new(0.05, Enum.EasingStyle.Sine)
                    });
                    local v663 = u651.Time:Clone();
                    v663:ScaleTo(2.0999999999999996);
                    PlayMesh({
                        T = 0.25,
                        EndT = 1,
                        Model = v663,
                        Anchor = u653.PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, -1.5707963267948966, 0),
                        Info = TweenInfo.new(0.15, Enum.EasingStyle.Quad)
                    });
                    local v664 = u651.SMoker:Clone();
                    v664:ScaleTo(1.4);
                    PlayMesh({
                        T = 1,
                        EndT = 1,
                        Model = v664,
                        Anchor = u653.PrimaryPart.CFrame * CFrame.new(0, 0, 30) * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                    });

                    for i = 1, 3 do
                        local v665 = u651.RingEnd:Clone();
                        v665:ScaleTo((0.8 - i / 10) * 1.4);
                        PlayMesh({
                            T = 0,
                            EndT = 0,
                            Model = v665,
                            Anchor = u653.PrimaryPart.CFrame * CFrame.new(0, 0, i * -20) * CFrame.Angles(-1.5707963267948966, 0, 0),
                            Info = TweenInfo.new(i * 0.2 / 10, Enum.EasingStyle.Sine)
                        });
                        local v666 = u651.RingEnd:Clone();
                        v666:ScaleTo((0.8 - i / 10) * 1.4);
                        PlayMesh({
                            T = 0,
                            EndT = 1,
                            Model = v666,
                            Anchor = u653.PrimaryPart.CFrame * CFrame.new(0, 0, i * -50) * CFrame.Angles(-1.5707963267948966, 0, 0),
                            Info = TweenInfo.new(i * 0.4 / 10, Enum.EasingStyle.Sine)
                        });
                        local v667 = u651.oooh:Clone();
                        v667:ScaleTo((3.8 - i / 10) * 1.4);
                        PlayMesh({
                            T = 0,
                            EndT = 1,
                            Model = v667,
                            Anchor = u653.PrimaryPart.CFrame * CFrame.new(0, 0, i * -33) * CFrame.Angles(-1.5707963267948966, 0, 0),
                            Info = TweenInfo.new(i / 20 + 0.1, Enum.EasingStyle.Sine)
                        });
                        local u668 = QuickFX({
                            FX = u651.HMMM,
                            Anchor = v667.PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, 0, 0),
                            Maid = u652._maid
                        });
                        LifeScale({
                            Scale = 1,
                            FX = u668
                        });
                        u668:ScaleTo((4.8 - i / 10) * 1.4);
                        local v669 = i;

                        for _, descendant in pairs(u668:GetDescendants()) do
                            local Attribute = descendant:GetAttribute("EmitCount");

                            if Attribute then
                                descendant:SetAttribute("EmitCount", (math.clamp(Attribute / 2, 1, (1 / 0))));
                            end;
                        end;

                        task.delay(0.32, function() -- Line: 5763
                            -- upvalues: PlayAttachment (ref), u668 (copy)
                            PlayAttachment(u668);
                        end);
                        local v670 = u651.oooh:Clone();
                        v670:ScaleTo((2.8 - v669 / 10) * 1.4);
                        PlayMesh({
                            T = 0,
                            EndT = 1,
                            Model = v670,
                            Anchor = u653.PrimaryPart.CFrame * CFrame.new(0, 0, v669 * -13) * CFrame.Angles(-1.5707963267948966, 0, 0),
                            Info = TweenInfo.new(v669 / 20 + 0.03, Enum.EasingStyle.Sine)
                        });
                        local v671 = u651.oooh:Clone();
                        v671:ScaleTo((1.8 - v669 / 10) * 1.4);
                        PlayMesh({
                            T = 0,
                            EndT = 1,
                            Model = v671,
                            Anchor = u653.PrimaryPart.CFrame * CFrame.new(0, 0, v669 * -5) * CFrame.Angles(-1.5707963267948966, 0, 0),
                            Info = TweenInfo.new(v669 / 20 + 0.05, Enum.EasingStyle.Sine)
                        });
                        task_wait(0.05);
                    end;

                    local v672 = u651.FasterShard2:Clone();
                    v672:ScaleTo(2.0999999999999996);
                    PlayMesh({
                        T = 0,
                        EndT = 0,
                        Model = v672,
                        Anchor = u653.PrimaryPart.CFrame * CFrame.Angles(0, 1.5707963267948966, 0),
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                    local v673 = u651.FasterShard3:Clone();
                    v673:ScaleTo(2.0999999999999996);
                    PlayMesh({
                        T = 0,
                        EndT = 0,
                        Model = v673,
                        Anchor = u653.PrimaryPart.CFrame * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                    local v674 = u651.Time2:Clone();
                    v674:ScaleTo(1.4);
                    PlayMesh({
                        T = 0.25,
                        EndT = 0,
                        Model = v674,
                        Anchor = u653.PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, -1.5707963267948966, 0),
                        Info = TweenInfo.new(0.05, Enum.EasingStyle.Sine)
                    });
                    local v675 = u651.Time2:Clone();
                    v675:ScaleTo(1.54);
                    PlayMesh({
                        T = 0.25,
                        EndT = 1,
                        Model = v675,
                        Anchor = u653.PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, -1.5707963267948966, 0),
                        Info = TweenInfo.new(0.15, Enum.EasingStyle.Sine)
                    });
                    local v676 = u651.Final:Clone();
                    v676:ScaleTo(1.54);
                    PlayMesh({
                        T = 0,
                        EndT = 1,
                        Model = v676,
                        Anchor = u653.PrimaryPart.CFrame * CFrame.new(0, 0, -80) * CFrame.Angles(0, 1.5707963267948966, 0),
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });

                    for i = 1, 3 do
                        local v677 = u651.SMoker:Clone();
                        v677:ScaleTo((1 - i / 10) * 1.4);
                        PlayMesh({
                            T = 1,
                            EndT = 1,
                            Model = v677,
                            Anchor = u653.PrimaryPart.CFrame * CFrame.new(0, 0, 10) * CFrame.new(0, 0, i * -5) * CFrame.Angles(0, -1.5707963267948966, 0),
                            Info = TweenInfo.new(i / 20 + 0.1, Enum.EasingStyle.Sine)
                        });

                        if i == 2 then
                            local v678 = u651.Classic:Clone();
                            v678:ScaleTo(4.34);
                            PlayMesh({
                                T = 0,
                                EndT = 0,
                                Model = v678,
                                Anchor = u653.PrimaryPart.CFrame * CFrame.new(0, 0, 11) * CFrame.Angles(0, 3.141592653589793, 0),
                                Info = TweenInfo.new(0.05, Enum.EasingStyle.Sine)
                            });
                        end;

                        task_wait(0.03);
                        local _ = i;
                    end;

                    local v679 = u651.SideLines:Clone();
                    v679:ScaleTo(1.54);
                    PlayMesh({
                        T = 0.3,
                        EndT = 1,
                        Model = v679,
                        Anchor = u653.PrimaryPart.CFrame * CFrame.new(0, 0, 11) * CFrame.Angles(0, 0, 0),
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                    local v680 = u651.Real:Clone();
                    v680:ScaleTo(1.54);
                    PlayMesh({
                        T = 0,
                        EndT = 0,
                        Model = v680,
                        Anchor = u653.PrimaryPart.CFrame * CFrame.new(0, 0, 11) * CFrame.Angles(1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(0.07, Enum.EasingStyle.Sine)
                    });
                end);

                for _, descendant in pairs(u653:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                            TimeScale = 1
                        }):Play();
                    end;
                end;

                local v681 = QuickFX({
                    FX = u651.Hit,
                    Maid = u652._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(-0.7, 0.2, -10)
                });
                LifeScale({
                    Scale = 0.5,
                    FX = v681
                });
                v681:ScaleTo(2.5);
                PlayAttachment(v681);

                for _, descendant in pairs(v654:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        TweenService:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                            TimeScale = 1
                        }):Play();
                    end;
                end;

                task.wait(0.1);
                local u682 = u652._maid:give(u651.InwardShockwave:Clone());
                local Highlight = Instance.new("Highlight");
                Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
                Highlight.FillTransparency = 1;
                Highlight.FillColor = Color3.fromRGB(255, 0, 0);
                Highlight.OutlineColor = Color3.fromRGB(255, 255, 255);
                Highlight.OutlineTransparency = 1;
                Highlight.Parent = u682;
                local u683 = u652._maid:give(Instance.new("NumberValue"));
                u683.Value = 15;
                TweenService:Create(u682, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                    Size = Vector3.new(30, 30, 80)
                }):Play();
                task.delay(0.31, function() -- Line: 5867
                    -- upvalues: TweenService (copy), u682 (copy), task_wait (copy)
                    TweenService:Create(u682, TweenInfo.new(0.04, Enum.EasingStyle.Sine), {
                        Size = Vector3.new(60, 60, 220)
                    }):Play();
                    task_wait(0.05);
                    TweenService:Create(u682, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                        Size = Vector3.new(0.01, 0.01, 130)
                    }):Play();
                    task_wait(0.09);
                    u682:Destroy();
                end);
                TweenService:Create(u683, TweenInfo.new(1.6, Enum.EasingStyle.Bounce), {
                    Value = 0
                }):Play();
                game.Debris:AddItem(u682, 0.5);
                task.delay(0.45, function() -- Line: 5879
                    -- upvalues: QuickFX (ref), u651 (copy), u652 (copy), PrimaryPart (copy), LifeScale (ref), PlayAttachment (ref)
                    local v684 = QuickFX({
                        FX = u651.linePart,
                        Maid = u652._maid,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -10) * CFrame.Angles(1.5707963267948966, 0, 0)
                    });
                    LifeScale({
                        Scale = 0.3,
                        FX = v684
                    });
                    v684:ScaleTo(2);
                    PlayAttachment(v684);
                end);
                task.spawn(function() -- Line: 5886
                    -- upvalues: u682 (copy), PrimaryPart (copy), Random_new_ret (copy), u683 (copy), task_wait (copy)
                    local v685 = tick();

                    while tick() - v685 < 0.5 do
                        if tick() - v685 < 0.3 then
                            u682.CFrame = PrimaryPart.CFrame * CFrame.new(Random_new_ret:NextNumber(-u683.Value, u683.Value), Random_new_ret:NextNumber(-u683.Value, u683.Value), Random_new_ret:NextNumber(-u683.Value, u683.Value)) * CFrame.new(0, 0, -u682.Size.Z / 2);
                        else
                            u682.CFrame = PrimaryPart.CFrame * CFrame.new(Random_new_ret:NextNumber(-u683.Value, u683.Value), Random_new_ret:NextNumber(-u683.Value, u683.Value), Random_new_ret:NextNumber(-u683.Value, u683.Value)) * CFrame.new(0, 0, -u682.Size.Z / 5);
                        end;

                        task_wait(0.001);
                    end;
                end);
                u682.Parent = workspace_Thrown;

                return CONTINUE;
            end
        };
    end)(),
    (function(...) -- Line: 5910
        local Parent = script.Parent.Parent;
        local Shared = require(Parent.Shared);
        local Lib = require(Parent.Lib);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local cs = Shared.cs;
        local ts = Shared.ts;
        local smartEmit = Shared.smartEmit;
        local rnum = Shared.rnum;
        local uis__1063 = Shared.uis__1063;
        local incam = Shared.incam;
        local PlayMesh = Shared.PlayMesh;
        local LifeScale = Shared.LifeScale;
        local QuickFX = Shared.QuickFX;
        local PlayAttachment = Shared.PlayAttachment;
        local Able = Shared.Able;
        local emulateEnvironment = Shared.emulateEnvironment;

        return {
            WindstormFinisher = function(p686, p687, p688, p689) -- Line: 5934, Name: WindstormFinisher
                -- upvalues: emulateEnvironment (copy), Shared (copy), QuickFX (copy), LifeScale (copy), PlayAttachment (copy), PlayMesh (copy), Able (copy), incam (copy), Lib (copy), CONTINUE (copy)
                local char = p686.char;
                local _ = p686.hit;
                local PrimaryPart = char.PrimaryPart;
                local u690, u691 = emulateEnvironment(game.ReplicatedStorage.Resources.WFFinisher, {}, 10);
                game:GetService("TweenService");
                local _ = workspace.Thrown;
                local task_wait = task.wait;
                local Random_new_ret = Random.new();
                local u692 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. p686.id then
                        u692 = v;
                        break;
                    end;
                end;

                if not (u692 and u692.IsPlaying) then
                    return;
                end;

                local g_QuickWeldNew = Shared.g_QuickWeldNew;
                local v693 = QuickFX({
                    FX = u690.Grab,
                    Maid = u691._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 1, -2)
                });
                LifeScale({
                    Scale = 2,
                    FX = v693
                });
                PlayAttachment(v693);
                local v694 = u690.Ring:Clone();
                v694:ScaleTo(0.5);
                PlayMesh({
                    EndT = 0,
                    T = 0.5,
                    Model = v694,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, 0),
                    Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                });
                local v695 = u690.Ring2:Clone();
                v695:ScaleTo(0.7);
                PlayMesh({
                    T = 0.5,
                    Model = v695,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, 0),
                    Info = TweenInfo.new(0.3, Enum.EasingStyle.Exponential)
                });
                local v696 = u690.ForwardWave:Clone();
                v696:ScaleTo(0.1);
                PlayMesh({
                    EndT = 0,
                    Model = v696,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, -1.5707963267948966, 0),
                    Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                });
                local v697 = u690.BROO2:Clone();
                v697:ScaleTo(2);
                PlayMesh({
                    T = 1,
                    EndT = 0,
                    Model = v697,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, 2.5) * CFrame.Angles(0, -1.5707963267948966, 0),
                    Info = TweenInfo.new(0.3, Enum.EasingStyle.Exponential)
                });
                local v698 = QuickFX({
                    FX = u690.Impact,
                    Maid = u691._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(-1.5707963267948966, 0, 0)
                });
                LifeScale({
                    Scale = 0.5,
                    FX = v698
                });
                PlayAttachment(v698);
                local v699 = QuickFX({
                    FX = u690.SmokeBack,
                    Maid = u691._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.3, 0) * CFrame.Angles(1.5707963267948966, 0, 0)
                });
                v699:ScaleTo(1.5);
                PlayAttachment(v699);
                task_wait(1.6);

                if u692 and u692.IsPlaying then
                    local v700 = QuickFX({
                        FX = u690.Wind3,
                        Maid = u691._maid,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(3.141592653589793, 0, 0)
                    });
                    v700:ScaleTo(2);
                    PlayAttachment(v700);
                    local u701 = u691._maid:give(Instance.new("NumberValue"));
                    u701.Value = 0.8;
                    local Torso = char.Torso;
                    local v702 = u690.Pls:Clone();
                    v702:ScaleTo(Random_new_ret:NextNumber(1.1, 1.35) * 0.5 * u701.Value);
                    PlayMesh({
                        T = 0.5,
                        Model = v702,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0),
                        Info = TweenInfo.new(Random_new_ret:NextNumber(0.12, 0.2), Enum.EasingStyle.Sine)
                    });
                    local u703 = {};
                    task.spawn(function() -- Line: 6016
                        -- upvalues: Torso (copy), u692 (ref), u703 (copy)
                        while Torso.Parent do
                            if not (u692 and u692.IsPlaying) then
                                return;
                            end;

                            for _, v in pairs(u703) do
                                if v.Name == "Dotted" then
                                    v.C0 = v.C0 * CFrame.Angles(0, 0.17453292519943295, 0);
                                else
                                    v.C0 = v.C0 * CFrame.Angles(0, 0.2617993877991494, 0);
                                end;
                            end;

                            game:GetService("RunService").RenderStepped:Wait();
                        end;
                    end);
                    local u704 = g_QuickWeldNew({
                        FX = u690.GoingUp,
                        Maid = u691._maid,
                        P = char.Torso
                    });
                    Able({
                        On = true,
                        FX = u704
                    });
                    task.spawn(function() -- Line: 6034
                        -- upvalues: Able (ref), u704 (copy), task_wait (copy), u692 (ref), QuickFX (ref), u690 (copy), u691 (copy), PrimaryPart (copy), LifeScale (ref), PlayAttachment (ref), PlayMesh (ref), incam (ref), char (copy), u701 (copy), Torso (copy), Random_new_ret (copy), u703 (copy), Lib (ref), char (copy)
                        local u705 = tick();
                        local u706 = nil;

                        local function conz() -- Line: 6037
                            -- upvalues: u706 (ref), Able (ref), u704 (ref), task_wait (ref), u692 (ref), QuickFX (ref), u690 (ref), u691 (ref), PrimaryPart (ref), LifeScale (ref), PlayAttachment (ref), PlayMesh (ref)
                            if u706 then
                                u706();
                            end;

                            Able({
                                On = false,
                                FX = u704
                            });
                            task_wait(1.15);

                            if not (u692 and u692.IsPlaying) then
                                return;
                            end;

                            local v707 = QuickFX({
                                FX = u690.Boom,
                                Maid = u691._maid,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0)
                            });
                            LifeScale({
                                Scale = 0.2,
                                FX = v707
                            });
                            PlayAttachment(v707);
                            local v708 = QuickFX({
                                FX = u690.Knee,
                                Maid = u691._maid,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(1.5707963267948966, 0, 0)
                            });
                            v708:ScaleTo(1.5);
                            LifeScale({
                                Scale = 0.5,
                                FX = v708
                            });
                            PlayAttachment(v708);
                            local v709 = u690.Shockwave:Clone();
                            v709:ScaleTo(1.5);
                            PlayMesh({
                                EndT = 0,
                                T = 0.5,
                                Model = v709,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 32 * v709:GetScale(), 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                                Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                            });
                        end;

                        u706 = shared.loop(function() -- Line: 6065
                            -- upvalues: u705 (copy), conz (copy), u692 (ref), incam (ref), char (ref), u690 (ref), u701 (ref), Torso (ref), PlayMesh (ref), Random_new_ret (ref), u703 (ref), Lib (ref), char (ref)
                            if tick() - u705 > 0.6 then
                                return conz();
                            end;

                            if not (u692 and u692.IsPlaying) then
                                return conz();
                            end;

                            if incam(char.Torso.Position) then
                                local v710 = u690.TBottom:Clone();
                                v710:ScaleTo(3.25 * u701.Value);
                                v710:SetPrimaryPartCFrame(Torso.CFrame);
                                PlayMesh({
                                    T = 0.8,
                                    Skip = true,
                                    Model = v710,
                                    Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                                });
                                local Weld = Instance.new("Weld");
                                Weld.Part0 = v710.PrimaryPart;
                                Weld.Part1 = Torso;
                                Weld.Parent = v710.PrimaryPart;
                                local v711 = u690.Torn:Clone();
                                v711:ScaleTo(Random_new_ret:NextNumber(0.32, 0.33) * u701.Value * 5);
                                v711:SetPrimaryPartCFrame(Torso.CFrame * CFrame.new(0, v711.PrimaryPart.Size.Y / 4, 0));
                                PlayMesh({
                                    T = 1,
                                    Skip = true,
                                    Model = v711,
                                    Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                                });
                                local Weld2 = Instance.new("Weld");
                                Weld2.Part0 = v711.PrimaryPart;
                                Weld2.Part1 = Torso;
                                Weld2.Parent = v711.PrimaryPart;
                                Weld2.C0 = CFrame.new(0, Random_new_ret:NextNumber(-7, -3) * u701.Value, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
                                table.insert(u703, Weld2);
                                local v712 = u690.Torn2:Clone();
                                v712:ScaleTo(Random_new_ret:NextNumber(0.4, 0.6) * u701.Value * 3);
                                v712:SetPrimaryPartCFrame(Torso.CFrame * CFrame.new(0, v711.PrimaryPart.Size.Y / 4, 0));
                                PlayMesh({
                                    T = 1,
                                    Skip = true,
                                    Model = v712,
                                    Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                                });
                                local Weld3 = Instance.new("Weld");
                                Weld3.Part0 = v712.PrimaryPart;
                                Weld3.Part1 = Torso;
                                Weld3.C0 = CFrame.new(0, Random_new_ret:NextNumber(-10, -5) * u701.Value, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
                                Weld3.Parent = v712.PrimaryPart;
                                table.insert(u703, Weld3);
                                local v713 = u690.Bottoms2:Clone();
                                v713:ScaleTo(1.25 * u701.Value);
                                v713:SetPrimaryPartCFrame(Torso.CFrame * CFrame.new(0, v711.PrimaryPart.Size.Y / 4, 0));
                                PlayMesh({
                                    T = 1,
                                    Skip = true,
                                    Model = v713,
                                    Info = TweenInfo.new(0.6, Enum.EasingStyle.Sine)
                                });
                                local Weld4 = Instance.new("Weld");
                                Weld4.Part0 = v713.PrimaryPart;
                                Weld4.Part1 = Torso;
                                Weld4.C0 = CFrame.new(0, -1, 0);
                                Weld4.Parent = v713.PrimaryPart;
                                table.insert(u703, Weld4);
                                local v714 = u690.WindTimeGreen:Clone();
                                v714:ScaleTo(Random_new_ret:NextNumber(0.8, 1.3) * u701.Value);
                                local v715 = Torso.CFrame * CFrame.new(0, Random_new_ret:NextNumber(4, 15), 0);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(-35, 35);
                                local math_rad_ret = math.rad(math_random_ret);
                                local math_random_ret2 = math.random(0, 360);
                                local math_rad_ret2 = math.rad(math_random_ret2);
                                local math_random_ret3 = math.random(-35, 35);
                                v714:SetPrimaryPartCFrame(v715 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))));
                                PlayMesh({
                                    T = 0.8,
                                    Model = v714,
                                    Info = TweenInfo.new(Random_new_ret:NextNumber(0.12, 0.2), Enum.EasingStyle.Sine)
                                });
                                local v716 = u690.WindTime:Clone();
                                v716:ScaleTo(Random_new_ret:NextNumber(1.1, 1.35) * u701.Value);
                                local v717 = Torso.CFrame * CFrame.new(0, Random_new_ret:NextNumber(4, 15), 0);
                                local CFrame_Angles2 = CFrame.Angles;
                                local math_random_ret4 = math.random(-35, 35);
                                local math_rad_ret3 = math.rad(math_random_ret4);
                                local math_random_ret5 = math.random(0, 360);
                                local math_rad_ret4 = math.rad(math_random_ret5);
                                local math_random_ret6 = math.random(-35, 35);
                                v716:SetPrimaryPartCFrame(v717 * CFrame_Angles2(math_rad_ret3, math_rad_ret4, (math.rad(math_random_ret6))));
                                PlayMesh({
                                    T = 0.9,
                                    Model = v716,
                                    Info = TweenInfo.new(Random_new_ret:NextNumber(0.12, 0.2), Enum.EasingStyle.Sine)
                                });
                                local v718 = u690.WindTime:Clone();
                                v718:ScaleTo(Random_new_ret:NextNumber(1.5, 3));
                                local v719 = {
                                    T = 0.95,
                                    Model = v718
                                };
                                local v720 = Lib.getTorsoCF(char) * CFrame.new(0, Random_new_ret:NextNumber(0, 0.5), 0);
                                local CFrame_Angles3 = CFrame.Angles;
                                local v721 = Random_new_ret:NextNumber(-25, 25);
                                local math_rad_ret5 = math.rad(v721);
                                local v722 = Random_new_ret:NextNumber(0, 360);
                                local math_rad_ret6 = math.rad(v722);
                                local v723 = Random_new_ret:NextNumber(-25, 25);
                                v719.Anchor = v720 * CFrame_Angles3(math_rad_ret5, math_rad_ret6, (math.rad(v723)));
                                v719.Info = TweenInfo.new(Random_new_ret:NextNumber(0.3, 0.5), Enum.EasingStyle.Sine);
                                PlayMesh(v719);
                                local v724 = u690.BROO:Clone();
                                v724:ScaleTo(Random_new_ret:NextNumber(0.25, 0.7) * 5 * u701.Value);
                                PlayMesh({
                                    T = 1,
                                    EndT = 1,
                                    Model = v724,
                                    Anchor = char.Torso.CFrame * CFrame.new(0, 10, 0) * CFrame.Angles(0, 0, -1.5707963267948966),
                                    Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                                });
                            end;
                        end, 15);
                    end);

                    return CONTINUE;
                end;
            end,

            HeadFirstLerp = function(u725, p726, p727, p728) -- Line: 6171, Name: HeadFirstLerp
                -- upvalues: ts (copy), Shared (copy), CONTINUE (copy)
                task.delay(2.617, function() -- Line: 6173
                    -- upvalues: u725 (copy), ts (ref), Shared (ref)
                    local Character = u725.Character;
                    local CFrame2 = Character.HumanoidRootPart.CFrame;
                    local CFrame_new_ret = CFrame.new(u725.gpos + Vector3.new(0, 4, 0));
                    local v729 = tick();

                    local function customLerp(p730) -- Line: 6184
                        return p730 ^ 3;
                    end;

                    local v731 = 0;

                    while v731 < 3.666 do
                        v731 = tick() - v729;
                        local v732 = CFrame2:Lerp(CFrame_new_ret, (v731 / 3.666) ^ 3);
                        ts:Create(Character.HumanoidRootPart, TweenInfo.new(0.008, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                            CFrame = v732
                        }):Play();
                        game:GetService("RunService").Heartbeat:Wait();
                    end;

                    for i = 1, 3 do
                        Shared.repfire({
                            Effect = "Ground Crater",
                            Seed = u725.Seed + i,
                            start = CFrame_new_ret.Position + Vector3.new(0, 0.1, 0),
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

                    Character.HumanoidRootPart.CFrame = CFrame_new_ret;
                end);

                return CONTINUE;
            end,

            CoverFloor = function(p733, p734, p735, p736) -- Line: 6232, Name: CoverFloor
                -- upvalues: cs (copy), CONTINUE (copy)
                if p733.Remove then
                    for _, v in pairs(cs:GetTagged("floorid" .. p733.ID)) do
                        v:Destroy();
                    end;

                    return;
                end;

                local v737 = nil;

                for _, v in pairs(p733.Floors) do
                    if v737 ~= nil and not v737.Parent then
                        break;
                    end;

                    v737 = Instance.new("Part");
                    v737.Anchored = true;
                    v737.CanCollide = true;
                    v737.CanTouch = false;
                    v737.CanQuery = false;
                    v737.Transparency = 1;
                    v737.Size = v.Size;
                    v737.Color = v.Color;
                    v737.Material = v.Material;
                    v737.CFrame = v.CFrame;
                    cs:AddTag(v737, "floorid" .. p733.ID);
                    v737.Parent = workspace.Thrown;
                    game:GetService("Debris"):AddItem(v737, 10);
                    task.wait();
                end;

                return CONTINUE;
            end,

            CollateralRuinVFX = function(p738, p739, p740, p741) -- Line: 6267, Name: CollateralRuinVFX
                -- upvalues: smartEmit (copy), CONTINUE (copy)
                local char = p738.char;
                local Collat = game.ReplicatedStorage.Resources.Collat;
                local timeScale = p738.timeScale;
                local u742 = {};
                local seed = p738.seed;

                if p738.explode then
                    task.delay(0, function() -- Line: 6276
                        -- upvalues: char (copy), seed (copy), Collat (copy), smartEmit (ref)
                        for _, descendant in pairs(char.HumanoidRootPart["Spin" .. seed]:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;

                        local TweenService = game:GetService("TweenService");
                        local workspace_Thrown = workspace.Thrown;
                        local u743 = Collat.ExplosionCharged:Clone();
                        task.delay(5, function() -- Line: 6283
                            -- upvalues: u743 (copy)
                            u743:Destroy();
                        end);
                        local Wind = u743.Wind;
                        TweenService:Create(Wind, TweenInfo.new(3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Orientation = Wind.Orientation + Vector3.new(0, 100, 0)
                        }):Play();
                        local PointLight = u743.RootPos.Attachment.PointLight;
                        PointLight.Enabled = true;
                        TweenService:Create(PointLight, TweenInfo.new(0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                            Brightness = 0,
                            Range = 20
                        }):Play();
                        task.spawn(function() -- Line: 6296
                            -- upvalues: u743 (copy), TweenService (copy)
                            local Decal = u743.Floor.Decal;
                            Decal.Transparency = 0;
                            task.wait(0.1);
                            TweenService:Create(Decal, TweenInfo.new(0.85, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                Color3 = Color3.fromRGB(0, 0, 0)
                            }):Play();
                            task.wait(0.5);
                            TweenService:Create(Decal, TweenInfo.new(2, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
                                Transparency = 1
                            }):Play();
                        end);

                        for _, descendant in pairs(u743:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        u743:SetPrimaryPartCFrame(char.HumanoidRootPart.CFrame);
                        u743.Parent = workspace_Thrown;
                        task.spawn(function() -- Line: 6313
                            -- upvalues: u743 (copy), TweenService (copy)
                            local RedDots = u743.RedDots;
                            local BigRed = u743.BigRed;

                            for _, descendant in pairs(u743.Beams:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    descendant.Enabled = true;
                                    descendant.TextureSpeed = descendant.TextureSpeed * Random.new():NextNumber(2, 2.5);
                                    task.delay(0.065, function() -- Line: 6321
                                        -- upvalues: TweenService (ref), descendant (copy)
                                        TweenService:Create(descendant, TweenInfo.new(2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                            TextureSpeed = -0.2
                                        }):Play();
                                        TweenService:Create(descendant, TweenInfo.new(2, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
                                            Brightness = 0
                                        }):Play();
                                    end);
                                end;
                            end;

                            for _, descendant in pairs(RedDots:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    descendant.Enabled = true;
                                    descendant.TextureSpeed = descendant.TextureSpeed * Random.new():NextNumber(2, 2.25);
                                    TweenService:Create(descendant, TweenInfo.new(2.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                        TextureSpeed = -0.5
                                    }):Play();
                                    task.delay(1.5, function() -- Line: 6335
                                        -- upvalues: TweenService (ref), descendant (copy)
                                        TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
                                            Brightness = 0,
                                            LightEmission = 1
                                        }):Play();
                                    end);
                                end;
                            end;

                            for _, descendant in pairs(BigRed:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    descendant.Enabled = true;
                                    descendant.TextureSpeed = descendant.TextureSpeed * Random.new():NextNumber(1.2, 1.6);
                                    TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                        TextureSpeed = -1,
                                        Width1 = 70
                                    }):Play();
                                    task.delay(0.6, function() -- Line: 6348
                                        -- upvalues: TweenService (ref), descendant (copy)
                                        TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
                                            Brightness = 0,
                                            LightEmission = 1
                                        }):Play();
                                    end);
                                end;
                            end;
                        end);
                    end);

                    return;
                end;

                local u744 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == p738.anim then
                        u744 = v;
                        break;
                    end;
                end;

                local u745 = {};

                for _, child in pairs(Collat:GetChildren()) do
                    if child:IsA("Part") then
                        local v746 = char:FindFirstChild(child.Name);

                        if v746 then
                            if not u745[v746.Name] then
                                u745[v746.Name] = {};
                            end;

                            for _, child2 in pairs(child:GetChildren()) do
                                local v747 = child2:Clone();
                                v747.Name = v747.Name .. seed;
                                v747.Parent = v746;
                                table.insert(u742, v747);
                                u745[v746.Name][v747.Name] = child2;
                            end;
                        end;
                    end;
                end;

                task.delay(6, function() -- Line: 6388
                    -- upvalues: u742 (copy), u745 (copy)
                    for _, v in pairs(u742) do
                        if typeof(v) == "RBXScriptConnection" then
                            v:Disconnect();
                        else
                            v:Destroy();
                        end;
                    end;

                    table.clear(u742);
                    table.clear(u745);
                end);
                table.insert(u742, u744.Stopped:Connect(function() -- Line: 6400
                    -- upvalues: char (copy), seed (copy)
                    for _, descendant in pairs(char.HumanoidRootPart["Spin" .. seed]:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;
                end));
                task.delay(0.48, function() -- Line: 6404
                    -- upvalues: char (copy), seed (copy), smartEmit (ref), Collat (copy)
                    for _, descendant in pairs(char.HumanoidRootPart["WindupEmit" .. seed]:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;

                    local TweenService = game:GetService("TweenService");
                    local _ = Collat.CollateralFX;
                    local workspace_Thrown = workspace.Thrown;
                    task.spawn(function() -- Line: 6411
                        -- upvalues: char (ref), seed (ref), smartEmit (ref)
                        local function spinemit() -- Line: 6413
                            -- upvalues: char (ref), seed (ref), smartEmit (ref)
                            for _, descendant in pairs(char.Torso["TorsoWindup" .. seed]:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end;
                            end;
                        end;

                        spinemit();
                        task.wait(0.07);
                        spinemit();
                        task.wait(0.07);
                        spinemit();
                        task.wait(0.07);
                    end);
                    local u748 = Collat.WindupWind:Clone();
                    u748:PivotTo(char.PrimaryPart.CFrame * CFrame.new(
                        0,
                        0,
                        -0.000122070312,
                        1,
                        4.41075736e-6,
                        -1.19208789e-6,
                        -4.41075235e-6,
                        1,
                        3.93391656e-6,
                        1.19210517e-6,
                        -3.93391065e-6,
                        1
                    ));
                    u748.Parent = workspace.Thrown;

                    for _, descendant in pairs(u748:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;

                    task.spawn(function() -- Line: 6430
                        -- upvalues: u748 (copy), TweenService (copy)
                        local Wind = u748.Wind;
                        TweenService:Create(Wind, TweenInfo.new(1.6, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            Orientation = Wind.Orientation + Vector3.new(0, -180, 0)
                        }):Play();
                    end);
                    u748:SetPrimaryPartCFrame(char.HumanoidRootPart.CFrame);
                    u748.Parent = workspace_Thrown;
                    task.delay(5, function() -- Line: 6443
                        -- upvalues: u748 (copy)
                        u748:Destroy();
                    end);
                    task.spawn(function() -- Line: 6447
                        -- upvalues: u748 (copy), TweenService (copy)
                        local Start = u748.WindWave.Start;
                        local End = u748.WindWave.End;
                        Start.Decal.Transparency = 0.72;
                        TweenService:Create(Start, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            CFrame = End.CFrame
                        }):Play();
                        TweenService:Create(Start.Mesh, TweenInfo.new(0.85, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            Scale = End.Mesh.Scale
                        }):Play();
                        TweenService:Create(Start.Decal, TweenInfo.new(0.85, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Transparency = 1
                        }):Play();
                    end);
                    task.spawn(function() -- Line: 6463
                        -- upvalues: u748 (copy), TweenService (copy)
                        local Start = u748.WindPillar.Start;
                        local End = u748.WindPillar.End;
                        Start.Decal.Transparency = 0.72;
                        TweenService:Create(Start, TweenInfo.new(0.75, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            CFrame = End.CFrame
                        }):Play();
                        TweenService:Create(Start.Mesh, TweenInfo.new(0.75, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            Scale = End.Mesh.Scale
                        }):Play();
                        TweenService:Create(Start.Decal, TweenInfo.new(0.75, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Transparency = 1
                        }):Play();
                    end);
                end);
                task.delay(0.65, function() -- Line: 6480
                    -- upvalues: char (copy), seed (copy)
                    for _, descendant in pairs(char["Left Arm"]["WindupGlow" .. seed]:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = true;
                        end;
                    end;

                    for _, descendant in pairs(char.HumanoidRootPart["WindupRings" .. seed]:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = true;
                        end;
                    end;
                end);
                task.delay(1.11, function() -- Line: 6487
                    -- upvalues: u744 (ref), char (copy), seed (copy), u742 (copy), timeScale (copy)
                    if u744 and u744.IsPlaying then
                        for _, descendant in pairs(char.HumanoidRootPart["Spin" .. seed]:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = true;
                            end;
                        end;

                        local PropertyChangedSignal = timeScale:GetPropertyChangedSignal("Value");
                        table.insert(u742, PropertyChangedSignal:Connect(function() -- Line: 6492
                            -- upvalues: char (ref), seed (ref), timeScale (ref)
                            for _, descendant in pairs(char.HumanoidRootPart["Spin" .. seed]:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.TimeScale = timeScale.Value;
                                end;
                            end;
                        end));
                    end;

                    for _, descendant in pairs(char["Left Arm"]["WindupGlow" .. seed]:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;

                    for _, descendant in pairs(char.HumanoidRootPart["WindupRings" .. seed]:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;
                end);

                return CONTINUE;
            end,

            SorcererWallCombo = function(p749, p750, p751, p752) -- Line: 6511, Name: SorcererWallCombo
                -- upvalues: plr (copy), smartEmit (copy), CONTINUE (copy)
                local u753 = p749.Character == plr.Character and true or p749.Hit == plr.Character;
                local TweenService = game:GetService("TweenService");
                local u754 = game.ReplicatedStorage.Resources.Sorcerer.WallFX:Clone();
                u754:PivotTo(p749.hitgoal * CFrame.new(0, 0, 1));
                u754.Parent = workspace.Thrown;
                local u755 = game.ReplicatedStorage.Resources.Sorcerer.Lighting:Clone();
                u755.Parent = game.Lighting;
                local u756 = game.ReplicatedStorage.Resources.Sorcerer.LimitlessBarrier:Clone();
                u756:PivotTo(p749.selfgoal);
                u756.Parent = workspace.Thrown;
                task.delay(10, function() -- Line: 6528
                    -- upvalues: u756 (copy)
                    u756:Destroy();
                end);
                task.delay(20, function() -- Line: 6531
                    -- upvalues: u754 (copy), u755 (copy)
                    u754:Destroy();
                    u755:Destroy();
                end);
                local Sphere = u756.Sphere;
                task.delay(0.085, function() -- Line: 6538
                    -- upvalues: u754 (copy), smartEmit (ref)
                    for _, descendant in pairs(u754.FirstSlam:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;
                end);
                task.delay(1.26, function() -- Line: 6544
                    -- upvalues: u753 (copy), u755 (copy), TweenService (copy), u754 (copy), u756 (copy), smartEmit (ref), Sphere (copy)
                    task.spawn(function() -- Line: 6547
                        -- upvalues: u753 (ref), u755 (ref), TweenService (ref)
                        if not u753 then
                            return;
                        end;

                        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
                        ColorCorrectionEffect.Name = "cloned";
                        ColorCorrectionEffect.Parent = game.Lighting;
                        local BarrierScreen = u755.BarrierScreen;
                        TweenService:Create(ColorCorrectionEffect, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Brightness = BarrierScreen.Brightness,
                            Contrast = BarrierScreen.Contrast,
                            Saturation = BarrierScreen.Saturation,
                            TintColor = BarrierScreen.TintColor
                        }):Play();
                        task.wait(2);
                        TweenService:Create(ColorCorrectionEffect, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                            Brightness = 0,
                            Contrast = 0,
                            Saturation = 0
                        }):Play();
                        task.wait(1);
                        ColorCorrectionEffect:Destroy();
                    end);
                    task.spawn(function() -- Line: 6577
                        -- upvalues: u754 (ref), TweenService (ref)
                        u754.Final.BarrierCrater.Transparency = 0;
                        u754.Final.FinalCrater.Transparency = 0;
                        u754.Final.FinalCrater.Color3 = Color3.fromRGB(100, 600, 2000);
                        TweenService:Create(u754.Final.FinalCrater, TweenInfo.new(4, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
                            Transparency = 1,
                            Color3 = Color3.fromRGB(0, 0, 0)
                        }):Play();
                        task.wait(5);
                        TweenService:Create(u754.Final.BarrierCrater, TweenInfo.new(3, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
                            Transparency = 1
                        }):Play();
                    end);
                    task.spawn(function() -- Line: 6587
                        -- upvalues: u753 (ref), TweenService (ref)
                        if not u753 then
                            return;
                        end;

                        local workspace_Camera = workspace.Camera;
                        TweenService:Create(workspace_Camera, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                            FieldOfView = 80
                        }):Play();
                        task.wait(2.14);
                        TweenService:Create(workspace_Camera, TweenInfo.new(1.35, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                            FieldOfView = 65
                        }):Play();
                    end);

                    for _, descendant in pairs(u756.Core.Appear:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant.Name);
                        end;
                    end;

                    for _, descendant in pairs(u756.Core.BarrierFX:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = true;
                        end;
                    end;

                    task.delay(2, function() -- Line: 6598
                        -- upvalues: u756 (ref)
                        for _, descendant in pairs(u756.Core.BarrierFX:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end);

                    for _, descendant in pairs(u756.Core.BeamRings:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            descendant.Enabled = true;
                            TweenService:Create(descendant, TweenInfo.new(2.15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                Brightness = 0
                            }):Play();
                        end;
                    end;

                    local function Wind() -- Line: 6608
                        -- upvalues: u756 (ref), TweenService (ref)
                        local v757 = u756.WindRing:Clone();
                        local math_random_ret = math.random(0, 360);
                        v757:SetPrimaryPartCFrame(v757.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(math_random_ret), 0));
                        local End = v757.End;
                        local v758 = v757.Start:Clone();
                        v758.Name = "ClonedMesh";
                        v758.Parent = u756.CurrentTweens;
                        TweenService:Create(v758.Decal, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                            Transparency = 0.9
                        }):Play();
                        TweenService:Create(v758, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Size = End.Size,
                            CFrame = End.CFrame
                        }):Play();
                        TweenService:Create(v758.Mesh, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Scale = End.Mesh.Scale
                        }):Play();
                        task.wait(0.2);
                        TweenService:Create(v758.Decal, TweenInfo.new(1, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            Transparency = 1
                        }):Play();
                        task.wait(1.2);
                        v758:Destroy();
                    end;

                    local function Pulse() -- Line: 6653
                        -- upvalues: Sphere (ref), u756 (ref), TweenService (ref)
                        local v759 = Random.new():NextNumber(24, 26);
                        local v760 = Sphere:Clone();
                        v760.Name = "Cloned";
                        v760.Parent = u756.CurrentTweens;
                        TweenService:Create(v760, TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            Transparency = 3.65,
                            Size = Vector3.new(v759, v759, v759)
                        }):Play();
                        task.wait(0.3);
                        TweenService:Create(v760, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Size = Vector3.new(0, 0, 0),
                            Transparency = 1
                        }):Play();
                        task.wait(0.3);
                        v760:Destroy();
                    end;

                    task.spawn(function() -- Line: 6666
                        -- upvalues: Pulse (copy)
                        for i = 1, 13 do
                            spawn(Pulse);
                            task.wait(0.15);
                            local _ = i;
                        end;
                    end);

                    for i = 1, 13 do
                        spawn(Wind);
                        task.wait(0.15);
                        local _ = i;
                    end;
                end);
                task.delay(3.8, function() -- Line: 6681
                    -- upvalues: u756 (copy), smartEmit (ref), u754 (copy), u753 (copy), u755 (copy), TweenService (copy), Sphere (copy)
                    for _, descendant in pairs(u756.Core.EndEmit:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;

                    for _, descendant in pairs(u754.Final:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;

                    task.spawn(function() -- Line: 6687
                        -- upvalues: u753 (ref), u755 (ref), TweenService (ref)
                        if not u753 then
                            return;
                        end;

                        local ImpactFrameWhite = u755.ImpactFrameWhite;
                        ImpactFrameWhite.Enabled = true;
                        task.wait(0.045);
                        ImpactFrameWhite.Enabled = false;
                        ImpactFrameWhite.Enabled = true;
                        task.wait(0.045);
                        ImpactFrameWhite.Enabled = false;
                        local v761 = u755.BarrierFinal:Clone();
                        v761.Name = "cloned2";
                        v761.Parent = game.Lighting;
                        TweenService:Create(v761, TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Brightness = 0,
                            Contrast = 0,
                            Saturation = 0,
                            TintColor = Color3.fromRGB(255, 255, 255)
                        }):Play();
                        task.wait(1.5);
                        v761:Destroy();
                    end);
                    task.spawn(function() -- Line: 6706
                        -- upvalues: u753 (ref), TweenService (ref)
                        if not u753 then
                            return;
                        end;

                        local workspace_Camera = workspace.Camera;
                        TweenService:Create(workspace_Camera, TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            FieldOfView = 98
                        }):Play();
                        task.wait(0.2);
                        TweenService:Create(workspace_Camera, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                            FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70
                        }):Play();
                    end);
                    task.spawn(function() -- Line: 6717
                        -- upvalues: u756 (ref), TweenService (ref)
                        local v762 = u756.WindRing:Clone();
                        local math_random_ret = math.random(0, 360);
                        v762:SetPrimaryPartCFrame(v762.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(math_random_ret), 0));
                        local End2 = v762.End2;
                        local v763 = v762.Start:Clone();
                        v763.Name = "ClonedMesh";
                        v763.Parent = u756.CurrentTweens;
                        TweenService:Create(v763.Decal, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                            Transparency = 0.9
                        }):Play();
                        TweenService:Create(v763, TweenInfo.new(5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                            Size = End2.Size,
                            CFrame = End2.CFrame
                        }):Play();
                        TweenService:Create(v763.Mesh, TweenInfo.new(5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                            Scale = End2.Mesh.Scale
                        }):Play();
                        task.wait(0.2);
                        TweenService:Create(v763.Decal, TweenInfo.new(5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            Transparency = 1
                        }):Play();
                        task.wait(5.2);
                        v763:Destroy();
                    end);

                    local function FinalPulse() -- Line: 6757
                        -- upvalues: Sphere (ref), u756 (ref), TweenService (ref)
                        local v764 = Random.new():NextNumber(55, 50);
                        local v765 = Sphere:Clone();
                        v765.Name = "Cloned";
                        v765.Transparency = 0.01;
                        v765.Material = Enum.Material.Neon;
                        v765.Color = Color3.fromRGB(84, 150, 194);
                        v765.Parent = u756.CurrentTweens;
                        TweenService:Create(v765, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Transparency = 1,
                            Size = Vector3.new(v764, v764, v764)
                        }):Play();
                        task.wait(0.2);
                        v765:Destroy();
                    end;

                    for i = 1, 5 do
                        spawn(FinalPulse);
                        task.wait(0.065);
                        local _ = i;
                    end;
                end);

                return CONTINUE;
            end,

            HeadFirst = function(u766, p767, p768, p769) -- Line: 6781, Name: HeadFirst
                -- upvalues: CONTINUE (copy)
                local val = u766.val;
                local u770 = nil;
                u770 = game:GetService("RunService").Heartbeat:Connect(function(p771) -- Line: 6784
                    -- upvalues: val (copy), u770 (ref), u766 (copy)
                    if not val.Parent or val:GetAttribute("done") then
                        return u770:Disconnect();
                    end;

                    for _, v in pairs(u766.Characters) do
                        local PrimaryPart = v.PrimaryPart;

                        if PrimaryPart then
                            local CFrame2 = PrimaryPart.CFrame;
                            local v772 = {
                                CFrame2:GetComponents(),
                                [2] = val.Value.Y
                            };
                            PrimaryPart.CFrame = CFrame2:lerp(CFrame.new(unpack(v772)), 1 - 5e-31 ^ p771);
                        end;
                    end;
                end);

                return CONTINUE;
            end,

            EnableSpectate = function(p773, p774, p775, p776) -- Line: 6803, Name: EnableSpectate
                -- upvalues: plr (copy), uis__1063 (copy), CONTINUE (copy)
                local Character = plr.Character;
                Character:SetAttribute("Override", true);
                local u777 = {};

                local function shutdown() -- Line: 6808
                    -- upvalues: u777 (copy), plr (ref)
                    for _, v in pairs(u777) do
                        v:Disconnect();
                    end;

                    workspace.CurrentCamera.CameraSubject = plr.Character.Humanoid;
                end;

                local PropertyChangedSignal = Character:GetPropertyChangedSignal("Parent");
                table.insert(u777, PropertyChangedSignal:Connect(function() -- Line: 6815
                    -- upvalues: Character (copy), shutdown (copy)
                    if not Character.Parent then
                        return shutdown();
                    end;
                end));
                local u778 = 0;

                local function next() -- Line: 6822
                    -- upvalues: plr (ref), u778 (ref)
                    local v779 = {};

                    for _, v in pairs(game.Players:GetPlayers()) do
                        if v.Character and (v ~= plr and v.Character:FindFirstChild("Humanoid").Health > 0) then
                            table.insert(v779, v.Character);
                        end;
                    end;

                    u778 = u778 + 1;

                    if u778 > #v779 then
                        u778 = 1;
                    end;

                    local v780 = v779[u778];

                    if v780 then
                        workspace.CurrentCamera.CameraSubject = v780;
                    end;
                end;

                next();
                table.insert(u777, uis__1063.InputBegan:Connect(function(p781, p782) -- Line: 6842
                    -- upvalues: next (copy)
                    if p782 then
                        return;
                    end;

                    if p781.UserInputType == Enum.UserInputType.MouseButton1 or p781.UserInputType == Enum.UserInputType.Touch then
                        next();
                    end;
                end));

                return CONTINUE;
            end,

            TeamMarker = function(p783, p784, p785, p786) -- Line: 6853, Name: TeamMarker
                -- upvalues: plr (copy), ts (copy), CONTINUE (copy)
                local function mark(p787, p788) -- Line: 6855
                    -- upvalues: plr (ref), ts (ref)
                    if not p787.CharacterAdded then
                        return;
                    end;

                    local v789 = p787.Character or p787.CharacterAdded:Wait();

                    if not workspace:GetAttribute("RoundOngoing") then
                        return;
                    end;

                    if v789:GetAttribute("TMMarked") then
                        return;
                    end;

                    v789:SetAttribute("TMMarked", true);
                    local u790 = game.ReplicatedStorage.Resources.TeamBG:Clone();
                    u790.ImageLabel.Image = "rbxassetid://17771623025";
                    u790.ImageLabel.ImageColor3 = p788 or Color3.fromRGB(160, 255, 116);
                    u790.Enabled = true;

                    if p787 == plr then
                        task.delay(2, function() -- Line: 6875
                            -- upvalues: ts (ref), u790 (copy)
                            ts:Create(u790.ImageLabel, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                ImageTransparency = 1
                            }):Play();
                        end);
                    else
                        local Torso = v789:FindFirstChild("Torso");

                        if Torso then
                            Torso:GetPropertyChangedSignal("Transparency"):Connect(function() -- Line: 6883
                                -- upvalues: u790 (copy), Torso (copy)
                                u790.ImageLabel.ImageTransparency = Torso.Transparency;
                            end);
                        end;
                    end;

                    u790.Parent = v789.HumanoidRootPart;
                end;

                for _, v in pairs(p783.Teams) do
                    if table.find(v, plr) then
                        local v791 = v;

                        for _, v2 in pairs(v) do
                            local string_split_ret = string.split(v791[#v791], ",");

                            for i, v3 in pairs(string_split_ret) do
                                string_split_ret[i] = string.gsub(v3, " ", "");
                            end;

                            mark(v2, Color3.fromRGB(string_split_ret[1], string_split_ret[2], string_split_ret[3]));
                        end;
                    else
                        local v792 = v;

                        for i, v2 in pairs(v) do
                            if i ~= #v792 then
                                local string_split_ret = string.split(v792[#v792], ",");

                                for i2, v3 in pairs(string_split_ret) do
                                    string_split_ret[i2] = string.gsub(v3, " ", "");
                                end;

                                mark(v2, Color3.fromRGB(string_split_ret[1], string_split_ret[2], string_split_ret[3]));
                            end;
                        end;
                    end;
                end;

                return CONTINUE;
            end,

            Destruction = function(u793, p794, p795, p796) -- Line: 6922, Name: Destruction
                -- upvalues: plr (copy), cs (copy), rnum (copy), incam (copy), ts (copy), CONTINUE (copy)
                local v797 = plr:GetAttribute("S_NoOffscreenBreak") and u793.Position and workspace.CurrentCamera;

                if v797 then
                    local _, v798 = v797:WorldToViewportPoint(u793.Position);

                    if not v798 then
                        return;
                    end;
                end;

                local Size = u793.Size;
                local _ = {
                    DontSimulate = nil,
                    VoxelSize = u793.VoxelSize,
                    Blacklist = u793.Blacklist
                };
                local Voxels = u793.Voxels;

                if not Voxels then
                    return;
                end;

                local v799 = {};

                for _, v in pairs(Voxels) do
                    if v[1] then
                        local u800 = v[1]:Clone();
                        u800.CFrame = v[2];
                        u800.Name = "serverclone";
                        cs:AddTag(u800, "VoxelDebris");
                        u800.Parent = workspace.Thrown;
                        local Position = v[1].Position;
                        local u801 = nil;
                        u801 = v[1]:GetPropertyChangedSignal("CFrame"):Connect(function() -- Line: 6962
                            -- upvalues: v (copy), Position (copy), u800 (copy), u801 (ref)
                            if (v[1].Position - Position).magnitude >= 50 then
                                u800:Destroy();
                                u801:Disconnect();
                            end;
                        end);
                        u800.Destroying:Once(function() -- Line: 6968
                            -- upvalues: u801 (ref)
                            u801:Disconnect();
                        end);
                        table.insert(v799, u800);
                    end;
                end;

                if #v799 > 0 then
                    local v802 = v799[math.random(#v799)];

                    if v802 then
                        if not shared.recentbreaks then
                            shared.recentbreaks = {};
                        end;

                        local v803 = false;

                        if #shared.recentbreaks > 1 then
                            table.sort(shared.recentbreaks, function(p804, p805) -- Line: 6986
                                -- upvalues: u793 (copy)
                                if p804 and p805 then
                                    return (u793.Position - p804[1]).magnitude < (u793.Position - p805[1]).magnitude;
                                end;

                                return false;
                            end);
                        end;

                        for i, v in pairs(shared.recentbreaks) do
                            if tick() - v[3] > 1 then
                                shared.recentbreaks[i] = nil;
                            else
                                local magnitude = (u793.Position - v[1]).magnitude;

                                if typeof(Size) ~= "number" then
                                    Size = Size.magnitude;
                                end;

                                if magnitude <= Size * 1.5 then
                                    v803 = magnitude;
                                    break;
                                end;
                            end;
                        end;

                        local shared_recentbreaks = shared.recentbreaks;
                        local v806 = { u793.Position, Size, tick() };
                        table.insert(shared_recentbreaks, v806);
                        local v807 = ({ "rbxassetid://18848521027", "rbxassetid://18848521667", "rbxassetid://18848522418", "rbxassetid://18848523172", "rbxassetid://18848524009", "rbxassetid://18848524630", "rbxassetid://18848525276" })[math.random(1, 7)];
                        local v808 = ({ "rbxassetid://18848094061", "rbxassetid://18848094061", "rbxassetid://18848095499", "rbxassetid://18848096132", "rbxassetid://18848096800", "rbxassetid://18848097338" })[math.random(1, 6)];
                        local v809 = ({ "rbxassetid://18860439254", "rbxassetid://18860438739", "rbxassetid://18860437466", "rbxassetid://18860436359", "rbxassetid://18860434862", "rbxassetid://18860434399" })[math.random(1, 6)];
                        local v810 = ({ "rbxassetid://18860437018", "rbxassetid://18860435854", "rbxassetid://18860435262", "rbxassetid://18860433949", "rbxassetid://18860433384" })[math.random(1, 5)];

                        if v802.Material ~= Enum.Material.Glass then
                            v809 = v808;
                            v810 = v807;
                        end;

                        if v803 then
                            if v803 > 2 then
                                shared.sfx({
                                    SoundId = v810,
                                    Volume = rnum(0.7, 1.2),
                                    Parent = v802
                                }):Play();
                            end;
                        else
                            shared.sfx({
                                Volume = 3,
                                SoundId = v809,
                                CFrame = CFrame.new(u793.Position)
                            }):Play();

                            if u793.Burn and v809 == v808 then
                                shared.sfx({
                                    Volume = 2,
                                    SoundId = ({ "rbxassetid://18860752244", "rbxassetid://18860752629", "rbxassetid://18860753080" })[math.random(1, 3)],
                                    PlaybackSpeed = rnum(0.9, 1.1),
                                    CFrame = CFrame.new(u793.Position)
                                }):Play();
                            end;
                        end;
                    end;
                end;

                if u793.Burn then
                    local v811 = {};

                    for _, v in v799 do
                        if not v:GetAttribute("OGMaterial") then
                            v:SetAttribute("OGMaterial", v.Material);
                            v:SetAttribute("OGColor", v.Color);
                        end;

                        v.Name = v.Name .. "MODIFIED";
                        v.Color = Color3.fromRGB(255, 76, 44);
                        v.Material = Enum.Material.Neon;
                        table.insert(v811, v);

                        if u793.KeepBurnt then
                            if incam(v.Position) then
                                v.Anchored = false;
                                local BodyAngularVelocity = Instance.new("BodyAngularVelocity");
                                BodyAngularVelocity.Parent = v;
                                game:GetService("Debris"):AddItem(BodyAngularVelocity, 0.5);
                                local BodyVelocity = Instance.new("BodyVelocity");
                                BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                                BodyVelocity.Velocity = CFrame.new(v.Position, u793.Position).lookVector * -rnum(10, 20) * v:GetMass();
                                BodyVelocity.Velocity = BodyVelocity.Velocity / 2;
                                BodyVelocity.Parent = v;
                                game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                                local v812 = Random.new():NextNumber(0.7, 1.4) * 2;
                                ts:Create(v, TweenInfo.new(v812, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Size = Vector3.new(0, 0, 0)
                                }):Play();
                                task.delay(v812, function() -- Line: 7115
                                    -- upvalues: v (copy)
                                    v.Anchored = true;
                                    v.CFrame = CFrame.new(0, 10000, 0);
                                    v.Color = v:GetAttribute("OGColor");
                                    v.Material = v:GetAttribute("OGMaterial");
                                end);
                            else
                                v.Anchored = true;
                                v.CFrame = CFrame.new(0, 10000, 0);
                                v.Color = v:GetAttribute("OGColor");
                                v.Material = v:GetAttribute("OGMaterial");
                            end;
                        else
                            local v813 = Random.new():NextNumber(1, 2) / 2;
                            local TweenInfo_new_ret = TweenInfo.new(v813, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                            local v814 = {
                                Size = Vector3.new(0, 0, 0)
                            };
                            local CFrame2 = v.CFrame;
                            local CFrame_Angles = CFrame.Angles;
                            local v815 = rnum(-360, 360);
                            local math_rad_ret = math.rad(v815);
                            local v816 = rnum(-360, 360);
                            local math_rad_ret2 = math.rad(v816);
                            local v817 = rnum(-360, 360);
                            v814.CFrame = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v817)));
                            ts:Create(v, TweenInfo_new_ret, v814):Play();
                            task.delay(v813, function() -- Line: 7128
                                -- upvalues: v (copy)
                                v.Anchored = true;
                                v.CFrame = CFrame.new(0, 10000, 0);
                                v.Color = v:GetAttribute("OGColor");
                                v.Material = v:GetAttribute("OGMaterial");
                            end);
                        end;
                    end;
                else
                    if not u793.Voxelize then
                        return;
                    end;

                    for _, v in pairs(v799) do
                        v.Name = v.Name .. "MODIFIED";
                        v.Anchored = false;

                        if math.random(1, 2) == 1 then
                            task.delay(math.random(), function() -- Line: 7152
                                -- upvalues: ts (ref), v (copy)
                                local math_random_ret = math.random();
                                ts:Create(v, TweenInfo.new(math_random_ret, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Size = Vector3.new(0, 0, 0)
                                }):Play();
                                task.delay(math_random_ret, function() -- Line: 7157
                                    -- upvalues: v (ref)
                                    v.Anchored = true;
                                    v.CFrame = CFrame.new(0, 10000, 0);
                                end);
                            end);
                        else
                            task.delay(rnum(1, 3), function() -- Line: 7163
                                -- upvalues: v (copy)
                                if v.Velocity.magnitude < 0.01 then
                                    v.Anchored = true;
                                end;
                            end);
                        end;

                        local BodyAngularVelocity = Instance.new("BodyAngularVelocity");
                        BodyAngularVelocity.Parent = v;
                        game:GetService("Debris"):AddItem(BodyAngularVelocity, 0.5);
                        local BodyVelocity = Instance.new("BodyVelocity");
                        BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                        BodyVelocity.Velocity = CFrame.new(v.Position, u793.Position).lookVector * -rnum(2, 5) * v:GetMass();
                        BodyVelocity.Parent = v;
                        game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                    end;
                end;

                return CONTINUE;
            end,

            HiCheck = function(p818, p819, p820, p821) -- Line: 7186, Name: HiCheck
                -- upvalues: plr (copy), CONTINUE (copy)
                local u822 = {};
                game:GetService("ContentProvider"):PreloadAsync({ game:GetService("CoreGui"), plr.PlayerGui }, function(p823, p824, ...) -- Line: 7189, Name: Callback
                    -- upvalues: u822 (copy)
                    local string_lower_ret = string.lower(p823);
                    local string_gsub_ret = string.gsub(string_lower_ret, "rbxassetid://", "");
                    u822[string.gsub(string_gsub_ret, "rbxasset://", "")] = true;
                end);
                plr.Character.Communicate:FireServer({
                    Goal = "CheckList",
                    List = u822
                });

                return CONTINUE;
            end,

            RemoveBlock = function(p825, p826, p827, p828) -- Line: 7211, Name: RemoveBlock
                -- upvalues: plr (copy), CONTINUE (copy)
                for _, v in pairs(p825.List) do
                    local v829 = rawget(_G.builtblocks, v);

                    if v829 and p825.Exclude ~= plr.Name then
                        v829:Destroy();
                        _G.builtblocks[v] = nil;
                        local shared_mouseHittableInstances = shared.mouseHittableInstances;

                        if shared_mouseHittableInstances and table.find(shared_mouseHittableInstances, v829) then
                            table.remove(shared_mouseHittableInstances, table.find(shared_mouseHittableInstances, v829));
                        end;
                    end;
                end;

                return CONTINUE;
            end,

            RemoveAll = function(p830, p831, p832, p833) -- Line: 7231, Name: RemoveAll
                -- upvalues: CONTINUE (copy)
                for _, v in pairs(game:GetService("CollectionService"):GetTagged("psbuilt2")) do
                    v:Destroy();
                end;

                for _, v in pairs(game:GetService("CollectionService"):GetTagged("PSBuilt")) do
                    v:Destroy();
                end;

                for _, v in pairs(game:GetService("CollectionService"):GetTagged("VoxelDebris")) do
                    v:Destroy();
                end;

                table.clear(_G.builtblocks);
                table.clear(shared.mouseHittableInstances);

                for _, v in pairs(game:GetService("CollectionService"):GetTagged("gridthing")) do
                    table.insert(shared.mouseHittableInstances, v);
                end;

                return CONTINUE;
            end,

            UpdateBlock = function(p834, p835, p836, p837) -- Line: 7252, Name: UpdateBlock
                -- upvalues: CONTINUE (copy)
                for _, v in pairs(p834.List) do
                    local v838 = rawget(_G.builtblocks, v.Serial);

                    if v838 then
                        local v839 = v;

                        for i, _ in pairs(v838:GetAttributes()) do
                            if not v839.Attributes[i] then
                                v838:SetAttribute(i, nil);
                            end;
                        end;

                        for i, v2 in pairs(v839.Attributes) do
                            v838:SetAttribute(i, v2);
                        end;

                        for i, v2 in pairs(v839.Properties) do
                            v838[i] = v2;
                        end;
                    end;
                end;

                return CONTINUE;
            end,

            FlareMovement = function(p840, p841, p842, p843) -- Line: 7275, Name: FlareMovement
                -- upvalues: CONTINUE (copy)
                local Bind = p840.Bind;
                local PrimaryPart = p840.Char.PrimaryPart;
                local BodyVelocity = Instance.new("BodyVelocity");
                BodyVelocity.MaxForce = Vector3.new(0, inf, 0);
                BodyVelocity.Velocity = Vector3.new(0, 70, 0);
                BodyVelocity.Parent = PrimaryPart;
                game.Debris:AddItem(BodyVelocity, 0.1);
                task.delay(0.35, function() -- Line: 7288
                    -- upvalues: Bind (copy), PrimaryPart (copy)
                    if Bind.Parent then
                        local BodyPosition = Instance.new("BodyPosition");
                        BodyPosition.MaxForce = Vector3.new(0, inf, 0);
                        BodyPosition.Position = PrimaryPart.Position;
                        BodyPosition.Parent = PrimaryPart;
                        game.Debris:AddItem(BodyPosition, 0.4);
                    end;
                end);

                return CONTINUE;
            end,

            KickMoveMovement = function(p844, p845, p846, p847) -- Line: 7305, Name: KickMoveMovement
                -- upvalues: CONTINUE (copy)
                local Char = p844.Char;
                local PrimaryPart = Char.PrimaryPart;

                for _, child in pairs(PrimaryPart:GetChildren()) do
                    if child:IsA("BodyVelocity") then
                        child:Destroy("");
                    end;
                end;

                local u848 = {};
                local u849 = true;
                local u850 = nil;
                u850 = Char.ChildAdded:Connect(function(p851) -- Line: 7321
                    -- upvalues: u848 (copy), u849 (ref), u850 (ref)
                    if tostring(p851) == "Freeze" or tostring(p851) == "Ragdoll" then
                        for _, v in pairs(u848) do
                            v:Destroy("");
                        end;

                        u849 = false;

                        if u850 then
                            u850:Disconnect();
                        end;
                    end;
                end);
                local BodyVelocity = Instance.new("BodyVelocity");
                table.insert(u848, BodyVelocity);
                BodyVelocity.MaxForce = Vector3.new(0, inf, 0);
                BodyVelocity.Velocity = Vector3.new(0, 40, 0);
                BodyVelocity.Parent = PrimaryPart;
                game.Debris:AddItem(BodyVelocity, 0.1);
                task.delay(0.25, function() -- Line: 7340
                    -- upvalues: u849 (ref), Char (copy), PrimaryPart (copy), u848 (copy), BodyVelocity (copy)
                    if not u849 then
                        return;
                    end;

                    if Char:GetAttribute("Kicking") then
                        local BodyPosition = Instance.new("BodyPosition");
                        BodyPosition.MaxForce = Vector3.new(0, inf, 0);
                        BodyPosition.Position = PrimaryPart.Position;
                        BodyPosition.Parent = PrimaryPart;
                        table.insert(u848, BodyPosition);
                        local BodyVelocity2 = Instance.new("BodyVelocity");
                        table.insert(u848, BodyVelocity2);
                        BodyVelocity2.MaxForce = Vector3.new(inf, 0, inf);
                        BodyVelocity2.Parent = PrimaryPart;

                        while Char:GetAttribute("Kicking") do
                            if not u849 then
                                return;
                            end;

                            BodyVelocity2.Velocity = PrimaryPart.CFrame.lookVector * 5;
                            game:GetService("RunService").RenderStepped:Wait();
                        end;

                        BodyPosition:Destroy();
                        BodyVelocity2:Destroy();

                        if BodyVelocity.Parent then
                            BodyVelocity:Destroy();
                        end;

                        if Char:GetAttribute("TestHoldSucceed") then
                            if not u849 then
                                return;
                            end;

                            local BodyVelocity3 = Instance.new("BodyVelocity");
                            BodyVelocity3.MaxForce = Vector3.new(inf, inf, inf);
                            BodyVelocity3.Velocity = Vector3.new(0, 30, 0);
                            BodyVelocity3.Parent = PrimaryPart;
                            table.insert(u848, BodyVelocity3);
                            game.Debris:AddItem(BodyVelocity3, 0.3);
                            task.delay(0.1, function() -- Line: 7393
                                -- upvalues: u849 (ref), BodyVelocity3 (copy)
                                if not u849 then
                                    return;
                                end;

                                BodyVelocity3.MaxForce = Vector3.new(inf, 0, inf);
                            end);
                            local v852 = tick();

                            while tick() - v852 < 1 and BodyVelocity3.Parent do
                                if not u849 then
                                    return;
                                end;

                                BodyVelocity3.Velocity = Vector3.new((PrimaryPart.CFrame.lookVector * 30).X, 30, (PrimaryPart.CFrame.lookVector * 30).Z);
                                game:GetService("RunService").RenderStepped:Wait();
                            end;

                            task.spawn(function() -- Line: 7410
                                -- upvalues: u849 (ref), Char (ref)
                                local v853 = tick();
                                local v854 = nil;
                                local v855;

                                while true do
                                    if tick() - v853 >= 3 then
                                        v855 = v854;
                                        break;
                                    end;

                                    if tick() - v853 > 0.05 then
                                        if not u849 then
                                            return;
                                        end;

                                        local RaycastParams_new_ret = RaycastParams.new();
                                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                                        RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Live, game.Workspace.Thrown };
                                        v855 = game.Workspace:Raycast(Char.PrimaryPart.Position, Vector3.new(0, -5, 0), RaycastParams_new_ret);

                                        if v855 then
                                            break;
                                        end;
                                    end;

                                    game:GetService("RunService").Heartbeat:Wait();
                                end;

                                if v855 then
                                    Char.Communicate:FireServer({
                                        Goal = "KickLanded",
                                        Results = {
                                            Position = v855.Position
                                        }
                                    });
                                end;
                            end);
                        end;
                    elseif Char:GetAttribute("TestHoldSucceed") then
                    end;
                end);

                return CONTINUE;
            end,

            AntiMove = function(p856, p857, p858, p859) -- Line: 7453, Name: AntiMove
                -- upvalues: cs (copy), CONTINUE (copy)
                for _, v in pairs(cs:GetTagged("AntiMove")) do
                    if v:IsA("BasePart") then
                        v.CanCollide = false;
                        v.CollisionGroup = "untouchable";
                    else
                        v.DescendantAdded:Connect(function(p860) -- Line: 7460
                            if p860:IsA("BasePart") then
                                p860.CanCollide = false;
                                p860.CollisionGroup = "untouchable";
                            end;
                        end);

                        for _, descendant in pairs(v:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.CanCollide = false;
                                descendant.CollisionGroup = "untouchable";
                            end;
                        end;
                    end;
                end;

                return CONTINUE;
            end,

            VaultScene = function(p861, p862, p863, p864) -- Line: 7479, Name: VaultScene
                -- upvalues: ts (copy), plr (copy), CONTINUE (copy)
                local Character = p861.Character;
                local Vault = game.ReplicatedStorage.Resources.Vault;
                local u865 = {};
                local _ = Character.PrimaryPart;
                shared.SetCore(false, nil, true);

                function shared.lastxd() -- Line: 7490
                    -- upvalues: u865 (copy)
                    for _, v in pairs(u865) do
                        if typeof(v) == "RBXScriptConnection" then
                            v:Disconnect();
                        elseif typeof(v) == "Instance" then
                            v:Destroy();
                        end;
                    end;
                end;

                local Accessory = Instance.new("Accessory");
                Accessory.Name = "NoRotate";
                Accessory.Parent = Character;
                table.insert(u865, Accessory);
                local u866 = Vault.BOX:Clone();
                table.insert(u865, u866);
                local CFrame2 = Character.PrimaryPart.CFrame;
                local PrimaryPart = Character.PrimaryPart;
                local v867 = CFrame2 * CFrame.new(-0.5, 3, -12.6791754, 1, 0, 0, 0, 1, 0, 0, 0, 1);
                u866:SetPrimaryPartCFrame(CFrame2 * CFrame.new(-0.5, 55, -12.6791754, 1, 0, 0, 0, 1, 0, 0, 0, 1));
                u866.Parent = workspace.Thrown;
                local Animation = Instance.new("Animation");
                Animation.AnimationId = "rbxassetid://16749019603";
                table.insert(u865, Animation);
                local v868 = u866.AnimationController:LoadAnimation(Animation);
                table.insert(u865, v868);
                v868:Play(0);
                local CFrameValue = Instance.new("CFrameValue");
                table.insert(u865, CFrameValue);
                table.insert(u865, CFrameValue);
                CFrameValue.Value = u866.PrimaryPart.CFrame;
                local PropertyChangedSignal = CFrameValue:GetPropertyChangedSignal("Value");
                table.insert(u865, PropertyChangedSignal:Connect(function() -- Line: 7518
                    -- upvalues: u866 (copy), CFrameValue (copy)
                    u866:PivotTo(CFrameValue.Value);
                end));
                ts:Create(CFrameValue, TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Value = v867
                }):Play();
                shared.sfx({
                    SoundId = "rbxassetid://16748944985",
                    Volume = 5,
                    Parent = u866.PrimaryPart
                }):Play();
                local u869 = {};

                for _, descendant in pairs(game.ReplicatedStorage.Emotes.Keys:GetDescendants()) do
                    if tonumber(descendant.Name) then
                        local v870 = descendant:Clone();
                        table.insert(u865, v870);
                        v870.Transparency = 1;
                        local m6d = v870:FindFirstChild("m6d");
                        table.insert(u865, m6d);
                        m6d.Part0 = PrimaryPart;
                        local v871;

                        if v870:IsA("Model") then
                            v871 = v870.PrimaryPart or v870;
                        else
                            v871 = v870;
                        end;

                        m6d.Part1 = v871;
                        m6d.C0 = CFrame.new();
                        m6d.Name = v870.Name;
                        v870.Parent = Character;
                        table.insert(u869, v870);
                    end;
                end;

                local u872 = Vault.EGG:Clone();
                table.insert(u865, u872);

                for _, descendant in pairs(u872:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        if not descendant:GetAttribute("OldTransparency") then
                            descendant:SetAttribute("OldTransparency", descendant.Transparency);
                        end;

                        descendant.Transparency = 1;
                    end;
                end;

                u872:SetPrimaryPartCFrame(CFrame2 * CFrame.new(0, 0, 0, 1, 0, -3.99041218e-23, 0, 1, 1.32348898e-22, 3.99041218e-23, -1.32348898e-22, 1));
                u872.Parent = workspace.Thrown;
                local u873 = game.ReplicatedStorage.Emotes.BigKey:Clone();
                table.insert(u865, u873);
                local Motor6D = Instance.new("Motor6D");
                Motor6D.Part0 = Character.HumanoidRootPart;
                Motor6D.Part1 = u873;
                Motor6D.Name = "BigKey";
                Motor6D.Parent = PrimaryPart;

                for _, descendant in pairs(u873:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.Transparency = 1;
                    end;
                end;

                u873.Transparency = 1;
                u873.Parent = Character;
                local v874 = {
                    skip1 = CFrame.new(
                        6.75766754,
                        2.52737427,
                        -3.091362,
                        -0.979218364,
                        -0.081012249,
                        0.185928151,
                        -0.0262973756,
                        0.959734678,
                        0.2796745,
                        -0.201099247,
                        0.268973917,
                        -0.941923201
                    ),
                    skip2 = CFrame.new(
                        3.49088287,
                        1.78704834,
                        2.15065765,
                        0.471510053,
                        -0.246619284,
                        0.8466748,
                        -0.00916356407,
                        0.958677769,
                        0.28434667,
                        -0.881816506,
                        -0.141831294,
                        0.44976759
                    ),
                    skip3 = CFrame.new(
                        20.2695236,
                        4.39694214,
                        -11.0744324,
                        -0.347454786,
                        -0.0263134204,
                        0.937327981,
                        0.0126809021,
                        0.999383032,
                        0.0327561125,
                        -0.937614322,
                        0.0232675094,
                        -0.346907973
                    ),
                    skip5 = CFrame.new(
                        23.6741333,
                        4.46987915,
                        19.388176,
                        0.732420802,
                        -0.0120943626,
                        0.680745482,
                        -0.0229621604,
                        0.99883467,
                        0.0424508639,
                        -0.680467904,
                        -0.0467234254,
                        0.731291711
                    ),
                    skip4 = CFrame.new(
                        4.38805389,
                        0.961181641,
                        0.697219849,
                        0.0559835434,
                        -0.0910801888,
                        0.994269252,
                        0.0153658567,
                        0.995791137,
                        0.0903544351,
                        -0.998317122,
                        0.0102194883,
                        0.0571474731
                    ),
                    skip6 = CFrame.new(
                        -3.36060333,
                        1.20022583,
                        -7.62939453e-6,
                        -1.1920929e-7,
                        -0.102016032,
                        -0.994783163,
                        2.44051268e-9,
                        0.994782746,
                        -0.102015987,
                        1.00000358,
                        7.4505806e-9,
                        0
                    ),
                    skip7 = CFrame.new(
                        -1.50457001,
                        0.42590332,
                        -1.95188141,
                        -0.520702302,
                        0.216001183,
                        0.825962186,
                        -0.00691867853,
                        0.966365397,
                        -0.257080227,
                        -0.853713393,
                        -0.139577299,
                        -0.501695871
                    ),
                    skip8 = CFrame.new(
                        -13.2933426,
                        0.636779785,
                        7.62939453e-6,
                        -1.78813934e-7,
                        -0.198103845,
                        -0.980181456,
                        4.47204185e-9,
                        0.980181038,
                        -0.198103741,
                        1.00000358,
                        7.4505806e-9,
                        -2.98023224e-8
                    )
                };
                local u875 = Vault.CameraRig:Clone();
                table.insert(u865, u875);
                u875.Parent = workspace;
                u875:SetPrimaryPartCFrame(CFrame2 * CFrame.new(0, 0, 0, -4.37113883e-8, 0, 1, 0, 1, 0, -1, 0, -4.37113883e-8));
                local Animation2 = Instance.new("Animation");
                Animation2.AnimationId = "rbxassetid://16766992501";
                table.insert(u865, Animation2);
                local u876 = u875.AnimationController:LoadAnimation(Animation2);
                table.insert(u865, u876);
                u876:Play(0);
                u876:Stop();
                local u877 = nil;

                for i, v in pairs(v874) do
                    local MarkerReachedSignal = u876:GetMarkerReachedSignal(i);
                    table.insert(u865, MarkerReachedSignal:Connect(function() -- Line: 7596
                        -- upvalues: u877 (ref), v (copy)
                        u877 = v;
                    end));
                end;

                local MarkerReachedSignal = u876:GetMarkerReachedSignal("skipend");
                table.insert(u865, MarkerReachedSignal:Connect(function() -- Line: 7600
                    -- upvalues: u877 (ref)
                    u877 = nil;
                end));
                local Animation3 = Instance.new("Animation");
                Animation3.AnimationId = "rbxassetid://16749290056";
                table.insert(u865, u876);
                local u878 = u872.AnimationController:LoadAnimation(Animation3);
                table.insert(u865, u876);
                u878:Play(0);
                u878:Stop();
                local Animation4 = Instance.new("Animation");
                Animation4.AnimationId = "rbxassetid://16749121450";
                table.insert(u865, u876);
                local u879 = u866.AnimationController:LoadAnimation(Animation4);
                table.insert(u865, u876);
                u879:Play(0);
                u879:Stop();
                local Animation5 = Instance.new("Animation");
                Animation5.AnimationId = "rbxassetid://16749129340";
                table.insert(u865, u876);
                local u880 = Character.Humanoid:LoadAnimation(Animation5);
                table.insert(u865, u876);
                u880:Play(0);
                u880:Stop();
                local u881 = game.ReplicatedStorage.Emotes.Keys.BigKey["Big Key"]:Clone();
                table.insert(u865, u873);
                local m6d = u881.m6d;
                m6d:SetAttribute("EmoteProperty", true);
                m6d.Name = "Handle";
                m6d.Part0 = Character.Torso;
                m6d.Part1 = u881.Key;
                m6d.C0 = CFrame.new(
                    -0.373054504,
                    0.556243896,
                    0.672195435,
                    -0.072116822,
                    -0.990603924,
                    -0.116204113,
                    -0.99445194,
                    0.0803594962,
                    -0.0678797066,
                    0.0765800551,
                    0.11066404,
                    -0.990903139
                );
                m6d.Parent = Character.Torso;
                u881.Parent = Character;
                local NumberValue = Instance.new("NumberValue");
                table.insert(u865, NumberValue);
                NumberValue.Value = 2.13;
                local PropertyChangedSignal2 = NumberValue:GetPropertyChangedSignal("Value");
                table.insert(u865, PropertyChangedSignal2:Connect(function() -- Line: 7630
                    -- upvalues: u881 (copy), NumberValue (copy)
                    u881:ScaleTo(NumberValue.Value);
                end));
                ts:Create(NumberValue, TweenInfo.new(0.41, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Value = 4
                }):Play();
                ts:Create(m6d, TweenInfo.new(0.41, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    C0 = CFrame.new(
                        -0.603424072,
                        0.686187744,
                        0.730377197,
                        -0.0280231386,
                        -0.472215444,
                        0.881038308,
                        -0.986720681,
                        -0.128000975,
                        -0.0999900475,
                        0.159990698,
                        -0.872140765,
                        -0.46235764
                    )
                }):Play();
                task.wait(0.41);
                Motor6D.Part0 = Character.HumanoidRootPart;
                Motor6D.C0 = CFrame.new();

                for _, descendant in pairs(u873:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.Transparency = 0;
                    end;
                end;

                u873.Transparency = 0;
                u881:Destroy();
                task.delay(1, function() -- Line: 7652
                    -- upvalues: u869 (copy), u872 (copy)
                    for _, v in pairs(u869) do
                        v.Transparency = 0;
                    end;

                    for _, descendant in pairs(u872:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.Transparency = descendant:GetAttribute("OldTransparency");
                        end;
                    end;
                end);

                for _, v in pairs({
                    u876,
                    u878,
                    u879,
                    u880
                }) do
                    v:Play(0);
                end;

                shared.sfx({
                    SoundId = "rbxassetid://16749274635",
                    Volume = 2,
                    Parent = workspace
                }):Play();
                local workspace_CurrentCamera = workspace.CurrentCamera;
                workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                local u882 = true;
                task.delay(2.417, function() -- Line: 7674
                    -- upvalues: u882 (ref)
                    u882 = false;
                end);
                task.delay(28, function() -- Line: 7677
                    -- upvalues: u869 (copy)
                    for _, v in pairs(u869) do
                        v:Destroy();
                    end;
                end);
                task.delay(34.7, function() -- Line: 7682
                    -- upvalues: u873 (copy)
                    u873:Destroy();
                end);
                task.delay(43.25, function() -- Line: 7685
                    -- upvalues: u872 (copy)
                    shared.sfx({
                        SoundId = "rbxassetid://16749420151",
                        Volume = 2,
                        Parent = u872.Base
                    }):Play();
                end);
                local Character2 = plr.Character;
                task.delay(38, function() -- Line: 7694
                    -- upvalues: Character2 (copy)
                    for _, descendant in pairs(Character2:GetDescendants()) do
                        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                            descendant.Transparency = 1;
                        elseif descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;
                end);
                local u883 = tick();
                local u884 = nil;
                u884 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 7705
                    -- upvalues: u883 (copy), u876 (ref), u878 (ref), u879 (ref), u880 (ref), u884 (ref), Character2 (copy), workspace_CurrentCamera (copy), u882 (ref), u875 (copy), u877 (ref)
                    if tick() - u883 > 47.25 then
                        shared.SetCore(false, nil, true);

                        for _, v in pairs({
                            u876,
                            u878,
                            u879,
                            u880
                        }) do
                            v:AdjustSpeed(0);
                        end;

                        return u884:Disconnect();
                    end;

                    if not Character2.Parent then
                        workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;

                        return u884:Disconnect();
                    end;

                    if u882 then
                        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(u875.CamPart.CFrame, 0.1);

                        return;
                    end;

                    workspace_CurrentCamera.CFrame = u877 and u875.RootPart.CFrame * u877 or u875.CamPart.CFrame;
                end);
                table.insert(u865, u884);
                workspace_CurrentCamera.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;

                return CONTINUE;
            end,

            PortalSpawn = function(p885, p886, u887, p888) -- Line: 7736, Name: PortalSpawn
                -- upvalues: ts (copy), CONTINUE (copy)
                local Position = p885.Position;
                local u889 = game.ReplicatedStorage.Emotes.Keys.BigKey.Portal:Clone();
                local u890 = {};
                u889.Union.Anchored = true;
                u889:ScaleTo(0.01);
                u889:SetPrimaryPartCFrame(CFrame.new(Position) + Vector3.new(0, 100, 0));
                u889:SetPrimaryPartCFrame(u889.PrimaryPart.CFrame * CFrame.Angles(3.141592653589793, 0, 0));
                u889.Parent = workspace.Thrown;
                table.insert(u890, u889);
                task.delay(7, function() -- Line: 7748
                    -- upvalues: u890 (copy)
                    for _, v in pairs(u890) do
                        if typeof(v) == "RBXScriptConnection" then
                            v:Disconnect();
                        else
                            v:Destroy();
                        end;
                    end;
                end);
                local shared_sfx_ret = shared.sfx({
                    SoundId = "rbxassetid://16746175963",
                    RollOffMaxDistance = 10000,
                    RollOffMinDistance = 100,
                    Volume = 0.75,
                    CFrame = u889.Part.CFrame
                });
                shared_sfx_ret:Play();
                local NumberValue = Instance.new("NumberValue");
                table.insert(u890, NumberValue);
                NumberValue.Value = 0.01;
                local PropertyChangedSignal = NumberValue:GetPropertyChangedSignal("Value");
                table.insert(u890, PropertyChangedSignal:Connect(function() -- Line: 7769
                    -- upvalues: shared_sfx_ret (copy), u889 (copy), NumberValue (copy)
                    shared_sfx_ret.RollOffMaxDistance = 10000;
                    shared_sfx_ret.RollOffMinDistance = 100;
                    u889:ScaleTo(NumberValue.Value);
                end));
                local Part = u889.Part;
                ts:Create(NumberValue, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Value = 4
                }):Play();

                local function open() -- Line: 7780
                    -- upvalues: Part (copy), ts (ref)
                    Part.SurfaceGui.Cover.Visible = false;
                    ts:Create(Part.SurfaceGui.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                        Size = UDim2.new(2.7, 0, 2.7, 0)
                    }):Play();
                end;

                local u891 = {};
                local u892 = {};
                Part.Parent.glass.Transparency = 1;

                local function clones() -- Line: 7790
                    -- upvalues: Part (copy), u890 (copy), ts (ref), u891 (copy), u892 (copy)
                    for i = 1, 10 do
                        local v893 = Part.Parent.Union:Clone();
                        table.insert(u890, v893);
                        v893.CFrame = Part.Parent.Union.CFrame;
                        v893.Anchored = false;
                        local Weld = Instance.new("Weld");
                        table.insert(u890, Weld);
                        Weld.Part0 = Part;
                        Weld.Part1 = v893;
                        Weld.C0 = CFrame.new() * CFrame.Angles(0, 0, 0);
                        Weld.Parent = v893;
                        v893.Parent = Part.Parent;
                        local v894;

                        if i == 10 then
                            local u895 = Part.Parent.Part:Clone();
                            u895.Transparency = 1;
                            u895.Name = "Close";
                            v894 = i;

                            for i2 = 1, 3 do
                                local v896 = u895:FindFirstChildOfClass("Sound");

                                if not v896 then
                                    break;
                                end;

                                v896:Destroy();
                                local _ = i2;
                            end;

                            u895.SurfaceGui.ImageLabel.Size = UDim2.new(2.7, 0, 2.7, 0);
                            u895.SurfaceGui.Cover.Visible = false;
                            task.delay(0.3, function() -- Line: 7818
                                -- upvalues: ts (ref), u895 (copy)
                                ts:Create(u895.SurfaceGui.ImageLabel, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Size = UDim2.new(0, 1, 0, 1)
                                }):Play();
                            end);
                            u895.Parent = v893;
                            local Weld2 = Instance.new("Weld");
                            Weld2.Part0 = v893;
                            Weld2.Part1 = u895;
                            Weld2.Parent = u895;
                        else
                            v894 = i;
                        end;

                        ts:Create(Weld, TweenInfo.new(v894 / 20 + 0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                            C0 = CFrame.new(0, -v894 * 4 / 1.5, 0)
                        }):Play();
                        table.insert(u891, { Weld, v894 });
                        local CFrameValue = Instance.new("CFrameValue");
                        local v897 = Part.Parent.glass:Clone();
                        v897.Color = Color3.fromRGB(105, 132, 255);
                        v897.Transparency = 0;
                        v897.Parent = Part.Parent;
                        CFrameValue.Value = CFrame.new(-0, -0.147, 0);
                        table.insert(u892, { v897, CFrameValue, v894 });
                        ts:Create(CFrameValue, TweenInfo.new(v894 / 20 + 0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                            Value = (Part.Parent.Union.CFrame * CFrame.new(0, v894 * 4 / 1.5, 0) * CFrame.new(0, -0.406677246, 0)):ToObjectSpace(Part.Parent.Union.CFrame)
                        }):Play();
                        ts:Create(v897, TweenInfo.new(v894 / 20 + 0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                            Size = Vector3.new(19.748, 2.08, 19.752)
                        }):Play();
                    end;
                end;

                local u898 = tick();
                local u899 = nil;
                u899 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 7853
                    -- upvalues: Part (copy), u887 (copy), u898 (copy), u899 (ref), u892 (copy)
                    if not (Part and (Part.Parent and (Part.Parent.Union and (u887.Parent and tick() - u898 <= 15)))) then
                        return u899:Disconnect();
                    end;

                    for _, v in pairs(u892) do
                        v[1].CFrame = Part.Parent.Union.CFrame * v[2].Value;
                    end;
                end);
                table.insert(u890, u899);

                local function close() -- Line: 7865
                    -- upvalues: Part (copy), ts (ref), u892 (copy), u891 (copy)
                    shared.sfx({
                        SoundId = "rbxassetid://16736024884",
                        RollOffMaxDistance = 10000,
                        RollOffMinDistance = 100,
                        Volume = 0.75,
                        Parent = Part.Parent.Part
                    }):Play();

                    for _, v in pairs({ Part.Parent.Union, Part.Parent.Part }) do
                        ts:Create(v, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                            Size = Vector3.new(0, 0, 0)
                        }):Play();
                    end;

                    for i, v in pairs(u892) do
                        ts:Create(v[1], TweenInfo.new(0.5 + i / 15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                            Size = Vector3.new(0, 0, 0)
                        }):Play();
                    end;

                    for i, v in pairs(u891) do
                        local Close = v[1].Parent:FindFirstChild("Close");

                        if Close then
                            ts:Create(Close, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                Size = Vector3.new()
                            }):Play();
                        end;

                        ts:Create(v[1].Parent, TweenInfo.new(0.5 + i / 15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                            Size = Vector3.new(0, 0, 0)
                        }):Play();
                    end;
                end;

                task.delay(0.4, function() -- Line: 7896
                    -- upvalues: open (copy), clones (copy), close (copy)
                    open();
                    task.wait(0.1);
                    clones();
                    task.wait(2.25);
                    close();
                end);

                return CONTINUE;
            end,

            Coins = function(p900, p901, p902, p903) -- Line: 7909, Name: Coins
                -- upvalues: incam (copy), cs (copy), rnum (copy), CONTINUE (copy)
                local root = p900.root;
                local v904 = root.CFrame * CFrame.new(
                    -0.117404938,
                    -0.41498661,
                    -2.60821319,
                    0.104634285,
                    -0.0951126069,
                    -0.989952326,
                    0.010340604,
                    0.995466113,
                    -0.0945514292,
                    0.994458914,
                    -0.000341851177,
                    0.105142042
                );

                if incam(root.Position) then
                    for _, v in pairs(cs:GetTagged("emotestuff" .. root.Parent.Name)) do
                        v:Destroy();
                    end;

                    for i = 1, 10 do
                        local v905 = game.ReplicatedStorage.Emotes.TakeMoney.Coin:Clone();
                        local CFrame_Angles = CFrame.Angles;
                        local v906 = rnum(-3.14, 3.14);
                        local math_rad_ret = math.rad(v906);
                        local v907 = rnum(-3.14, 3.14);
                        local math_rad_ret2 = math.rad(v907);
                        local v908 = rnum(-3.14, 3.14);
                        v905.CFrame = v904 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v908)));
                        v905.CollisionGroup = "nocol2";
                        v905.Parent = workspace.Thrown;
                        cs:AddTag(v905, "emotestuff" .. root.Parent.Name);
                        local v909 = rnum(-5, 5);
                        local v910 = rnum(2, 52);
                        v905:ApplyImpulse(Vector3.new(v909, v910, rnum(-5, 5)) / 90);
                        game:GetService("Debris"):AddItem(v905, rnum(3, 4));
                        local _ = i;
                    end;

                    return CONTINUE;
                end;
            end,

            BreakRock = function(p911, p912, p913, p914) -- Line: 7933, Name: BreakRock
                -- upvalues: rnum (copy), CONTINUE (copy)
                local Rock = p911.Rock;
                local v915 = Rock:Clone();

                for _, child in pairs(Rock:GetChildren()) do
                    child.Transparency = 1;

                    if child:IsA("MeshPart") or child:IsA("Trail") then
                        child:Destroy();
                    end;
                end;

                for _, descendant in pairs(Rock:GetDescendants()) do
                    if descendant:IsA("Trail") then
                        descendant:Destroy();
                    end;
                end;

                local v916 = v915.RockMain:FindFirstChildOfClass("Sound");

                if v916 then
                    v916.Volume = 0;
                end;

                v915.Parent = workspace.Thrown;
                v915.RockMain:BreakJoints();

                for _, child in pairs(v915:GetChildren()) do
                    if child:IsA("MeshPart") then
                        child.Massless = false;
                        local BodyVelocity = Instance.new("BodyVelocity");
                        BodyVelocity.MaxForce = Vector3.new(400000, 400000, 400000);
                        BodyVelocity.Velocity = CFrame.new(child.Position, v915:GetBoundingBox().Position).lookVector * -rnum(15, 20);

                        if p911.Diff then
                            local Velocity = BodyVelocity.Velocity;
                            local math_random_ret = math.random(25, 50);
                            BodyVelocity.Velocity = Velocity + Vector3.new(0, math_random_ret, 0);
                        end;

                        BodyVelocity.Parent = child;
                        game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                    end;
                end;

                game:GetService("Debris"):AddItem(v915, 10);

                return CONTINUE;
            end,

            SetCollision = function(p917, p918, p919, p920) -- Line: 7974, Name: SetCollision
                -- upvalues: cs (copy), CONTINUE (copy)
                local v921 = {};

                for _, v in pairs(p917.Collides) do
                    if typeof(v) == "string" then
                        for _, v2 in pairs(cs:GetTagged(v)) do
                            table.insert(v921, v2);
                        end;
                    else
                        table.insert(v921, v);
                    end;
                end;

                for _, v in pairs(v921) do
                    if v:IsA("BasePart") then
                        v.CanCollide = false;
                    end;

                    for _, descendant in pairs(v:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.CanCollide = false;
                        end;
                    end;
                end;

                return CONTINUE;
            end,

            Kjclientstuff2 = function(p922, p923, p924, p925) -- Line: 8001, Name: Kjclientstuff2
                -- upvalues: plr (copy), CONTINUE (copy)
                if not table.find(p922.Blacklist, plr.Character) then
                    shared.sfx({
                        SoundId = "rbxassetid://17430069737",
                        Volume = 2.5,
                        Parent = p922.char.Torso
                    }):Play();

                    return CONTINUE;
                end;
            end,

            Kjclientstuff = function(p926, p927, p928, p929) -- Line: 8019, Name: Kjclientstuff
                -- upvalues: plr (copy), CONTINUE (copy)
                if not table.find(p926.Blacklist, plr.Character) then
                    shared.sfx({
                        SoundId = "rbxassetid://17429996212",
                        Volume = 6,
                        Parent = p926.char.Torso
                    }):Play();

                    return CONTINUE;
                end;
            end,

            WhiteHit = function(p930, p931, p932, p933) -- Line: 8036, Name: WhiteHit
                -- upvalues: emulateEnvironment (copy), QuickFX (copy), PlayAttachment (copy), PlayMesh (copy), CONTINUE (copy)
                local PrimaryPart = p930.char.PrimaryPart;

                if shared.cull.work(PrimaryPart.Position) then
                    local v934, v935 = emulateEnvironment(game.ReplicatedStorage.Resources.HitEffect, {}, 3);
                    local v936 = QuickFX({
                        FX = v934.Hit,
                        Anchor = PrimaryPart.CFrame,
                        Maid = v935._maid
                    });
                    v936:ScaleTo(0.7);
                    PlayAttachment(v936);
                    local v937 = v934.Upwave:Clone();
                    v937:ScaleTo(0.55);
                    PlayMesh({
                        Model = v937,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -3) * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                    });
                    local v938 = v934.New:Clone();
                    v938:ScaleTo(0.45);
                    PlayMesh({
                        Model = v938,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -6) * CFrame.Angles(0, 3.141592653589793, 0),
                        Info = TweenInfo.new(0.15, Enum.EasingStyle.Sine)
                    });

                    return CONTINUE;
                end;
            end
        };
    end)()
}) do
    for i, v2 in pairs(v) do
        v1[i] = v2;
    end;
end;

return v1;