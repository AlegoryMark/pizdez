-- ModuleScript: ConsecutiveOutside
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/ConsecutiveOutside

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
local _ = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local _ = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local dtwait = libraryNew.dtwait;
local EFP = libraryNew.EFP;
local PlayMesh = libraryNew.PlayMesh;
local _ = libraryNew.Impact;
local _ = libraryNew.GlassLight;
local _ = libraryNew.RaiseZIndex;
local Able = libraryNew.Able;
local _ = libraryNew.LifeScale;
local QuickFX = libraryNew.QuickFX;
local QuickWeld = libraryNew.QuickWeld;
local _ = libraryNew.Yield;
local _ = libraryNew.ProcessPart;
local _ = libraryNew.WeldObject;
local _ = libraryNew.Bezier;
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
local VFXCoreEmitter = require(game.ReplicatedStorage.Resources.VFXCoreEmitter);

local function _(p3, p4, p5) -- Line: 38
    return p3 + (p4 - p3) * p5;
end;

function v1.FirstEvent(p6) -- Line: 41
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), VFXCoreEmitter (copy), EFP (copy), PlayMesh (copy), QuickFX (copy), Able (copy), dtwait (copy), TweenService (copy), QuickWeld (copy)
    local u7 = setmetatable({}, u2);
    u7._maid = Maid.new();
    local u8 = false;

    local function Clean() -- Line: 49
        -- upvalues: u8 (ref), u7 (copy)
        if not u8 then
            u8 = true;
            u7._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 56
        -- upvalues: u8 (ref), u7 (copy)
        if not u8 then
            u8 = true;
            u7._maid:doCleaning();
        end;
    end);
    local char = p6.char;
    local hit = p6.hit;
    local PrimaryPart = char.PrimaryPart;
    local LocalPlayer = game.Players.LocalPlayer;

    if LocalPlayer.Character ~= char and (LocalPlayer.Character ~= hit and (LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode"))) and (shared.cull and not shared.cull.work(PrimaryPart.Position, 80)) then
        return;
    end;

    task.spawn(function() -- Line: 68, Name: FirstEvent
        -- upvalues: u7 (copy), script_vfx (ref), PrimaryPart (copy), VFXCoreEmitter (ref), char (copy), EFP (ref), PlayMesh (ref), QuickFX (ref), Able (ref), dtwait (ref), TweenService (ref), QuickWeld (ref), hit (copy)
        local u9 = u7._maid:give(script_vfx["Untitled WITH FX MeshEmitter"]:Clone());
        u9:PivotTo(PrimaryPart.CFrame * u9:GetAttribute("Offset"):Inverse());
        local v10 = VFXCoreEmitter.new(u9);
        v10:Play();

        for _, child in pairs(u9["Consecutive Punches Finisher"].SMEARS:GetChildren()) do
            if math.random(1, 2) == 1 then
                child.Color = char["Right Arm"].Color;
            else
                child.Color = char["Left Arm"].Color;
            end;
        end;

        task.delay(0.05, function() -- Line: 82
            -- upvalues: u9 (copy), EFP (ref)
            u9.Parent = EFP;
        end);
        local u11 = u7._maid:give(script_vfx.new:Clone());

        local function Reposition() -- Line: 88
            -- upvalues: u11 (copy), PrimaryPart (ref)
            for _, child in pairs(u11:GetChildren()) do
                child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"):Inverse());
            end;
        end;

        for _, descendant in pairs(u11:GetDescendants()) do
            if descendant.Name == "ColorArm" then
                descendant.Color = char["Right Arm"].Color;
                descendant.CFrame = descendant.CFrame * CFrame.new(0, 1000, 0);
            end;
        end;

        Reposition();
        u11.Parent = EFP;
        v10:AddFrameEvent(function() -- Line: 104
            -- upvalues: Reposition (copy)
            Reposition();
        end, 77);
        v10:AddFrameEvent(function() -- Line: 108
            -- upvalues: Reposition (copy), u11 (copy)
            Reposition();
            shared.vfx.emit(u11.Barrage2);
            shared.vfx.emit(u11.Stage2);
        end, 111);
        v10:AddFrameEvent(function() -- Line: 115
            -- upvalues: Reposition (copy), u11 (copy)
            Reposition();
            shared.vfx.emit(u11.Barrage3);
            shared.vfx.emit(u11.Stage3);
            shared.vfx.emit(u11.Blackline3);
        end, 153);
        v10:AddFrameEvent(function() -- Line: 124
            -- upvalues: Reposition (copy), u11 (copy)
            Reposition();
            shared.vfx.emit(u11.EX);
        end, 246);
        local u12 = char;
        (function() -- Line: 132, Name: RealSkill
            -- upvalues: u12 (copy), char (ref), PlayMesh (ref), PrimaryPart (ref), QuickFX (ref), u7 (ref), Able (ref), dtwait (ref), TweenService (ref), QuickWeld (ref), hit (ref), EFP (ref), u9 (copy)
            local BarrageFinisher = game.ReplicatedStorage.Resources.BarrageFinisher;
            local u13 = game.ReplicatedStorage.Resources["Consecutive Punches Finisher"].HandClones:Clone();
            u13.Parent = workspace.Thrown;
            game.Debris:AddItem(u13, 10);
            local v14 = u12:FindFirstChildOfClass("Shirt");
            local u15 = {};
            task.spawn(function() -- Line: 180
                -- upvalues: u15 (copy), u12 (ref)
                local v16 = tick();

                while tick() - v16 < 3 do
                    for _, v in pairs(u15) do
                        v:SetPrimaryPartCFrame(u12.PrimaryPart.CFrame * v:GetAttribute("Offset"));
                    end;

                    game:GetService("RunService").RenderStepped:Wait();
                end;
            end);
            local u17 = {
                CLONE01 = 92432218846822,
                CLONE02 = 98163208515018,
                CLONE03 = 103865966061809,
                CLONE04 = 108530799554990,
                CLONE05 = 131081420344204
            };
            local u18 = {
                CLONE01 = 0.5,
                CLONE02 = 1,
                CLONE03 = 0.5,
                CLONE04 = 2.4,
                CLONE05 = 1
            };

            for _, child in pairs(u13:GetChildren()) do
                child:ScaleTo(1);
                child:SetPrimaryPartCFrame(u12.PrimaryPart.CFrame * child:GetAttribute("Offset"));
                table.insert(u15, child);
                local u19 = child;

                for _, child2 in pairs(child:GetChildren()) do
                    task.delay(1, function() -- Line: 198
                        -- upvalues: child2 (copy), u17 (copy), u19 (copy)
                        if child2.Name == "Humanoid" then
                            local Animation = Instance.new("Animation");
                            Animation.AnimationId = "rbxassetid://" .. u17[tostring(u19)];
                            local v20 = child2:LoadAnimation(Animation);
                            v20:Play();
                            v20.TimePosition = 1;
                        end;
                    end);

                    if child2.Name == "Left Arm" or child2.Name == "Right Arm" then
                        if v14 then
                            v14:Clone().Parent = child2.Parent;
                        end;

                        child2.Transparency = 1;

                        if child2.Name == "Left Arm" then
                            child2.Color = char["Left Arm"].Color;
                        else
                            child2.Color = char["Right Arm"].Color;
                        end;
                    end;
                end;
            end;

            local u21 = {};
            local u89 = {
                [1] = function() -- Line: 232
                    -- upvalues: u13 (copy), u18 (copy)
                    for _, child in pairs(u13:GetChildren()) do
                        if u18[child.Name] then
                            local v22 = child;

                            for _, descendant in pairs(child:GetDescendants()) do
                                if descendant.Name == "Left Arm" or descendant.Name == "Right Arm" then
                                    descendant.Size = Vector3.new(1, 2, 1) * u18[v22.Name];
                                end;
                            end;
                        end;
                    end;
                end,

                [10] = function() -- Line: 247
                    -- upvalues: BarrageFinisher (copy), PlayMesh (ref), PrimaryPart (ref), QuickFX (ref), u7 (ref), Able (ref), dtwait (ref)
                    local v23 = BarrageFinisher.CamWind:Clone();
                    v23.Start.Transparency = 0;
                    v23:ScaleTo(1.4);
                    PlayMesh({
                        T = 0.8,
                        Model = v23,
                        Anchor = PrimaryPart.CFrame * v23.Start:GetAttribute("Offset"),
                        Info = TweenInfo.new(4, Enum.EasingStyle.Quint)
                    });
                    local v24 = QuickFX({
                        FX = BarrageFinisher.WINDFX,
                        Maid = u7._maid,
                        Anchor = PrimaryPart.CFrame * BarrageFinisher.WINDFX:GetAttribute("Offset")
                    });
                    Able({
                        On = true,
                        FX = v24
                    });
                    dtwait(1);
                    Able({
                        On = false,
                        FX = v24
                    });
                end,

                [16] = function() -- Line: 262
                    -- upvalues: u13 (copy), TweenService (ref)
                    for _, child in pairs(u13:GetChildren()) do
                        for _, descendant in pairs(child:GetDescendants()) do
                            if descendant:IsA("BasePart") and (descendant.Name ~= "Torso" and descendant.Name ~= "HumanoidRootPart") then
                                descendant.Transparency = 1;
                            end;
                        end;
                    end;

                    for _, descendant in pairs(u13.CLONE01:GetDescendants()) do
                        if descendant:IsA("BasePart") and (descendant.Name ~= "Torso" and descendant.Name ~= "HumanoidRootPart") then
                            TweenService:Create(descendant, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                                Transparency = 0
                            }):Play();
                        end;
                    end;
                end,

                [24] = function() -- Line: 288
                    -- upvalues: u13 (copy), TweenService (ref)
                    for _, descendant in pairs(u13.CLONE02:GetDescendants()) do
                        if descendant:IsA("BasePart") and (descendant.Name ~= "Torso" and descendant.Name ~= "HumanoidRootPart") then
                            TweenService:Create(descendant, TweenInfo.new(0.383, Enum.EasingStyle.Linear), {
                                Transparency = 0.2
                            }):Play();
                        end;
                    end;
                end,

                [29] = function() -- Line: 298
                    -- upvalues: u13 (copy), TweenService (ref)
                    for _, descendant in pairs(u13.CLONE05:GetDescendants()) do
                        if descendant:IsA("BasePart") and (descendant.Name ~= "Torso" and descendant.Name ~= "HumanoidRootPart") then
                            TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                                Transparency = 0.4
                            }):Play();
                        end;
                    end;
                end,

                [35] = function() -- Line: 307
                    -- upvalues: u13 (copy), TweenService (ref)
                    for _, descendant in pairs(u13.CLONE03:GetDescendants()) do
                        if descendant:IsA("BasePart") and (descendant.Name ~= "Torso" and descendant.Name ~= "HumanoidRootPart") then
                            TweenService:Create(descendant, TweenInfo.new(0.267, Enum.EasingStyle.Linear), {
                                Transparency = 0
                            }):Play();
                        end;
                    end;

                    for _, descendant in pairs(u13.CLONE04:GetDescendants()) do
                        if descendant:IsA("BasePart") and (descendant.Name ~= "Torso" and descendant.Name ~= "HumanoidRootPart") then
                            TweenService:Create(descendant, TweenInfo.new(0.367, Enum.EasingStyle.Linear), {
                                Transparency = 0
                            }):Play();
                        end;
                    end;
                end,

                [67] = function() -- Line: 325
                    -- upvalues: u13 (copy), QuickWeld (ref), BarrageFinisher (copy), u7 (ref), char (ref), QuickFX (ref), PrimaryPart (ref), TweenService (ref), dtwait (ref)
                    for _, child in pairs(u13:GetChildren()) do
                        for _, descendant in pairs(child:GetDescendants()) do
                            if descendant.Name == "Left Arm" or descendant.Name == "Right Arm" then
                                descendant.Size = Vector3.new(1, 2, 1);
                            end;
                        end;
                    end;

                    local v25 = QuickWeld({
                        FX = BarrageFinisher["Right Arm"],
                        Maid = u7._maid,
                        P = char["Right Arm"]
                    });
                    v25.fullspeedwhite.Enabled = true;
                    v25.smears.Enabled = true;
                    local u26 = QuickFX({
                        FX = BarrageFinisher.LIGHTBLOCK,
                        Maid = u7._maid,
                        Anchor = PrimaryPart.CFrame * BarrageFinisher.LIGHTBLOCK:GetAttribute("Offset")
                    });
                    u26.PointLight.Range = 8;
                    u26.PointLight2.Range = 0;
                    TweenService:Create(u26.PointLight2, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
                        Brightness = 24,
                        Range = 5
                    }):Play();
                    task.delay(0.2, function() -- Line: 356
                        -- upvalues: TweenService (ref), u26 (copy)
                        TweenService:Create(u26.PointLight, TweenInfo.new(1.266, Enum.EasingStyle.Linear), {
                            Brightness = 4,
                            Range = 14,
                            Color = Color3.fromRGB(255, 158, 122)
                        }):Play();
                    end);
                    dtwait(3);
                    v25.fullspeedwhite.Enabled = false;
                    v25.smears.Enabled = false;

                    for _, child in pairs(u26:GetChildren()) do
                        if child:IsA("PointLight") then
                            TweenService:Create(child, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                Brightness = 0
                            }):Play();
                        end;
                    end;
                end,

                [81] = function() -- Line: 374
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v27 = QuickFX({
                        FX = BarrageFinisher["llsmears.009Real"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v27.CFrame = PrimaryPart.CFrame * v27:GetAttribute("Offset");
                    v27.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v27, 0.04);
                end,

                [83] = function() -- Line: 382
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v28 = QuickFX({
                        FX = BarrageFinisher["llsmears.009Real2"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v28.CFrame = PrimaryPart.CFrame * v28:GetAttribute("Offset");
                    v28.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v28, 0.04);
                end,

                [84] = function() -- Line: 390
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v29 = QuickFX({
                        FX = BarrageFinisher["llsmears.011Real"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v29.CFrame = PrimaryPart.CFrame * v29:GetAttribute("Offset");
                    v29.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v29, 0.04);
                end,

                [85] = function() -- Line: 398
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v30 = QuickFX({
                        FX = BarrageFinisher["llsmears.011Real2"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v30.CFrame = PrimaryPart.CFrame * v30:GetAttribute("Offset");
                    v30.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v30, 0.04);
                    local v31 = QuickFX({
                        FX = BarrageFinisher["llsmears.016Real"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v31.CFrame = PrimaryPart.CFrame * v31:GetAttribute("Offset");
                    v31.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v31, 0.04);
                end,

                [86] = function() -- Line: 411
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v32 = QuickFX({
                        FX = BarrageFinisher["llsmears.016Real"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v32.CFrame = PrimaryPart.CFrame * v32:GetAttribute("Offset");
                    v32.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v32, 0.04);
                end,

                [87] = function() -- Line: 419
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v33 = QuickFX({
                        FX = BarrageFinisher["llsmears.017Real"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v33.CFrame = PrimaryPart.CFrame * v33:GetAttribute("Offset");
                    v33.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v33, 0.04);
                end,

                [88] = function() -- Line: 427
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v34 = QuickFX({
                        FX = BarrageFinisher["llsmears.017Real"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v34.CFrame = PrimaryPart.CFrame * v34:GetAttribute("Offset");
                    v34.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v34, 0.04);
                    local v35 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v35.CFrame = PrimaryPart.CFrame * v35:GetAttribute("Offset");
                    v35.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v35, 0.04);
                    local v36 = QuickFX({
                        FX = BarrageFinisher["llsmears.011Real3"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v36.CFrame = PrimaryPart.CFrame * v36:GetAttribute("Offset");
                    v36.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v36, 0.04);
                end,

                [89] = function() -- Line: 445
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v37 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v37.CFrame = PrimaryPart.CFrame * v37:GetAttribute("Offset");
                    v37.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v37, 0.04);
                    local v38 = QuickFX({
                        FX = BarrageFinisher["llsmears.011Real3"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v38.CFrame = PrimaryPart.CFrame * v38:GetAttribute("Offset");
                    v38.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v38, 0.04);
                end,

                [93] = function() -- Line: 459
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v39 = QuickFX({
                        FX = BarrageFinisher["llsmears.012Real"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v39.CFrame = PrimaryPart.CFrame * v39:GetAttribute("Offset");
                    v39.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v39, 0.04);
                end,

                [97] = function() -- Line: 468
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v40 = QuickFX({
                        FX = BarrageFinisher["llsmears.011Real4"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v40.CFrame = PrimaryPart.CFrame * v40:GetAttribute("Offset");
                    v40.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v40, 0.04);
                end,

                [98] = function() -- Line: 477
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v41 = QuickFX({
                        FX = BarrageFinisher["llsmears.011Real5"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v41.CFrame = PrimaryPart.CFrame * v41:GetAttribute("Offset");
                    v41.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v41, 0.04);
                end,

                [101] = function() -- Line: 486
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v42 = QuickFX({
                        FX = BarrageFinisher["llsmears.011Real6"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v42.CFrame = PrimaryPart.CFrame * v42:GetAttribute("Offset");
                    v42.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v42, 0.04);
                end,

                [102] = function() -- Line: 495
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v43 = QuickFX({
                        FX = BarrageFinisher["llsmears.011Real6"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v43.CFrame = PrimaryPart.CFrame * v43:GetAttribute("Offset");
                    v43.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v43, 0.04);
                end,

                [107] = function() -- Line: 505
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v44 = QuickFX({
                        FX = BarrageFinisher["llsmears.011Real7"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v44.CFrame = PrimaryPart.CFrame * v44:GetAttribute("Offset");
                    v44.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v44, 0.04);
                end,

                [108] = function() -- Line: 514
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v45 = QuickFX({
                        FX = BarrageFinisher["llsmears.011Real7"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v45.CFrame = PrimaryPart.CFrame * v45:GetAttribute("Offset");
                    v45.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v45, 0.04);
                end,

                [109] = function() -- Line: 523
                    -- upvalues: BarrageFinisher (copy), hit (ref), u7 (ref), EFP (ref), TweenService (ref), dtwait (ref)
                    local v46 = {};

                    for _, child in pairs(BarrageFinisher.Glows:GetChildren()) do
                        local v47 = hit:FindFirstChild(child.Name);

                        if v47 then
                            local v48 = u7._maid:give(child:Clone());
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = v48;
                            Weld.Part1 = v47;
                            Weld.Parent = v48;
                            v48.Name = "uh";
                            v48.Parent = EFP;

                            for _, descendant in pairs(v48:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Rate = 4;
                                    TweenService:Create(descendant, TweenInfo.new(0.584, Enum.EasingStyle.Sine), {
                                        Rate = 10
                                    }):Play();
                                    task.delay(1.1, function() -- Line: 539
                                        -- upvalues: TweenService (ref), descendant (copy)
                                        TweenService:Create(descendant, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                                            Rate = 150
                                        }):Play();
                                    end);
                                end;
                            end;

                            table.insert(v46, v48);
                        end;
                    end;

                    dtwait(1.6);

                    for _, v in pairs(v46) do
                        for _, descendant in pairs(v:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                                game.Debris:AddItem(descendant, 0.7);
                            end;
                        end;
                    end;
                end,

                [111] = function() -- Line: 562
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v49 = QuickFX({
                        FX = BarrageFinisher["llsmears.013Real"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v49.CFrame = PrimaryPart.CFrame * v49:GetAttribute("Offset");
                    v49.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v49, 0.04);
                    local v50 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real2"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v50.CFrame = PrimaryPart.CFrame * v50:GetAttribute("Offset");
                    v50.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v50, 0.04);
                end,

                [112] = function() -- Line: 577
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v51 = QuickFX({
                        FX = BarrageFinisher["llsmears.013Real"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v51.CFrame = PrimaryPart.CFrame * v51:GetAttribute("Offset");
                    v51.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v51, 0.04);
                end,

                [113] = function() -- Line: 587
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v52 = QuickFX({
                        FX = BarrageFinisher["llsmears.013Real"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v52.CFrame = PrimaryPart.CFrame * v52:GetAttribute("Offset");
                    v52.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v52, 0.04);
                end,

                [114] = function() -- Line: 598
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v53 = QuickFX({
                        FX = BarrageFinisher["llsmears.012Real2"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v53.CFrame = PrimaryPart.CFrame * v53:GetAttribute("Offset");
                    v53.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v53, 0.04);
                    local v54 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real3"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v54.CFrame = PrimaryPart.CFrame * v54:GetAttribute("Offset");
                    v54.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v54, 0.04);
                end,

                [115] = function() -- Line: 612
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v55 = QuickFX({
                        FX = BarrageFinisher["llsmears.012Real2"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v55.CFrame = PrimaryPart.CFrame * v55:GetAttribute("Offset");
                    v55.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v55, 0.04);
                    local v56 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real4"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v56.CFrame = PrimaryPart.CFrame * v56:GetAttribute("Offset");
                    v56.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v56, 0.04);
                end,

                [116] = function() -- Line: 627
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v57 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real4"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v57.CFrame = PrimaryPart.CFrame * v57:GetAttribute("Offset");
                    v57.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v57, 0.04);
                end,

                [117] = function() -- Line: 638
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v58 = QuickFX({
                        FX = BarrageFinisher["llsmears.015Real"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v58.CFrame = PrimaryPart.CFrame * v58:GetAttribute("Offset");
                    v58.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v58, 0.04);
                end,

                [118] = function() -- Line: 649
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v59 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real5"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v59.CFrame = PrimaryPart.CFrame * v59:GetAttribute("Offset");
                    v59.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v59, 0.04);
                end,

                [124] = function() -- Line: 660
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v60 = QuickFX({
                        FX = BarrageFinisher["llsmears.017Real2"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v60.CFrame = PrimaryPart.CFrame * v60:GetAttribute("Offset");
                    v60.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v60, 0.04);
                end,

                [125] = function() -- Line: 671
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v61 = QuickFX({
                        FX = BarrageFinisher["llsmears.017Real2"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v61.CFrame = PrimaryPart.CFrame * v61:GetAttribute("Offset");
                    v61.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v61, 0.04);
                    local v62 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real6"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v62.CFrame = PrimaryPart.CFrame * v62:GetAttribute("Offset");
                    v62.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v62, 0.04);
                end,

                [126] = function() -- Line: 686
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v63 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real6"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v63.CFrame = PrimaryPart.CFrame * v63:GetAttribute("Offset");
                    v63.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v63, 0.04);
                end,

                [130] = function() -- Line: 694
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v64 = QuickFX({
                        FX = BarrageFinisher["llsmears.012Real3"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v64.CFrame = PrimaryPart.CFrame * v64:GetAttribute("Offset");
                    v64.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v64, 0.04);
                end,

                [141] = function() -- Line: 703
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v65 = QuickFX({
                        FX = BarrageFinisher["llsmears.011Real8"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v65.CFrame = PrimaryPart.CFrame * v65:GetAttribute("Offset");
                    v65.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v65, 0.04);
                end,

                [142] = function() -- Line: 712
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v66 = QuickFX({
                        FX = BarrageFinisher["llsmears.011Real8"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v66.CFrame = PrimaryPart.CFrame * v66:GetAttribute("Offset");
                    v66.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v66, 0.04);
                end,

                [148] = function() -- Line: 722
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v67 = QuickFX({
                        FX = BarrageFinisher["llsmears.013Real2"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v67.CFrame = PrimaryPart.CFrame * v67:GetAttribute("Offset");
                    v67.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v67, 0.04);
                    local v68 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real7"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v68.CFrame = PrimaryPart.CFrame * v68:GetAttribute("Offset");
                    v68.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v68, 0.04);
                end,

                [149] = function() -- Line: 737
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v69 = QuickFX({
                        FX = BarrageFinisher["llsmears.013Real2"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v69.CFrame = PrimaryPart.CFrame * v69:GetAttribute("Offset");
                    v69.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v69, 0.04);
                end,

                [150] = function() -- Line: 746
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v70 = QuickFX({
                        FX = BarrageFinisher["llsmears.013Real2"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v70.CFrame = PrimaryPart.CFrame * v70:GetAttribute("Offset");
                    v70.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v70, 0.04);
                end,

                [151] = function() -- Line: 756
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v71 = QuickFX({
                        FX = BarrageFinisher["llsmears.009Real3"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v71.CFrame = PrimaryPart.CFrame * v71:GetAttribute("Offset");
                    v71.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v71, 0.04);
                end,

                [152] = function() -- Line: 765
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref), QuickWeld (ref), hit (ref), Able (ref), dtwait (ref)
                    local v72 = QuickFX({
                        FX = BarrageFinisher["llsmears.009Real3"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v72.CFrame = PrimaryPart.CFrame * v72:GetAttribute("Offset");
                    v72.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v72, 0.04);
                    local v73 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real8"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v73.CFrame = PrimaryPart.CFrame * v73:GetAttribute("Offset");
                    v73.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v73, 0.04);
                    local v74 = QuickWeld({
                        FX = BarrageFinisher.Glow,
                        Maid = u7._maid,
                        P = hit.Torso
                    });
                    Able({
                        On = true,
                        FX = v74
                    });
                    dtwait(1);
                    Able({
                        On = false,
                        FX = v74
                    });
                end,

                [153] = function() -- Line: 786
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v75 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real9"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v75.CFrame = PrimaryPart.CFrame * v75:GetAttribute("Offset");
                    v75.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v75, 0.04);
                end,

                [155] = function() -- Line: 795
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v76 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real10"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v76.CFrame = PrimaryPart.CFrame * v76:GetAttribute("Offset");
                    v76.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v76, 0.04);
                end,

                [162] = function() -- Line: 804
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v77 = QuickFX({
                        FX = BarrageFinisher["llsmears.017Real3"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v77.CFrame = PrimaryPart.CFrame * v77:GetAttribute("Offset");
                    v77.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v77, 0.04);
                end,

                [163] = function() -- Line: 813
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v78 = QuickFX({
                        FX = BarrageFinisher["llsmears.017Real3"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v78.CFrame = PrimaryPart.CFrame * v78:GetAttribute("Offset");
                    v78.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v78, 0.04);
                    local v79 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real11"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v79.CFrame = PrimaryPart.CFrame * v79:GetAttribute("Offset");
                    v79.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v79, 0.04);
                end,

                [164] = function() -- Line: 827
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v80 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real11"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v80.CFrame = PrimaryPart.CFrame * v80:GetAttribute("Offset");
                    v80.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v80, 0.04);
                end,

                [168] = function() -- Line: 838
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v81 = QuickFX({
                        FX = BarrageFinisher["llsmears.012Real4"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v81.CFrame = PrimaryPart.CFrame * v81:GetAttribute("Offset");
                    v81.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v81, 0.04);
                end,

                [188] = function() -- Line: 848
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v82 = QuickFX({
                        FX = BarrageFinisher["llsmears.013Real3"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v82.CFrame = PrimaryPart.CFrame * v82:GetAttribute("Offset");
                    v82.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v82, 0.04);
                end,

                [189] = function() -- Line: 859
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v83 = QuickFX({
                        FX = BarrageFinisher["llsmears.012Real5"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v83.CFrame = PrimaryPart.CFrame * v83:GetAttribute("Offset");
                    v83.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v83, 0.04);
                end,

                [190] = function() -- Line: 869
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v84 = QuickFX({
                        FX = BarrageFinisher["llsmears.012Real6"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v84.CFrame = PrimaryPart.CFrame * v84:GetAttribute("Offset");
                    v84.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v84, 0.04);
                    local v85 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real12"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v85.CFrame = PrimaryPart.CFrame * v85:GetAttribute("Offset");
                    v85.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v85, 0.04);
                end,

                [191] = function() -- Line: 884
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v86 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real12"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v86.CFrame = PrimaryPart.CFrame * v86:GetAttribute("Offset");
                    v86.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v86, 0.04);
                end,

                [192] = function() -- Line: 895
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref)
                    local v87 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real13"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v87.CFrame = PrimaryPart.CFrame * v87:GetAttribute("Offset");
                    v87.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v87, 0.04);
                end,

                [193] = function() -- Line: 905
                    -- upvalues: QuickFX (ref), BarrageFinisher (copy), u7 (ref), PrimaryPart (ref), char (ref), u9 (ref)
                    local v88 = QuickFX({
                        FX = BarrageFinisher["llsmears.014Real14"],
                        Maid = u7._maid,
                        Anchor = CFrame.new(10000, 1000, 10000)
                    });
                    v88.CFrame = PrimaryPart.CFrame * v88:GetAttribute("Offset");
                    v88.Color = char["Right Arm"].Color;
                    game.Debris:AddItem(v88, 0.04);
                    u9:Destroy();
                end
            };
            (function() -- Line: 917, Name: FrameTime
                -- upvalues: BarrageFinisher (copy), char (ref), u89 (copy), u21 (copy)
                local u90 = 10;
                local u91 = nil;
                local _ = workspace.CurrentCamera;
                local v92 = BarrageFinisher["Untitled WITH FX"];
                tick();
                local _ = char.HumanoidRootPart;
                game:GetService("TweenService");
                v92:FindFirstChild("FOV");
                u91 = game:GetService("RunService").Heartbeat:Connect(function(p93) -- Line: 939
                    -- upvalues: u90 (ref), u89 (ref), u21 (ref), u91 (ref)
                    u90 = u90 + p93 * 60;

                    if u90 < 241 then
                        for i, v in pairs(u89) do
                            if i <= u90 and not u21[i] then
                                u21[i] = true;
                                v();
                            end;
                        end;

                        return;
                    end;

                    u91:Disconnect();
                end);
                task.delay(4, function() -- Line: 1010
                    -- upvalues: u91 (ref)
                    if u91 then
                        u91:Disconnect();
                    end;
                end);
            end)();
        end)();
    end);
    wait(10);

    if not u8 then
        u8 = true;
        u7._maid:doCleaning();
    end;
end;

return v1;