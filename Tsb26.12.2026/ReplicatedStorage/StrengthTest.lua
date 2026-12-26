-- ModuleScript: StrengthTest
-- Path: ReplicatedStorage/StrengthTest

-- Decompiled with Potassium's decompiler.

local u3 = {
    Perfect = 0.0456,
    Good = 0.168,
    Speed = { 0.5, 0.61 },
    RampAt = 2,
    RampMul = 1.3,
    MaxTime = 4,
    Target = { 0.09, 0.16 },
    FlipTime = { 0.5, 1.4 },
    Miss = 0.08,
    Harder = { 1, 1.18, 1.36, 1.5, 1.62 },
    MaxStreak = 3,
    ChoiceTime = 5,
    PromptRange = 12,
    SwingSpeed = 1.1,
    SmashAt = {
        Eh = 1.92,
        Good = 1.17,
        Perfect = 1.03,
        Miss = 1.92
    },
    PumpkinDown = 20,
    Spicy = 0.35,
    Styles = { {
            Speed = 1,
            Target = 1
        }, {
            Speed = 1,
            Target = 0.8,
            Wave = 0.3
        }, {
            Speed = 1,
            Target = 1,
            Rush = { 0.75, 1.4 }
        }, {
            Speed = 0.85,
            Target = 1.6
        }, {
            Speed = 1.15,
            Target = 0.5
        } },
    Cam = {
        Pos = Vector3.new(13, 22.5, -54),
        Look = Vector3.new(4, 32, 2),
        FollowPos = 0.04,
        FollowLook = 0.14,
        PerfectPos = 0.22,
        PerfectLook = 0.6,
        Lift = 0,
        PerfectBack = 9,
        Pre = 14,
        PreLead = 0.3,
        PreTime = 0.9,
        On = true,
        LiftTime = 1.6,
        In = 1,
        Out = 0.85
    },
    Candy = {
        Perfect = 100,
        Good = 60,
        Eh = 35,
        Miss = 0
    },
    Pow = {
        Perfect = { 1, 1 },
        Good = { 0.68, 0.86 },
        Eh = { 0.38, 0.6 },
        Miss = { 0.08, 0.3 }
    },

    CandyCol = function(p1) -- Line: 53
        return p1 >= 100 and "#FFCD32" or (p1 >= 40 and "#FFA532" or (p1 > 0 and "#C8C8CD" or "#C82832"));
    end,

    FX = {
        Perfect = "Perfect",
        Good = "Great",
        Eh = "Regular",
        Miss = "Weak"
    },
    Rank = {
        Miss = 0,
        Eh = 1,
        Good = 2,
        Perfect = 3
    },
    Anims = {
        Walk = 137383231764977,
        Hold = 70642198431959,
        Miss = 77093987064136,
        Eh = 77093987064136,
        Good = 83112882339307,
        Perfect = 81927292161896,
        Throw = 105850397287471
    },
    Sounds = {
        Perfect = "rbxassetid://104519240385901",
        Good = "rbxassetid://128369798211337",
        Eh = "rbxassetid://71823482357389",
        Swing = "",
        Bell = "",
        Bust = "",
        Cash = "",
        Miss = "",
        Claim = "rbxassetid://95806542857011"
    },
    MoveAfter = 0.7,
    Cooldown = 600,
    Leash = 6,
    Lunge = 1.5,
    NoCooldown = {
        YungCrepetics = true,
        ILuvMrCool = true
    },
    Allowed = {
        YungCrepetics = true,
        ILuvMrCool = true
    },

    rnd = function(p2) -- Line: 102
        return p2[1] + math.random() * (p2[2] - p2[1]);
    end
};

function u3.tier(p4, p5, p6) -- Line: 106
    -- upvalues: u3 (copy)
    local math_abs_ret = math.abs(p4 - p5);

    return (p4 <= u3.Miss or 1 - u3.Miss <= p4) and "Miss" or (math_abs_ret <= (p6 or u3.Perfect) / 2 and "Perfect" or (math_abs_ret <= u3.Good / 2 and "Good" or "Eh"));
end;

function u3.points(p7) -- Line: 118
    local HitSpot = p7:FindFirstChild("HitSpot");

    if HitSpot then
        return nil, HitSpot.Position, ((p7["Cylinder.017"].Position - HitSpot.Position) * Vector3.new(1, 0, 1)).Unit;
    end;

    local Stairs = p7:FindFirstChild("Stairs");
    local v8 = Stairs and Stairs:FindFirstChild("Step1") or p7["Cube.080"];
    local v9 = p7["Cylinder.017"];
    local Unit = ((v9.Position - v8.Position) * Vector3.new(1, 0, 1)).Unit;

    return v8.Position - Unit * (v8.Size.Z / 2 + 1.5), v9.Position - Unit * 4, Unit;
end;

local Assets = script:WaitForChild("Assets");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local ContextActionService = game:GetService("ContextActionService");
local Debris = game:GetService("Debris");
local LocalPlayer = game.Players.LocalPlayer;
local u10 = {};
local u11 = nil;
local u12 = nil;
local u13 = nil;

local function _(p14) -- Line: 147
    return TweenInfo.new(p14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
end;

local u15 = {
    Perfect = Color3.fromRGB(255, 70, 70),
    Good = Color3.fromRGB(255, 170, 55),
    Eh = Color3.fromRGB(200, 200, 205),
    Miss = Color3.fromRGB(140, 25, 35)
};
local u16 = {
    Perfect = { "PERFECT!", 44, 1 },
    Good = { "GOOD!", 34, 0.6 },
    Eh = { "EH...", 28, 0.3 },
    Miss = { "MISS!", 32, 0.5 }
};
local u17 = {
    Perfect = 1.25,
    Good = 0.45,
    Eh = 0.4,
    Miss = 0.3
};
local u18 = {
    Color3.fromRGB(255, 120, 20),
    Color3.fromRGB(150, 60, 220),
    Color3.fromRGB(60, 220, 90),
    Color3.fromRGB(255, 60, 140),
    Color3.fromRGB(255, 230, 60)
};

function u10.shake(p19) -- Line: 186
    if shared.addshake then
        shared.addshake(p19);
    end;
end;

local u20 = {};

local function u26(u21, p22) -- Line: 193
    -- upvalues: u20 (copy)
    if not p22 then
        return;
    end;

    local v23;

    if u21 then
        v23 = u21:FindFirstChildOfClass("Humanoid");
    else
        v23 = u21;
    end;

    local v24;

    if v23 then
        v24 = v23:FindFirstChildOfClass("Animator");
    else
        v24 = v23;
    end;

    if v24 then
        if not u20[u21] then
            u20[u21] = {};
            u21.AncestryChanged:Connect(function() -- Line: 204
                -- upvalues: u21 (copy), u20 (ref)
                if not u21.Parent then
                    u20[u21] = nil;
                end;
            end);
        end;

        local v25 = u20[u21][p22];

        if not v25 then
            local CharacterHandler = u21:FindFirstChild("CharacterHandler");

            if CharacterHandler then
                CharacterHandler = CharacterHandler:FindFirstChild("AnimationPlayer") or CharacterHandler:WaitForChild("AnimationPlayer", 5);
            end;

            if not CharacterHandler then
                return;
            end;

            v25 = require(CharacterHandler).playAnimation(v23, p22);

            if not v25 or typeof(v25) ~= "Instance" then
                return;
            end;

            u20[u21][p22] = v25;
        end;

        return v25;
    end;
end;

local function u28(p27) -- Line: 226
    if p27 then
        p27 = p27:FindFirstChildOfClass("Humanoid");
    end;

    if p27 then
        p27 = p27:FindFirstChildOfClass("Animator");
    end;

    if not p27 then
        return;
    end;

    for _, v in pairs(p27:GetPlayingAnimationTracks()) do
        if v.Priority.Value >= Enum.AnimationPriority.Action.Value then
            v:AdjustWeight(0, 0);
            v:Stop(0);
        end;
    end;
end;

local function u30(p29) -- Line: 240
    -- upvalues: u20 (copy), u3 (copy)
    for i, v in pairs(u20[p29] or {}) do
        if v.IsPlaying and i ~= u3.Anims.Throw then
            v:Stop(0.25);
        end;
    end;
end;

function u10.throw(u31) -- Line: 248
    -- upvalues: u26 (copy), u3 (copy), TweenService (copy), Debris (copy), u28 (copy), LocalPlayer (copy), u10 (copy)
    if not u31 or u31:GetAttribute("Threw") then
        return;
    end;

    u31:SetAttribute("Threw", true);
    local HumanoidRootPart = u31:FindFirstChild("HumanoidRootPart");
    local u32 = u26(u31, u3.Anims.Throw);
    local u33 = false;

    local function u39() -- Line: 256
        -- upvalues: u33 (ref), u31 (copy), HumanoidRootPart (copy), TweenService (ref), Debris (ref)
        if u33 then
            return;
        end;

        u33 = true;
        local v34 = u31:FindFirstChild("100T Hammer");

        if not (v34 and HumanoidRootPart) then
            return;
        end;

        local u35 = v34:Clone();

        for _, descendant in pairs(v34:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Transparency = 1;
            end;
        end;

        for _, descendant in pairs(u35:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = false;
                descendant.CanCollide = true;
                descendant.CanQuery = false;
                descendant.CanTouch = false;
                descendant.Massless = false;
                descendant.LocalTransparencyModifier = 0;
                pcall(function() -- Line: 279
                    -- upvalues: descendant (copy)
                    descendant.CollisionGroup = "untouchable";
                end);
            elseif descendant:IsA("JointInstance") and not (descendant:IsA("WeldConstraint") or (not descendant.Part0 or descendant.Part0:IsDescendantOf(u35))) then
                descendant:Destroy();
            end;
        end;

        u35.Parent = workspace;
        local v36 = u35.PrimaryPart or u35:FindFirstChildWhichIsA("BasePart", true);

        if v36 then
            local v37 = HumanoidRootPart.CFrame.RightVector * (46 + math.random() * 10) + HumanoidRootPart.CFrame.LookVector * 6;
            local v38 = 30 + math.random() * 7;
            v36.AssemblyLinearVelocity = v37 + Vector3.new(0, v38, 0);
            v36.AssemblyAngularVelocity = HumanoidRootPart.CFrame.LookVector * -(10 + math.random() * 6);
        end;

        task.delay(3, function() -- Line: 292
            -- upvalues: u35 (copy), TweenService (ref), Debris (ref)
            for _, descendant in pairs(u35:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play();
                end;
            end;

            Debris:AddItem(u35, 1.1);
        end);
    end;

    if u32 then
        task.spawn(function() -- Line: 302
            -- upvalues: u32 (copy), u28 (ref), u31 (copy), u39 (copy), LocalPlayer (ref), u3 (ref), u10 (ref)
            local os_clock_ret = os.clock();

            while u32.Length <= 0 and os.clock() - os_clock_ret < 1.5 do
                task.wait();
            end;

            u28(u31);
            u32.Looped = false;
            u32.Priority = Enum.AnimationPriority.Action4;
            local u40 = nil;
            u40 = u32:GetMarkerReachedSignal("throw"):Connect(function() -- Line: 310
                -- upvalues: u40 (ref), u39 (ref)
                u40:Disconnect();
                u39();
            end);
            u32:Play(0, 1);

            if u31 == LocalPlayer.Character then
                task.delay(u3.MoveAfter, function() -- Line: 316
                    -- upvalues: u10 (ref)
                    if u10.release then
                        u10.release();
                    end;
                end);
            end;

            u32.Stopped:Once(function() -- Line: 322
                -- upvalues: u40 (ref), u39 (ref)
                if u40.Connected then
                    u40:Disconnect();
                end;

                u39();
            end);
        end);
    else
        u39();

        if u31 == LocalPlayer.Character and u10.release then
            u10.release();
        end;
    end;
end;

local function _(p41) -- Line: 337
    if shared.SetCore then
        shared.SetCore(p41, nil, true);

        return;
    end;

    pcall(game.StarterGui.SetCoreGuiEnabled, game.StarterGui, Enum.CoreGuiType.Backpack, p41);
end;

local function _(p42, p43) -- Line: 345
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    if Character then
        return (Character.Position - p42).Magnitude < p43;
    end;

    return false;
end;

local function _() -- Line: 354
    -- upvalues: LocalPlayer (copy)
    local Bar = LocalPlayer.PlayerGui:FindFirstChild("Bar");
    local v44;

    if Bar then
        v44 = Bar:FindFirstChild("MagicHealth");
    else
        v44 = Bar;
    end;

    return Bar, v44;
end;

local function _(p45, p46) -- Line: 360
    -- upvalues: Debris (copy)
    if not p45 or p45 == "" then
        return;
    end;

    local Sound = Instance.new("Sound");
    Sound.SoundId = p45;
    Sound.Parent = p46;
    Sound:Play();
    Debris:AddItem(Sound, 6);
end;

local function u53(p47, p48, p49) -- Line: 371
    -- upvalues: u18 (copy), TweenService (copy), Debris (copy)
    for i = 1, p48 do
        local Part = Instance.new("Part");
        Part.Shape = Enum.PartType.Ball;
        Part.Size = Vector3.new(0.6, 0.6, 0.6);
        Part.Material = Enum.Material.SmoothPlastic;
        Part.Color = u18[math.random(#u18)];
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Position = p47;
        Part.Parent = workspace;

        if p49 then
            local v50 = math.random() * 3.141592653589793 * 2;
            local v51 = math.cos(v50) * math.random(18, 30);
            local math_random_ret = math.random(4, 12);
            local v52 = math.sin(v50) * math.random(18, 30);
            Part.AssemblyLinearVelocity = Vector3.new(v51, math_random_ret, v52);
        else
            local math_random_ret = math.random(-12, 12);
            local math_random_ret2 = math.random(28, 45);
            Part.AssemblyLinearVelocity = Vector3.new(math_random_ret, math_random_ret2, math.random(-12, 12));
        end;

        task.delay(1.3, function() -- Line: 390
            -- upvalues: TweenService (ref), Part (copy)
            TweenService:Create(Part, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = Vector3.new(0, 0, 0)
            }):Play();
        end);
        Debris:AddItem(Part, 1.8);
        local _ = i;
    end;
end;

local function u57(p54, p55, p56) -- Line: 397
    -- upvalues: TweenService (copy)
    for _, descendant in pairs(p54:GetDescendants()) do
        if descendant:IsA("Frame") and descendant.BackgroundTransparency < 1 then
            TweenService:Create(descendant, TweenInfo.new(p55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = p56
            }):Play();
        elseif descendant:IsA("TextLabel") then
            TweenService:Create(descendant, TweenInfo.new(p55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                TextTransparency = p56
            }):Play();
        elseif descendant:IsA("UIStroke") then
            TweenService:Create(descendant, TweenInfo.new(p55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = p56
            }):Play();
        end;
    end;
end;

local function u60(p58, p59) -- Line: 409
    -- upvalues: TweenService (copy)
    for _, descendant in pairs(p58:GetDescendants()) do
        if descendant:IsA("Frame") and descendant.BackgroundTransparency < 1 then
            local BackgroundTransparency = descendant.BackgroundTransparency;
            descendant.BackgroundTransparency = 1;
            TweenService:Create(descendant, TweenInfo.new(p59, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = BackgroundTransparency
            }):Play();
        elseif descendant:IsA("TextLabel") then
            descendant.TextTransparency = 1;
            TweenService:Create(descendant, TweenInfo.new(p59, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                TextTransparency = 0
            }):Play();
        elseif descendant:IsA("UIStroke") then
            descendant.Transparency = 1;
            TweenService:Create(descendant, TweenInfo.new(p59, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 0
            }):Play();
        end;
    end;
end;

local function u64(p61, p62) -- Line: 425
    -- upvalues: TweenService (copy)
    local v63 = p62 and 0.01 or 0.3;
    local QTE = p61:FindFirstChild("QTE");

    if QTE then
        QTE.Name = "QTEOut";
    end;

    local Attribute = p61:GetAttribute("OgSize");
    local Attribute2 = p61:GetAttribute("OgPos");

    if Attribute and Attribute2 then
        TweenService:Create(p61, TweenInfo.new(v63, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Rotation = 0,
            Size = Attribute,
            Position = Attribute2
        }):Play();
    end;

    for _, descendant in pairs(p61:GetDescendants()) do
        if descendant:GetAttribute("StrengthHid") then
            descendant:SetAttribute("StrengthHid", nil);

            if descendant:IsA("TextLabel") then
                TweenService:Create(descendant, TweenInfo.new(v63 * 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    TextTransparency = 0
                }):Play();
            else
                descendant.Visible = true;
            end;
        end;
    end;

    local Health = p61:FindFirstChild("Health");

    if Health and (Health:GetAttribute("StrengthHp") and not p61:FindFirstChild("QTE")) then
        Health:SetAttribute("StrengthHp", nil);
        Health.Visible = true;
    end;

    if QTE then
        TweenService:Create(QTE, TweenInfo.new(v63, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageTransparency = 1
        }):Play();
        local Glow = QTE:FindFirstChild("Glow");

        if Glow then
            TweenService:Create(Glow, TweenInfo.new(v63, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ImageTransparency = 1
            }):Play();
        end;

        task.delay(v63, function() -- Line: 459
            -- upvalues: QTE (copy)
            QTE:Destroy();
        end);
    end;
end;

local function u71(u65, u66) -- Line: 465
    -- upvalues: Assets (copy), UserInputService (copy), TweenService (copy), u10 (copy), u64 (copy)
    local QTE = u65:FindFirstChild("QTE");

    if QTE then
        return QTE, false;
    end;

    local Bar = Assets.Bar;
    local Attribute = Bar:GetAttribute("Raise");
    local Health = u65:FindFirstChild("Health");
    local v67 = Health and Health:FindFirstChild("Bar") and Health.Bar:FindFirstChild("Bar");

    if not (v67 and v67.ImageColor3) then
        local _ = Bar.ImageColor3;
    end;

    if not u65:GetAttribute("OgSize") then
        u65:SetAttribute("OgSize", u65.Size);
    end;

    u65:SetAttribute("OgPos", shared.barPos or UDim2.new(0.5, 0, 1, -(UserInputService.TouchEnabled and 150 or 90)));
    local Attribute2 = u65:GetAttribute("OgSize");
    local Attribute3 = u65:GetAttribute("OgPos");
    local u68 = Bar:Clone();
    u68.Name = "QTE";
    u68.Inner:Destroy();
    u68.ImageColor3 = Color3.fromRGB(22, 18, 28);
    u68.ImageTransparency = 1;
    u68.ZIndex = 4;
    local Glow = u68:FindFirstChild("Glow");
    local v69;

    if Glow then
        v69 = Glow.ImageTransparency;
        Glow.ZIndex = 6;
        Glow.ImageTransparency = 1;
    else
        v69 = 0.5;
    end;

    u68:SetAttribute("Base", Attribute3 - UDim2.fromOffset(0, Attribute));
    u68.Parent = u65;
    task.delay(0.36, function() -- Line: 497
        -- upvalues: u68 (ref), u65 (copy), Health (copy)
        if u68.Name == "QTE" and (u68.Parent == u65 and (Health and Health.Visible)) then
            Health:SetAttribute("StrengthHp", true);
            Health.Visible = false;
        end;
    end);

    for _, child in pairs(u65:GetChildren()) do
        if child:IsA("TextLabel") and child.Visible then
            child:SetAttribute("StrengthHid", true);
            TweenService:Create(child, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                TextTransparency = 1
            }):Play();

            for _, descendant in pairs(child:GetDescendants()) do
                if descendant:IsA("TextLabel") then
                    descendant:SetAttribute("StrengthHid", true);
                    TweenService:Create(descendant, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        TextTransparency = 1
                    }):Play();
                end;
            end;
        elseif child.Name == "cdholder" and child.Visible then
            child:SetAttribute("StrengthHid", true);
            child.Visible = false;
        end;
    end;

    TweenService:Create(u65, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(Attribute2.X.Scale, Attribute2.X.Offset, Attribute2.Y.Scale, Bar:GetAttribute("Height")),
        Position = Attribute3 - UDim2.fromOffset(0, Attribute)
    }):Play();
    TweenService:Create(u68, TweenInfo.new(0.36, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ImageTransparency = 0.05
    }):Play();

    if Glow then
        TweenService:Create(Glow, TweenInfo.new(0.36, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageTransparency = v69
        }):Play();
    end;

    u10.bind = u66;
    local u70 = nil;
    u70 = u66:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 530
        -- upvalues: u66 (copy), u70 (ref), u64 (ref), u65 (copy)
        if u66.Parent then
            return;
        end;

        u70:Disconnect();
        u64(u65);
    end);

    if not u66.Parent then
        u70:Disconnect();
        u64(u65);
    end;

    return u68, true;
end;

local function u88(p72, p73, p74, u75, u76, p77, p78, p79) -- Line: 545
    -- upvalues: TweenService (copy), Debris (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p73;
    Attachment.Parent = workspace.Terrain;
    local u80 = p72:Clone();
    u80.Adornee = Attachment;
    u80.StudsOffset = Vector3.new(u75 * 6, 0, 0);
    local Text = u80.Text;
    local UIStroke = Text.UIStroke;
    local UIScale = Text.UIScale;
    Text.Text = p74;
    Text.TextTransparency = 1;
    UIStroke.Transparency = 1;
    UIScale.Scale = 0.3;
    Text.Rotation = -12 * u75;
    u80.Parent = Attachment;
    local v81 = p79 or 0.3;
    local u82 = (2 + math.random() * 2) * u75;
    local u83 = p77 * (0.8 + math.random() * 0.8);
    local v84 = TweenService:Create(u80, TweenInfo.new(v81, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        StudsOffset = Vector3.new(u75 * (1.5 + u76), 0, 0)
    });
    v84:Play();
    v84.Completed:Once(function() -- Line: 568
        -- upvalues: u80 (copy), TweenService (ref), u75 (copy), u76 (copy), u82 (copy), u83 (copy)
        if not u80.Parent then
            return;
        end;

        TweenService:Create(u80, TweenInfo.new(1.9, Enum.EasingStyle.Linear), {
            StudsOffset = Vector3.new(u75 * (1.5 + u76) + u82, u83, 0)
        }):Play();
    end);
    TweenService:Create(Text, TweenInfo.new(v81, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        TextTransparency = 0,
        Rotation = 0
    }):Play();
    TweenService:Create(UIStroke, TweenInfo.new(v81, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 0
    }):Play();
    local v85 = TweenService:Create(UIScale, TweenInfo.new(v81 * 0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = 1.15
    });
    v85:Play();
    v85.Completed:Once(function() -- Line: 578
        -- upvalues: TweenService (ref), UIScale (copy)
        TweenService:Create(UIScale, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
    end);

    local function v87(u86) -- Line: 582
        -- upvalues: Text (copy), TweenService (ref), UIScale (copy)
        if not Text.Parent then
            return;
        end;

        task.spawn(function() -- Line: 586
            -- upvalues: TweenService (ref), UIScale (ref), u86 (copy), Text (ref)
            TweenService:Create(UIScale, TweenInfo.new(0.06, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Scale = 1 + 0.2 * u86
            }):Play();

            for i = 1, 4 do
                TweenService:Create(Text, TweenInfo.new(0.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Rotation = (math.random() * 2 - 1) * 10 * u86
                }):Play();
                task.wait(0.05);
                local _ = i;
            end;

            TweenService:Create(Text, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Rotation = 0
            }):Play();
            TweenService:Create(UIScale, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
        end);
    end;

    if p78 and p78 > 0 then
        task.delay(v81 * 0.6, v87, p78);
    end;

    task.delay(v81 + 0.35, function() -- Line: 600
        -- upvalues: u80 (copy), TweenService (ref), Text (copy), UIStroke (copy)
        if not u80.Parent then
            return;
        end;

        TweenService:Create(Text, TweenInfo.new(1.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            TextTransparency = 1,
            Rotation = math.random(-8, 8)
        }):Play();
        TweenService:Create(UIStroke, TweenInfo.new(1.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 1
        }):Play();
    end);
    Debris:AddItem(Attachment, 2.7);

    return v87;
end;

local function u91(p89) -- Line: 612
    -- upvalues: u13 (ref), RunService (copy), ContextActionService (copy), LocalPlayer (copy), u64 (copy), u11 (ref)
    if u13 then
        RunService:UnbindFromRenderStep(u13);
        u13 = nil;
    end;

    ContextActionService:UnbindAction("StrengthLock");

    if p89 then
        for _, child in pairs(p89:GetChildren()) do
            if child.Name == "StrengthAlign" then
                child:Destroy();
            end;
        end;
    end;

    local Bar = LocalPlayer.PlayerGui:FindFirstChild("Bar");
    local v90;

    if Bar then
        v90 = Bar:FindFirstChild("MagicHealth");
    else
        v90 = Bar;
    end;

    if Bar then
        for _, child in pairs(Bar:GetChildren()) do
            if child.Name == "ChoiceUI" then
                child:Destroy();
            end;
        end;
    end;

    if v90 and v90:FindFirstChild("QTE") then
        u64(v90, true);
    end;

    u11 = nil;
end;

function u10.StrengthStart(u92) -- Line: 640
    -- upvalues: LocalPlayer (copy), u91 (copy), u30 (copy), u3 (copy), u26 (copy), ContextActionService (copy), u13 (ref), RunService (copy), u12 (ref), u11 (ref), TweenService (copy), u10 (copy)
    local Character = LocalPlayer.Character;
    local u93;

    if Character then
        u93 = Character:FindFirstChild("HumanoidRootPart");
    else
        u93 = Character;
    end;

    local u94;

    if Character then
        u94 = Character:FindFirstChildOfClass("Humanoid");
    else
        u94 = Character;
    end;

    local Bind = u92.Bind;

    if not (u93 and (u94 and (Bind and Bind.Parent))) then
        return;
    end;

    u91(u93);
    u30(Character);
    Character:SetAttribute("Threw", nil);
    local v95 = Character:FindFirstChild("100T Hammer");

    if v95 then
        for _, descendant in pairs(v95:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = 0;
            end;
        end;
    end;

    for _, v in pairs(u3.Anims) do
        u26(Character, v);
    end;

    local u96 = u26(Character, u3.Anims.Walk);
    local u97 = u26(Character, u3.Anims.Hold);

    if u96 then
        u96.Looped = true;
        u96.Priority = Enum.AnimationPriority.Action;
        u96:Play(0.2);
    end;

    local u98 = u92.Model and u92.Model:FindFirstChild("PumpkinFX");

    if u98 then
        require(u98).Watch(u92.Model, 60);
    end;

    ContextActionService:BindActionAtPriority("StrengthLock", function() -- Line: 675
        return Enum.ContextActionResult.Sink;
    end, false, 3000, Enum.PlayerActions.CharacterForward, Enum.PlayerActions.CharacterBackward, Enum.PlayerActions.CharacterLeft, Enum.PlayerActions.CharacterRight, Enum.PlayerActions.CharacterJump, Enum.KeyCode.Thumbstick1);
    u94:SetStateEnabled(Enum.HumanoidStateType.Jumping, false);
    u94.AutoRotate = false;

    if shared.SetCore then
        shared.SetCore(false, nil, true);
    else
        pcall(game.StarterGui.SetCoreGuiEnabled, game.StarterGui, Enum.CoreGuiType.Backpack, false);
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local u99 = u92.Look:Cross(Vector3.new(0, 1, 0));

    local function _(p100) -- Line: 684
        -- upvalues: u92 (copy), u99 (copy)
        return u92.Stand + u99 * p100.X + Vector3.new(0, 1, 0) * p100.Y + u92.Look * p100.Z;
    end;

    local u101 = u92.Model and u92.Model:FindFirstChild("Track");

    if u101 then
        u101 = u101:FindFirstChild("Puck");
    end;

    if u101 then
        u101 = u101.PrimaryPart;
    end;

    local u102;

    if u101 then
        u102 = u101.Position.Y;
    else
        u102 = u101;
    end;

    local u103 = 0;
    local u104 = 0;
    local u105 = 0;
    local CFrame2 = workspace_CurrentCamera.CFrame;
    local os_clock_ret = os.clock();
    shared.draggingBar = true;
    local u106 = "StrengthCam" .. math.random(1, 1000000000);
    local u107 = false;
    local u108 = false;
    (function() -- Line: 699
        -- upvalues: u107 (ref), u108 (ref), u3 (ref), CFrame2 (ref), workspace_CurrentCamera (copy), os_clock_ret (ref), u13 (ref), u106 (copy), RunService (ref), u101 (copy), u102 (copy), u12 (ref), u103 (ref), Bind (copy), u105 (ref), u11 (ref), u104 (ref), u92 (copy), u99 (copy), TweenService (ref)
        if u107 or (u108 or not u3.Cam.On) then
            return;
        end;

        u107 = true;
        CFrame2 = workspace_CurrentCamera.CFrame;
        os_clock_ret = os.clock();
        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
        u13 = u106;
        RunService:BindToRenderStep(u106, Enum.RenderPriority.Camera.Value + 1, function(p109) -- Line: 708
            -- upvalues: u101 (ref), u102 (ref), u12 (ref), u3 (ref), u103 (ref), Bind (ref), u105 (ref), u11 (ref), u104 (ref), u92 (ref), u99 (ref), os_clock_ret (ref), TweenService (ref), workspace_CurrentCamera (ref), CFrame2 (ref)
            if u101 and u101.Parent then
                local math_max_ret = math.max(u101.Position.Y - u102, 0);

                if u12 and os.clock() - u12 < u3.Cam.PreTime then
                    math_max_ret = math.max(math_max_ret, u3.Cam.Pre);
                end;

                u103 = u103 + (math_max_ret - u103) * 0.06;
            end;

            local FollowPos = u3.Cam.FollowPos;
            local FollowLook = u3.Cam.FollowLook;
            local v110;

            if Bind:GetAttribute("PerfectCam") then
                FollowPos = u3.Cam.PerfectPos;
                FollowLook = u3.Cam.PerfectLook;
                v110 = u3.Cam.PerfectBack;
            else
                v110 = 0;
            end;

            u105 = u105 + (v110 - u105) * 0.04;
            u104 = u104 + (((not u11 or os.clock() - u11 > u3.Cam.LiftTime) and 0 or u3.Cam.Lift) - u104) * 0.04;
            local Pos = u3.Cam.Pos;
            local v111 = u92.Stand + u99 * Pos.X + Vector3.new(0, 1, 0) * Pos.Y + u92.Look * Pos.Z + Vector3.new(0, 1, 0) * (u103 * FollowPos + u104);
            local Look = u3.Cam.Look;
            local v112 = u92.Stand + u99 * Look.X + Vector3.new(0, 1, 0) * Look.Y + u92.Look * Look.Z + Vector3.new(0, 1, 0) * (u103 * FollowLook + u104 * 1.15);
            local CFrame_lookAt_ret = CFrame.lookAt(v111 - (v112 - v111).Unit * u105, v112);
            local v113 = (os.clock() - os_clock_ret) / u3.Cam.In;
            local Value = TweenService:GetValue(math.clamp(v113, 0, 1), Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
            local v114 = shared.shakes or { 0, 0, 0 };
            workspace_CurrentCamera.CFrame = CFrame2:Lerp(CFrame_lookAt_ret, Value) * CFrame.new(v114[1] * 0.6, v114[2] * 0.6, v114[3] * 0.6);
        end);
    end)();

    local function u115() -- Line: 740
        -- upvalues: u108 (ref), u107 (ref), RunService (ref), u106 (copy), u13 (ref), workspace_CurrentCamera (copy), u94 (copy), u11 (ref), u3 (ref)
        if u108 then
            return;
        end;

        u108 = true;

        if not u107 then
            return;
        end;

        RunService:UnbindFromRenderStep(u106);

        if u13 == u106 then
            u13 = nil;
        end;

        local CFrame3 = workspace_CurrentCamera.CFrame;
        workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
        workspace_CurrentCamera.CameraSubject = u94;
        workspace_CurrentCamera.CFrame = CFrame3;
        u11 = nil;

        if shared.smoothout then
            shared.smoothout(CFrame3, u3.Cam.Out);
        end;
    end;

    u10.camExit = u115;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { Character };
    local u116 = u94.RigType ~= Enum.HumanoidRigType.R15 and 3 or u94.HipHeight + u93.Size.Y / 2;

    local function _(p117) -- Line: 770
        -- upvalues: RaycastParams_new_ret (copy)
        local v118 = workspace:Raycast(Vector3.new(p117.X, p117.Y + 20, p117.Z), Vector3.new(0, -60, 0), RaycastParams_new_ret);

        if v118 then
            return v118.Position.Y;
        end;

        return p117.Y;
    end;

    local function _(p119) -- Line: 777
        return Vector3.new(p119.X, 0, p119.Z);
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "StrengthAlign";
    Attachment.Parent = u93;
    local AlignPosition = Instance.new("AlignPosition");
    AlignPosition.Name = "StrengthAlign";
    AlignPosition.Mode = Enum.PositionAlignmentMode.OneAttachment;
    AlignPosition.Attachment0 = Attachment;
    AlignPosition.MaxForce = 10000000;
    AlignPosition.MaxVelocity = 18;
    AlignPosition.Responsiveness = 40;
    AlignPosition.Position = u93.Position;
    AlignPosition.Parent = u93;
    local AlignOrientation = Instance.new("AlignOrientation");
    AlignOrientation.Name = "StrengthAlign";
    AlignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment;
    AlignOrientation.Attachment0 = Attachment;
    AlignOrientation.MaxTorque = 10000000;
    AlignOrientation.Responsiveness = 25;
    AlignOrientation.CFrame = u93.CFrame.Rotation;
    AlignOrientation.Parent = u93;
    local u120 = {};
    local Position = u93.Position;
    local Vector3_new_ret = Vector3.new(Position.X, 0, Position.Z);
    local Stand = u92.Stand;
    u120[1], u120[2] = Vector3_new_ret, Vector3.new(Stand.X, 0, Stand.Z);

    if u92.Stairs then
        local v121 = workspace:Raycast(u93.Position, Vector3.new(0, -(u116 + 3), 0), RaycastParams_new_ret);

        if not (v121 and (u92.Model and v121.Instance:IsDescendantOf(u92.Model))) then
            u120 = {};
            local Position2 = u93.Position;
            local Vector3_new_ret2 = Vector3.new(Position2.X, 0, Position2.Z);
            local Stairs = u92.Stairs;
            local Vector3_new_ret3 = Vector3.new(Stairs.X, 0, Stairs.Z);
            local Stand2 = u92.Stand;
            u120[1], u120[2], u120[3] = Vector3_new_ret2, Vector3_new_ret3, Vector3.new(Stand2.X, 0, Stand2.Z);
        end;
    end;

    local u122 = {};
    local u123 = 0;

    for i = 1, #u120 - 1 do
        u122[i] = (u120[i + 1] - u120[i]).Magnitude;
        u123 = u123 + u122[i];
        local _ = i;
    end;

    local u124 = nil;
    local u125 = nil;
    local u126 = nil;
    local u127 = 0;

    local function u128() -- Line: 817
        -- upvalues: u125 (ref), u124 (ref), Attachment (copy), AlignPosition (copy), AlignOrientation (copy), ContextActionService (ref), u94 (copy), u115 (copy), Character (copy), u30 (ref), u98 (copy), u92 (copy)
        if u125 then
            return;
        end;

        u125 = true;
        u124:Disconnect();
        Attachment:Destroy();
        AlignPosition:Destroy();
        AlignOrientation:Destroy();
        ContextActionService:UnbindAction("StrengthLock");

        if u94.Parent then
            u94.AutoRotate = true;
            u94:SetStateEnabled(Enum.HumanoidStateType.Jumping, true);
        end;

        u115();

        if shared.SetCore then
            shared.SetCore(true, nil, true);
        else
            pcall(game.StarterGui.SetCoreGuiEnabled, game.StarterGui, Enum.CoreGuiType.Backpack, true);
        end;

        shared.draggingBar = false;
        local Communicate = Character:FindFirstChild("Communicate");

        if Communicate then
            Communicate:FireServer({
                Goal = "StrengthDone"
            });
        end;

        u30(Character);

        if u98 then
            require(u98).Watch(u92.Model, 1);
        end;
    end;

    u10.release = u128;
    u124 = RunService.RenderStepped:Connect(function(p129) -- Line: 846
        -- upvalues: Bind (copy), u93 (copy), u94 (copy), u128 (copy), u126 (ref), u127 (ref), u123 (ref), u122 (copy), u120 (ref), AlignPosition (copy), RaycastParams_new_ret (copy), u116 (ref), u92 (copy), AlignOrientation (copy), Character (copy), u125 (ref), TweenService (ref), ContextActionService (ref), Attachment (copy), u96 (copy), u97 (copy), u10 (ref)
        if not (Bind.Parent and (u93.Parent and u94.Health > 0)) then
            u128();

            return;
        end;

        if u126 then
            return;
        end;

        u127 = math.min(u127 + p129 * 14, u123);
        local v130 = u127;
        local v131 = 1;

        while v131 < #u122 and u122[v131] < v130 do
            v130 = v130 - u122[v131];
            v131 = v131 + 1;
        end;

        local v132 = u120[v131 + 1] - u120[v131];
        local v133 = u120[v131];

        if u122[v131] > 0 then
            v133 = v133 + v132 / u122[v131] * v130;
        end;

        local X = v133.X;
        local v134 = v133 + Vector3.new(0, u93.Position.Y, 0);
        local v135 = workspace:Raycast(Vector3.new(v134.X, v134.Y + 20, v134.Z), Vector3.new(0, -60, 0), RaycastParams_new_ret);
        local v136;

        if v135 then
            v136 = v135.Position.Y;
        else
            v136 = v134.Y;
        end;

        AlignPosition.Position = Vector3.new(X, v136 + u116, v133.Z);
        local Look = u92.Look;

        if u127 < u123 and v132.Magnitude >= 0.1 then
            Look = v132.Unit;
        end;

        AlignOrientation.CFrame = CFrame.lookAt(Vector3.new(0, 0, 0), Look);

        if u123 <= u127 and not u126 then
            local Position2 = u93.Position;

            if (Vector3.new(Position2.X, 0, Position2.Z) - u120[#u120]).Magnitude < 0.4 then
                u126 = true;
                local Communicate = Character:FindFirstChild("Communicate");

                if Communicate then
                    Communicate:FireServer({
                        Goal = "StrengthArrive"
                    });
                end;

                task.spawn(function() -- Line: 880
                    -- upvalues: Bind (ref), u125 (ref), Character (ref), u93 (ref), u92 (ref), TweenService (ref), ContextActionService (ref), Attachment (ref), AlignPosition (ref), AlignOrientation (ref), u94 (ref)
                    while Bind.Parent and not u125 do
                        local Freeze = Character:FindFirstChild("Freeze");

                        if Freeze and Freeze:GetAttribute("Strength") then
                            break;
                        end;

                        task.wait();
                    end;

                    if u125 then
                        return;
                    end;

                    local os_clock_ret2 = os.clock();

                    while not (u125 or (not Bind.Parent or os.clock() - os_clock_ret2 >= 1)) do
                        local Position3 = u93.Position;
                        local Vector3_new_ret2 = Vector3.new(Position3.X, 0, Position3.Z);
                        local Stand2 = u92.Stand;
                        local v137 = Vector3_new_ret2 - Vector3.new(Stand2.X, 0, Stand2.Z);

                        if u93.CFrame.LookVector:Dot(u92.Look) > 0.9995 and v137.Magnitude < 0.05 then
                            break;
                        end;

                        task.wait();
                    end;

                    if u125 then
                        return;
                    end;

                    local Vector3_new_ret2 = Vector3.new(u92.Stand.X, u93.Position.Y, u92.Stand.Z);
                    local CFrame_lookAt_ret = CFrame.lookAt(Vector3_new_ret2, Vector3_new_ret2 + u92.Look);

                    if (u93.Position - Vector3_new_ret2).Magnitude > 0.05 or u93.CFrame.LookVector:Dot(u92.Look) < 0.9995 then
                        local v138 = TweenService:Create(u93, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            CFrame = CFrame_lookAt_ret
                        });
                        v138:Play();
                        v138.Completed:Wait();
                    end;

                    if u125 then
                        return;
                    end;

                    u93.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                    u93.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                    ContextActionService:UnbindAction("StrengthLock");
                    Attachment:Destroy();
                    AlignPosition:Destroy();
                    AlignOrientation:Destroy();

                    if u94.Parent then
                        u94:SetStateEnabled(Enum.HumanoidStateType.Jumping, true);
                    end;
                end);

                if u96 then
                    u96:Stop(0.25);
                end;

                if u97 then
                    u97.Looped = true;
                    u97.Priority = Enum.AnimationPriority.Action;
                    u97:Play(0.25);
                end;

                task.spawn(u10.StrengthQTE, {
                    Attempt = 1,
                    Bind = Bind,
                    Model = u92.Model
                });
            end;
        end;
    end);
end;

function u10.StrengthQTE(u139) -- Line: 939
    -- upvalues: LocalPlayer (copy), Assets (copy), u71 (copy), TweenService (copy), u3 (copy), u60 (copy), u57 (copy), Debris (copy), u10 (copy), u26 (copy), u28 (copy), u12 (ref), UserInputService (copy), RunService (copy)
    local Character = LocalPlayer.Character;
    local Bind = u139.Bind;
    local Bar = LocalPlayer.PlayerGui:FindFirstChild("Bar");
    local u140;

    if Bar then
        u140 = Bar:FindFirstChild("MagicHealth");
    else
        u140 = Bar;
    end;

    if not (Character and (Bind and (Bind.Parent and u140))) then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Bar2 = Assets.Bar;
    local Offset = (u140:GetAttribute("OgSize") or u140.Size).X.Offset;
    local u141 = Offset * 0.017;
    local u142 = Offset - u141 - Bar2:GetAttribute("Side") * 2;

    local function _(p143) -- Line: 952
        -- upvalues: u141 (copy), Bar2 (copy), u142 (copy)
        return u141 / 2 + Bar2:GetAttribute("Side") + p143 * u142;
    end;

    local u144, v145 = u71(u140, Bind);

    if u140.Size.X.Offset < Offset - 1 then
        local os_clock_ret = os.clock();

        while Bar and (Bar:FindFirstChild("ChoiceUI") and os.clock() - os_clock_ret < 0.069) do
            task.wait();
        end;

        local Attribute = u140:GetAttribute("OgSize");
        TweenService:Create(u140, TweenInfo.new(0.207, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(Attribute.X.Scale, Attribute.X.Offset, Attribute.Y.Scale, Bar2:GetAttribute("Height"))
        }):Play();
        task.wait(0.207);

        if not Bind.Parent then
            return;
        end;
    end;

    local u146 = u139.Attempt or 1;
    local v147 = u3.Harder[u146] or 1;
    local u148 = u3.Styles[math.random(#u3.Styles)];
    local Speed = u148.Speed;
    local Target = u148.Target;
    local Perfect = u3.Perfect;

    if math.random() < u3.Spicy then
        Speed = Speed * 1.12;
        Target = Target * 1.3;
        Perfect = Perfect * 0.85;
    end;

    local u149 = u3.rnd(u3.Speed) * v147 * Speed;
    local u150 = u3.rnd(u3.Target) * v147 * Target;
    local u151 = u3.rnd({ 1.4, 2.6 });
    local u152 = math.random() * 6;
    local u153 = u3.Miss + u3.Good / 2 + 0.02;
    local u154 = u153 + math.random() * (1 - u153 * 2);
    local u155 = math.random() < 0.5 and -1 or 1;
    local u156 = u3.rnd(u3.FlipTime);
    local u157 = Bar2.Inner:Clone();
    local v158 = u3.Miss * u142;
    local v159 = u3.Good * u142;
    local math_max_ret = math.max(Perfect * u142, 4);
    u157.MissL.Size = UDim2.new(0, v158, 1, 0);
    local v160 = u3.Miss / 2;
    u157.MissL.Position = UDim2.fromOffset(u141 / 2 + Bar2:GetAttribute("Side") + v160 * u142, 0);
    u157.MissR.Size = UDim2.new(0, v158, 1, 0);
    local v161 = 1 - u3.Miss / 2;
    u157.MissR.Position = UDim2.fromOffset(u141 / 2 + Bar2:GetAttribute("Side") + v161 * u142, 0);
    u157.Good.Size = UDim2.new(0, v159, 1, 0);
    u157.Perfect.Size = UDim2.new(0, math_max_ret, 1, 0);

    if u139.Streak and u139.Streak > 0 then
        u157.Swing.Text = "SWING " .. u146 .. "/3 - PERFECT x" .. u139.Streak;
    else
        u157.Swing.Text = "SWING " .. u146 .. "/3";
    end;

    u157.Parent = u144;
    u60(u157, 0.3);
    local Good = u157.Good;
    local Perfect2 = u157.Perfect;
    local Edge = u157.Edge;
    local Needle = u157.Needle;
    local u162 = 0;
    local u163 = 0;
    local u164 = math.random() * 2;
    local u165 = nil;
    local u166 = nil;
    local u167 = nil;

    local function u168() -- Line: 1015
        -- upvalues: u166 (ref), u167 (ref), u57 (ref), u157 (copy), Debris (ref), u144 (copy), Bind (copy), TweenService (ref), u140 (copy)
        u166:Disconnect();
        u167:Disconnect();
        u57(u157, 0.25, 1);
        Debris:AddItem(u157, 0.3);

        if u144.Parent and Bind.Parent then
            TweenService:Create(u140, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = u144:GetAttribute("Base")
            }):Play();

            if u140.Size.X.Offset > 2 then
                TweenService:Create(u140, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Rotation = 0
                }):Play();
            end;
        end;
    end;

    local function u190() -- Line: 1028
        -- upvalues: u165 (ref), u3 (ref), u163 (ref), u154 (ref), Perfect (ref), Bind (copy), u146 (copy), Character (copy), u10 (ref), u139 (copy), LocalPlayer (ref), u26 (ref), u28 (ref), TweenService (ref), u12 (ref), u140 (copy), Bar2 (copy), u141 (copy), u142 (copy), Needle (copy), u157 (copy), Debris (ref), Perfect2 (copy), Good (copy), workspace_CurrentCamera (copy), u168 (copy)
        if u165 then
            return;
        end;

        u165 = true;
        local u169 = u3.tier(u163, u154, Perfect);
        local v170 = u3.Pow[u169];
        local u171 = v170[1] + math.random() * (v170[2] - v170[1]);

        if u169 == "Good" then
            local v172 = (math.abs(u163 - u154) - Perfect / 2) / ((u3.Good - Perfect) / 2);
            local v173 = 1 - math.clamp(v172, 0, 1);
            local v174 = v170[1] + (v170[2] - v170[1]) * v173 + (math.random() * 2 - 1) * 0.02;
            u171 = math.clamp(v174, v170[1], v170[2]);
        end;

        Bind:GetAttribute("CBank");
        local v175 = Bind:GetAttribute("CStreak") or 0;
        local u176 = u169 == "Miss" and true or u146 >= 3;

        if u169 == "Perfect" then
            v175 = v175 + 1;
        end;

        Bind:SetAttribute("CStreak", v175);

        if not u176 then
            Bind:SetAttribute("CBank", u169);
        end;

        Bind:SetAttribute("PerfectCam", nil);
        local u177 = false;

        local function u178() -- Line: 1053
            -- upvalues: u177 (ref), Bind (ref), u169 (copy), Character (ref), u146 (ref), u171 (ref), u10 (ref), u139 (ref), LocalPlayer (ref), u176 (copy)
            if u177 or not Bind.Parent then
                return;
            end;

            u177 = true;

            if u169 == "Perfect" then
                Bind:SetAttribute("PerfectCam", true);
            end;

            Character.Communicate:FireServer({
                Goal = "StrengthPress",
                Attempt = u146,
                Tier = u169,
                Pow = u171
            });
            task.spawn(u10.StrengthHit, {
                Model = u139.Model,
                Pow = u171,
                Tier = u169,
                Player = LocalPlayer,
                Final = u176
            });
        end;

        local u179 = u26(Character, u3.Anims[u169]);

        if u179 then
            task.spawn(function() -- Line: 1077
                -- upvalues: u179 (copy), u178 (copy), u26 (ref), Character (ref), u3 (ref), u28 (ref), u139 (ref), TweenService (ref), u169 (copy), Bind (ref), u12 (ref), u140 (ref), Bar2 (ref), u176 (copy), u10 (ref)
                local os_clock_ret = os.clock();

                while u179.Length <= 0 and os.clock() - os_clock_ret < 1.5 do
                    task.wait();
                end;

                if u179.Length <= 0 then
                    u178();

                    return;
                end;

                u179.Looped = false;
                local u180 = u26(Character, u3.Anims.Hold);
                u28(Character);
                u179.Priority = Enum.AnimationPriority.Action4;
                local u181 = nil;
                u181 = u179:GetMarkerReachedSignal("smash"):Connect(function() -- Line: 1090
                    -- upvalues: u181 (ref), u178 (ref)
                    u181:Disconnect();
                    u178();
                end);
                u179:Play(0, 1);
                local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");
                local _, v182, v183 = u3.points(u139.Model);
                local u184;

                if HumanoidRootPart then
                    u184 = CFrame.lookAt(Vector3.new(v182.X, HumanoidRootPart.Position.Y, v182.Z), Vector3.new(v182.X, HumanoidRootPart.Position.Y, v182.Z) + v183);
                    TweenService:Create(HumanoidRootPart, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        CFrame = u184 + v183 * u3.Lunge
                    }):Play();
                else
                    u184 = nil;
                end;

                local v185 = u3.SmashAt[u169] or 1;

                if u169 ~= "Perfect" then
                    u179:AdjustSpeed(u3.SwingSpeed);
                    v185 = v185 / u3.SwingSpeed;
                end;

                task.delay(math.max(v185 - u3.Cam.PreLead, 0), function() -- Line: 1107
                    -- upvalues: Bind (ref), u12 (ref)
                    if Bind.Parent then
                        u12 = os.clock();
                    end;
                end);

                if u169 == "Perfect" then
                    task.delay(math.max(v185 - 0.35, 0), function() -- Line: 1113
                        -- upvalues: Bind (ref)
                        if Bind.Parent then
                            Bind:SetAttribute("PerfectCam", true);
                        end;
                    end);
                end;

                task.delay(math.max(v185 - 0.2, 0), function() -- Line: 1119
                    -- upvalues: u140 (ref), Bind (ref), TweenService (ref), Bar2 (ref)
                    local Attribute = u140:GetAttribute("OgSize");

                    if Attribute and Bind.Parent then
                        TweenService:Create(u140, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Rotation = 0,
                            Size = UDim2.new(0, 0, Attribute.Y.Scale, Bar2:GetAttribute("Height"))
                        }):Play();
                    end;
                end);
                u179.Stopped:Once(function() -- Line: 1125
                    -- upvalues: u181 (ref), Bind (ref), HumanoidRootPart (copy), u184 (ref), TweenService (ref), u178 (ref), u176 (ref), u10 (ref), Character (ref), u180 (copy)
                    if u181.Connected then
                        u181:Disconnect();
                    end;

                    if not Bind.Parent then
                        return;
                    end;

                    if HumanoidRootPart and (u184 and HumanoidRootPart.Parent) then
                        TweenService:Create(HumanoidRootPart, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            CFrame = u184
                        }):Play();
                    end;

                    u178();

                    if u176 then
                        u10.throw(Character);

                        return;
                    end;

                    if Bind.Parent and u180 then
                        u180.Priority = Enum.AnimationPriority.Action;
                        u180:Play(0.15, 1);
                    end;
                end);
                task.delay(4, function() -- Line: 1143
                    -- upvalues: u181 (ref), u178 (ref)
                    if u181.Connected then
                        u181:Disconnect();
                    end;

                    u178();
                end);
            end);
        else
            u178();
        end;

        local v186 = u141 / 2 + Bar2:GetAttribute("Side") + u163 * u142;

        for i = -1, 1, 2 do
            local v187 = Needle:Clone();
            v187.Position = UDim2.fromOffset(v186, 0);
            v187.ZIndex = 17;

            for _, child in pairs(v187:GetChildren()) do
                child.ZIndex = 17;
                child.BackgroundTransparency = 0.1;
                TweenService:Create(child, TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    BackgroundTransparency = 1
                }):Play();
            end;

            v187.Parent = u157;
            TweenService:Create(v187, TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = UDim2.fromOffset(v186 + i * 12, 0)
            }):Play();
            Debris:AddItem(v187, 0.35);
        end;

        local v188 = nil;

        if u169 == "Perfect" then
            v188 = Perfect2;
        elseif u169 == "Good" then
            v188 = Good;
        end;

        if v188 then
            for _, child in pairs(v188:GetChildren()) do
                local BackgroundColor3 = child.BackgroundColor3;
                child.BackgroundColor3 = BackgroundColor3:Lerp(Color3.new(1, 1, 1), 0.75);
                TweenService:Create(child, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    BackgroundColor3 = BackgroundColor3
                }):Play();
            end;
        end;

        if u169 == "Perfect" and u3.Cam.On then
            local FieldOfView = workspace_CurrentCamera.FieldOfView;
            local v189 = TweenService:Create(workspace_CurrentCamera, TweenInfo.new(0.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                FieldOfView = FieldOfView - 7
            });
            v189:Play();
            v189.Completed:Once(function() -- Line: 1188
                -- upvalues: TweenService (ref), workspace_CurrentCamera (ref), FieldOfView (copy)
                TweenService:Create(workspace_CurrentCamera, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    FieldOfView = FieldOfView
                }):Play();
            end);
        end;

        task.delay(0.45, u168);
    end;

    u167 = UserInputService.InputBegan:Connect(function(p191) -- Line: 1195
        -- upvalues: u190 (copy)
        local KeyCode = p191.KeyCode;
        local UserInputType = p191.UserInputType;

        if KeyCode == Enum.KeyCode.Space or (KeyCode == Enum.KeyCode.ButtonA or KeyCode == Enum.KeyCode.ButtonR2) then
            u190();

            return;
        end;

        if UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch then
            u190();
        end;
    end);
    local u192 = v145 and 0.55 or 0;
    u166 = RunService.RenderStepped:Connect(function(p193) -- Line: 1209
        -- upvalues: u165 (ref), Bind (copy), u168 (copy), u162 (ref), u3 (ref), u148 (copy), u151 (copy), u152 (copy), u164 (ref), u149 (copy), u163 (ref), u156 (ref), u155 (ref), u154 (ref), u150 (copy), u153 (copy), u141 (copy), Bar2 (copy), u142 (copy), Good (copy), Perfect2 (copy), Needle (copy), Edge (copy), Perfect (ref), u190 (copy), u192 (ref), u140 (copy), u144 (copy)
        if u165 then
            return;
        end;

        if not Bind.Parent then
            u165 = true;
            u168();

            return;
        end;

        u162 = u162 + p193;
        local math_clamp_ret = math.clamp((u162 - u3.RampAt) / 0.5, 0, 1);
        local v194 = 1 + (u3.RampMul - 1) * math_clamp_ret;

        if u148.Wave then
            v194 = v194 * (1 + u148.Wave * math.sin(u162 * u151 + u152));
        end;

        if u148.Rush then
            v194 = v194 * (u148.Rush[1] + (u148.Rush[2] - u148.Rush[1]) * math.min(u162 / u3.MaxTime, 1));
        end;

        u164 = u164 + u149 * v194 * p193;
        u163 = (1 - math.cos(3.141592653589793 * u164)) / 2;
        u156 = u156 - p193;

        if u156 <= 0 then
            u155 = -u155;
            u156 = u3.rnd(u3.FlipTime);
        end;

        u154 = u154 + u155 * u150 * p193;

        if u154 < u153 then
            u154 = u153;
            u155 = 1;
        elseif u154 > 1 - u153 then
            u154 = 1 - u153;
            u155 = -1;
        end;

        local UDim2_fromOffset_ret = UDim2.fromOffset(u141 / 2 + Bar2:GetAttribute("Side") + u154 * u142, 0);
        Good.Position = UDim2_fromOffset_ret;
        Perfect2.Position = UDim2_fromOffset_ret;

        for _, child in pairs(Perfect2:GetChildren()) do
            local math_sin_ret = math.sin(u162 * 5);
            child.BackgroundTransparency = math.abs(math_sin_ret) * 0.25;
        end;

        local UDim2_fromOffset_ret2 = UDim2.fromOffset(u141 / 2 + Bar2:GetAttribute("Side") + u163 * u142, 0);
        Needle.Position = UDim2_fromOffset_ret2;
        Edge.Position = UDim2_fromOffset_ret2;

        if u162 >= u3.MaxTime and u3.tier(u163, u154, Perfect) == "Miss" then
            u190();

            return;
        end;

        if u192 < u162 then
            local math_min_ret = math.min((u162 - u192) / 0.35, 1);
            local v195 = math_clamp_ret * 1.5;
            u140.Position = u144:GetAttribute("Base") + UDim2.fromOffset((math.random() * 2 - 1) * v195, (math.random() * 2 - 1) * v195);
            u140.Rotation = math.sin(3.141592653589793 * u164) * 0.6 * math_min_ret;
        end;
    end);
end;

function u10.StrengthChoice(u196) -- Line: 1270
    -- upvalues: LocalPlayer (copy), Assets (copy), TweenService (copy), Debris (copy), u10 (copy), UserInputService (copy), RunService (copy), u3 (copy)
    local Character = LocalPlayer.Character;
    local Bind = u196.Bind;
    local Bar = LocalPlayer.PlayerGui:FindFirstChild("Bar");
    local u197;

    if Bar then
        u197 = Bar:FindFirstChild("MagicHealth");
    else
        u197 = Bar;
    end;

    if not (Character and (Bind and (Bind.Parent and Bar))) then
        return;
    end;

    local v198 = Bar:FindFirstChild("Choice") or Assets:FindFirstChild("Choice");
    local v199 = v198.Position - UDim2.fromOffset(0, Assets.Bar:GetAttribute("Raise") or 0);
    local Scale = v198.UIScale.Scale;
    local v200;

    if u197 then
        v200 = u197:FindFirstChild("QTE");
    else
        v200 = u197;
    end;

    local u201;

    if u197 then
        u201 = u197:GetAttribute("OgSize");
    else
        u201 = u197;
    end;

    local Attribute = Assets.Bar:GetAttribute("Height");

    if v200 and u201 then
        local Attribute2 = v200:GetAttribute("Base");

        if Attribute2 then
            v199 = UDim2.new(v199.X.Scale, v199.X.Offset, Attribute2.Y.Scale, Attribute2.Y.Offset);
        end;

        if u197.Size.X.Offset > 2 then
            TweenService:Create(u197, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Rotation = 0,
                Size = UDim2.new(0, 0, u201.Y.Scale, Attribute)
            }):Play();
            task.wait(0.2);

            if not Bind.Parent then
                return;
            end;
        end;
    end;

    local function u202() -- Line: 1298
        -- upvalues: u197 (copy), u201 (copy), Bind (copy), TweenService (ref), Attribute (copy)
        if u197 and (u201 and Bind.Parent) then
            TweenService:Create(u197, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.new(u201.X.Scale, u201.X.Offset, u201.Y.Scale, Attribute)
            }):Play();
        end;
    end;

    local u203 = v198:Clone();
    u203.Name = "ChoiceUI";
    u203.Visible = true;
    local cashout = u203.cashout;
    local swingagain = u203.swingagain;
    local UIScale = u203.UIScale;
    local realfiller = u203.barback.realfiller;
    cashout.Text = "CASH OUT (" .. tostring(u196.Candy or 0) .. ")";
    local string_upper_ret = string.upper(u196.Bank or "GOOD");

    if u196.Streak and u196.Streak > 0 then
        string_upper_ret = "PERFECT x" .. u196.Streak;
    end;

    u203.Title.Text = "SWING " .. u196.Attempt .. "/3 BANKED: " .. string_upper_ret;
    u203.Position = v199;
    UIScale.Scale = 0;
    u203.Parent = Bar;
    TweenService:Create(UIScale, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = Scale
    }):Play();
    local u204 = nil;
    local u205 = nil;
    local u206 = nil;
    local u207 = nil;
    local u208 = nil;

    local function u209() -- Line: 1323
        -- upvalues: u205 (ref), u206 (ref), u207 (ref), u208 (ref), TweenService (ref), UIScale (copy), Debris (ref), u203 (copy)
        u205:Disconnect();
        u206:Disconnect();
        u207:Disconnect();
        u208:Disconnect();
        TweenService:Create(UIScale, TweenInfo.new(0.115, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Scale = 0
        }):Play();
        Debris:AddItem(u203, 0.115);
    end;

    local function u212(p210) -- Line: 1332
        -- upvalues: u204 (ref), Character (copy), u196 (copy), cashout (copy), swingagain (copy), u10 (ref), TweenService (ref), u209 (copy), u202 (copy)
        if u204 then
            return;
        end;

        u204 = true;
        Character.Communicate:FireServer({
            Goal = "StrengthChoice",
            Attempt = u196.Attempt,
            Choice = p210
        });
        local v211 = cashout;

        if p210 == "Swing" then
            v211 = swingagain;
        else
            if u10.camExit then
                u10.camExit();
            end;

            u10.throw(Character);
        end;

        TweenService:Create(v211.UIScale, TweenInfo.new(0.046, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Scale = 1.1
        }):Play();
        task.delay(0.046, u209);

        if p210 ~= "Swing" then
            task.delay(0.28, u202);
        end;
    end;

    u207 = cashout.Activated:Connect(function() -- Line: 1359
        -- upvalues: u212 (copy)
        u212("Cash");
    end);
    u208 = swingagain.Activated:Connect(function() -- Line: 1362
        -- upvalues: u212 (copy)
        u212("Swing");
    end);
    u206 = UserInputService.InputBegan:Connect(function(p213) -- Line: 1365
        -- upvalues: u212 (copy)
        if p213.KeyCode == Enum.KeyCode.Q or p213.KeyCode == Enum.KeyCode.ButtonX then
            u212("Cash");

            return;
        end;

        if p213.KeyCode == Enum.KeyCode.E or p213.KeyCode == Enum.KeyCode.ButtonY then
            u212("Swing");
        end;
    end);
    local os_clock_ret = os.clock();
    u205 = RunService.RenderStepped:Connect(function() -- Line: 1374
        -- upvalues: u204 (ref), Bind (copy), u209 (copy), os_clock_ret (copy), u3 (ref), realfiller (copy), u212 (copy)
        if u204 then
            return;
        end;

        if not Bind.Parent then
            u204 = true;
            u209();

            return;
        end;

        local v214 = 1 - (os.clock() - os_clock_ret) / u3.ChoiceTime;
        local math_clamp_ret = math.clamp(v214, 0, 1);
        realfiller.Size = UDim2.new(math_clamp_ret, 0, 1, 0);

        if math_clamp_ret <= 0 then
            u212("Cash");
        end;
    end);
end;

function u10.StrengthHit(u215) -- Line: 1392
    -- upvalues: u16 (copy), u88 (copy), Assets (copy), u15 (copy), u3 (copy), LocalPlayer (copy), u11 (ref), u10 (copy), u53 (copy), Debris (copy), u17 (copy)
    local Model = u215.Model;
    local v216;

    if Model then
        v216 = Model:FindFirstChild("HitFX");
    else
        v216 = Model;
    end;

    local u217;

    if Model then
        u217 = Model:FindFirstChild("Cylinder.017");
    else
        u217 = Model;
    end;

    if not (v216 and u217) then
        return;
    end;

    local v218 = u16[u215.Tier];
    local BoundingBox, v219 = Model:GetBoundingBox();
    local Vector3_new_ret = Vector3.new(u217.Position.X, BoundingBox.Position.Y - v219.Y / 2 + v219.Y * 0.3, u217.Position.Z);
    u88(Assets.Final, Vector3_new_ret, "<font color=\"#" .. u15[u215.Tier]:ToHex() .. "\">" .. v218[1] .. "</font>", 1, 15, 0.6, v218[3], 0.2);
    local u220 = u3.Candy[u215.Tier] or 0;
    local u221 = u3.FX[u215.Tier] or "Regular";
    local PumpkinFX = Model:FindFirstChild("PumpkinFX");

    local function _() -- Line: 1409
        -- upvalues: PumpkinFX (copy), Model (copy), u221 (copy)
        if PumpkinFX then
            require(PumpkinFX).React(Model, u221, 0);
        end;
    end;

    local u222 = nil;
    require(v216).Play(Model, u221, u215.Pow, function() -- Line: 1415
        -- upvalues: u215 (copy), LocalPlayer (ref), u11 (ref), Model (copy), u10 (ref), u53 (ref), u217 (copy), PumpkinFX (copy), u221 (copy)
        if u215.Player == LocalPlayer then
            u11 = os.clock();
        end;

        local Position = Model:GetPivot().Position;
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("HumanoidRootPart");
        end;

        local v223;

        if Character then
            v223 = (Character.Position - Position).Magnitude < 60;
        else
            v223 = false;
        end;

        if v223 then
            u10.shake(1.5);
        end;

        u53(u217.Position + Vector3.new(0, 1, 0), 24);

        if PumpkinFX then
            require(PumpkinFX).React(Model, u221, 0);
        end;
    end, function(p224) -- Line: 1424
        -- upvalues: u215 (copy), PumpkinFX (copy), Model (copy), u221 (copy), u222 (ref), u88 (ref), Assets (ref), u3 (ref), u220 (copy)
        if u215.Tier ~= "Perfect" and PumpkinFX then
            require(PumpkinFX).React(Model, u221, 0);
        end;

        u222 = u88(Assets.Candy, p224, "<font color=\"" .. u3.CandyCol(u220) .. "\">+" .. u220 .. "</font> CANDY", -1, 16, 1.2, 0, 0.3);
    end, function() -- Line: 1429
        -- upvalues: u215 (copy), LocalPlayer (ref), u10 (ref)
        if u215.Final and (u215.Player == LocalPlayer and u10.camExit) then
            u10.camExit();
        end;
    end);
    local v225 = u3.Sounds[u215.Tier];

    if v225 and v225 ~= "" then
        local Sound = Instance.new("Sound");
        Sound.SoundId = v225;
        Sound.Parent = u217;
        Sound:Play();
        Debris:AddItem(Sound, 6);
    end;

    if u17[u215.Tier] > 0 then
        local Position = u217.Position;
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("HumanoidRootPart");
        end;

        local v226;

        if Character then
            v226 = (Character.Position - Position).Magnitude < 40;
        else
            v226 = false;
        end;

        if v226 then
            u10.shake(u17[u215.Tier]);
        end;
    end;
end;

function u10.StrengthFinal(p227) -- Line: 1441
    -- upvalues: LocalPlayer (copy), u3 (copy), Debris (copy), u53 (copy), Assets (copy), TweenService (copy)
    if p227.Player == LocalPlayer then
        local Claim = u3.Sounds.Claim;
        local SoundService = game:GetService("SoundService");

        if Claim and Claim ~= "" then
            local Sound = Instance.new("Sound");
            Sound.SoundId = Claim;
            Sound.Parent = SoundService;
            Sound:Play();
            Debris:AddItem(Sound, 6);
        end;

        if shared.createNotification then
            shared.createNotification({
                Title = "STRENGTH TEST",
                RichText = true,
                TextSize = 18,
                Smooth = true,
                Silent = true,
                Text = "<font color=\"#FFA532\">+" .. tostring(p227.Candy or 0) .. " CANDY</font>"
            });
        end;
    end;

    local v228 = p227.Model and p227.Model:FindFirstChild("Cylinder.017");

    if not v228 then
        return;
    end;

    if p227.Bust or (p227.Candy or 0) <= 0 then
        local Bust = u3.Sounds.Bust;

        if Bust and Bust ~= "" then
            local Sound = Instance.new("Sound");
            Sound.SoundId = Bust;
            Sound.Parent = v228;
            Sound:Play();
            Debris:AddItem(Sound, 6);
        end;

        u53(v228.Position + Vector3.new(0, 1.5, 0), 16, true);

        return;
    end;

    if p227.Quiet then
        return;
    end;

    local v229 = Assets.Final:Clone();
    local Text = v229.Text;
    local UIStroke = Text.UIStroke;
    v229.Adornee = v228;
    v229.StudsOffset = Vector3.new(0, 8, 0);
    Text.Text = "<font color=\"#FFA532\">+" .. p227.Candy .. " CANDY</font>";
    Text.UIScale.Scale = 2;
    v229.Parent = v228;
    TweenService:Create(Text.UIScale, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
    TweenService:Create(v229, TweenInfo.new(1.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        StudsOffset = Vector3.new(0, 11, 0)
    }):Play();
    task.delay(1.2, function() -- Line: 1481
        -- upvalues: TweenService (ref), Text (copy), UIStroke (copy)
        TweenService:Create(Text, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            TextTransparency = 1
        }):Play();
        TweenService:Create(UIStroke, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 1
        }):Play();
    end);
    Debris:AddItem(v229, 1.8);
    local Cash = u3.Sounds.Cash;

    if Cash and Cash ~= "" then
        local Sound = Instance.new("Sound");
        Sound.SoundId = Cash;
        Sound.Parent = v228;
        Sound:Play();
        Debris:AddItem(Sound, 6);
    end;

    local v230 = v228.Position + Vector3.new(0, 1.5, 0);
    local math_floor_ret = math.floor(p227.Candy / 6);
    u53(v230, (math.clamp(math_floor_ret, 3, 18)));
end;

local u231 = {};
local u232 = {};
local Replication = game.ReplicatedStorage:WaitForChild("Replication");

local function u235(p233, p234) -- Line: 1495
    -- upvalues: Replication (copy)
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= p233 then
            Replication:FireClient(v, p234);
        end;
    end;
end;

function u231.up(p236) -- Line: 1503
    -- upvalues: u232 (copy)
    local v237 = u232[p236];

    if not v237 then
        return;
    end;

    u232[p236] = nil;

    for i, v in pairs(v237.Saved) do
        if i.Parent then
            i.Transparency = v;
        end;
    end;

    p236:SetAttribute("Down", nil);
end;

function u231.down(u238) -- Line: 1517
    -- upvalues: u232 (copy), u3 (copy), u231 (copy)
    local u239 = {
        Saved = {}
    };
    u232[u238] = u239;
    u238:SetAttribute("Down", true);
    task.delay(8, function() -- Line: 1521
        -- upvalues: u232 (ref), u238 (copy), u239 (copy)
        if u232[u238] ~= u239 then
            return;
        end;

        for _, descendant in pairs(u238:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                u239.Saved[descendant] = descendant.Transparency;
                descendant.Transparency = 1;
            end;
        end;
    end);
    task.delay(u3.PumpkinDown, function() -- Line: 1532
        -- upvalues: u232 (ref), u238 (copy), u239 (copy), u231 (ref)
        if u232[u238] == u239 then
            u231.up(u238);
        end;
    end);
end;

function u231.pumpkins(p240) -- Line: 1539
    -- upvalues: u232 (copy), u231 (copy)
    local Pumpkins = p240:FindFirstChild("Pumpkins");

    if not Pumpkins then
        return;
    end;

    for _, child in pairs(Pumpkins:GetChildren()) do
        if not u232[child] then
            u231.down(child);
        end;
    end;
end;

function u231.boom(p241) -- Line: 1551
    -- upvalues: u231 (copy)
    local Pumpkins = p241:FindFirstChild("Pumpkins");

    if Pumpkins then
        Pumpkins = Pumpkins:FindFirstChild("Boomkin");
    end;

    if Pumpkins then
        u231.up(Pumpkins);
    end;
end;

function u231.hit(p242, p243, p244, p245) -- Line: 1559
    -- upvalues: u231 (copy), u235 (copy)
    local math_clamp_ret = math.clamp(p244, 0, 1);
    p243:SetAttribute("LastScore", (math.floor(math_clamp_ret * 100)));
    p243:SetAttribute("LastPlayer", p242.Name);

    if p245 == "Perfect" then
        u231.pumpkins(p243);
    end;

    u235(p242, {
        Effect = "StrengthHit",
        Model = p243,
        Pow = math_clamp_ret,
        Tier = p245,
        Player = p242
    });
end;

function u231.award(p246, p247) -- Line: 1575
    if not p247 or p247 <= 0 then
        return;
    end;

    local Data = game.ServerStorage:FindFirstChild("Data");

    if Data then
        Data = Data:FindFirstChild((tostring(p246.UserId)));
    end;

    if Data then
        Data = Data:FindFirstChild("Candy");
    end;

    local v248 = (Data and Data.Value or (p246:GetAttribute("Candy") or 0)) + p247;

    if Data then
        Data.Value = v248;
    end;

    p246:SetAttribute("Candy", v248);
end;

local u249 = {};

function u231.data(p250) -- Line: 1591
    local v251 = game.ServerStorage.Data:FindFirstChild((tostring(p250.UserId)));

    if v251 then
        v251 = v251:FindFirstChild("StrengthCD");
    end;

    return v251;
end;

function u231.setcd(p252) -- Line: 1596
    -- upvalues: u3 (copy), u231 (copy)
    if u3.NoCooldown[p252.Name] then
        return;
    end;

    local v253 = u231.data(p252);
    local v254 = os.time() + u3.Cooldown;

    if v253 then
        v253.Value = v254;
    end;

    p252:SetAttribute("StrengthCD", v254);
end;

function u231.cd(p255) -- Line: 1608
    -- upvalues: u3 (copy), u231 (copy)
    if u3.NoCooldown[p255.Name] then
        return 0;
    end;

    local v256 = u231.data(p255);

    return (v256 and v256.Value or (p255:GetAttribute("StrengthCD") or 0)) - os.time();
end;

function u231.pay(p257, p258, p259) -- Line: 1617
    -- upvalues: u231 (copy), Replication (copy)
    local Pay = p258.Pay;

    if not Pay or p258.Paid then
        return;
    end;

    p258.Paid = true;
    u231.award(p257, Pay.Candy);
    Replication:FireAllClients({
        Effect = "StrengthFinal",
        Model = p259,
        Player = p257,
        Candy = Pay.Candy,
        Bust = Pay.Bust,
        Quiet = Pay.Quiet
    });
end;

local function _(p260) -- Line: 1634
    if p260 then
        if p260 % 1 == 0 and p260 >= 1 then
            p260 = p260 <= 5;
        else
            p260 = false;
        end;
    end;

    return p260;
end;

function u231.freeze(p261, p262) -- Line: 1638
    if p261.Freeze or p261.Over then
        return;
    end;

    p261.Freeze = shared.cfolder({
        Name = "Freeze",
        Parent = p262,
        Attributes = {
            Strength = true,
            DontInterrupt = true
        }
    });
    p261.NoRotate = shared.cfolder({
        Name = "NoRotate",
        Parent = p262,
        Attributes = {
            Strength = true
        }
    });
    table.insert(p261.Cleanup, p261.Freeze);
    table.insert(p261.Cleanup, p261.NoRotate);
end;

function u231.comm(p263, p264, p265) -- Line: 1656
    -- upvalues: u249 (copy), u231 (copy)
    local Goal = p265.Goal;
    local v266 = u249[p263];

    if not (v266 and (v266.Char == p264 and v266.Bind.Parent == p264)) then
        return;
    end;

    local Bind = v266.Bind;

    if Goal == "StrengthDone" then
        if v266.Over and v266.Freeze then
            v266.Freeze:Destroy();
            v266.Freeze = nil;

            if v266.NoRotate then
                v266.NoRotate:Destroy();
                v266.NoRotate = nil;
            end;
        end;

        return;
    end;

    if Goal == "StrengthArrive" then
        v266.Arrived = true;
        u231.freeze(v266, p264);

        return;
    end;

    local v267 = tonumber(p265.Attempt);
    local v268;

    if v267 then
        if v267 % 1 == 0 and v267 >= 1 then
            v268 = v267 <= 5;
        else
            v268 = false;
        end;
    else
        v268 = v267;
    end;

    if not v268 or v267 ~= v266.At then
        return;
    end;

    if Goal ~= "StrengthPress" then
        if Goal == "StrengthChoice" then
            if v266.Phase ~= "choice" or Bind:GetAttribute("Choice" .. v267) then
                return;
            end;

            Bind:SetAttribute("Choice" .. v267, p265.Choice == "Swing" and "Swing" or "Cash");
        end;

        return;
    end;

    if v266.Phase ~= "press" or Bind:GetAttribute("Tier" .. v267) then
        return;
    end;

    local v269 = p265.Tier ~= "Perfect" and (p265.Tier ~= "Good" and p265.Tier ~= "Eh") and "Miss" or p265.Tier;
    local v270 = tonumber(p265.Pow) or 0;
    v266.Arrived = true;
    u231.freeze(v266, p264);

    if not v266.FF then
        v266.FF = Instance.new("ForceField");
        v266.FF.Visible = false;
        v266.FF.Parent = p264;
        u231.setcd(p263);
    end;

    Bind:SetAttribute("Pow" .. v267, (math.clamp(v270 ~= v270 and 0 or v270, 0, 1)));
    Bind:SetAttribute("Tier" .. v267, v269);
end;

function u231.run(u271, u272) -- Line: 1716
    -- upvalues: u249 (copy), u231 (copy), Assets (copy), u3 (copy), Replication (copy)
    local Character = u271.Character;
    local v273;

    if Character then
        v273 = Character:FindFirstChildOfClass("Humanoid");
    else
        v273 = Character;
    end;

    local u274;

    if Character then
        u274 = Character:FindFirstChild("HumanoidRootPart");
    else
        u274 = Character;
    end;

    if not (v273 and (u274 and not u272:GetAttribute("Occupied"))) then
        return;
    end;

    u272:SetAttribute("Occupied", u271.Name);
    v273:UnequipTools();
    local shared_cfolder_ret = shared.cfolder({
        Name = "Bind",
        Parent = Character
    });
    local v275 = { shared_cfolder_ret };
    local u276 = {
        Bind = shared_cfolder_ret,
        Cleanup = v275,
        Char = Character
    };
    u249[u271] = u276;
    u231.freeze(u276, Character);

    if Character:GetAttribute("WeaponHolding") then
        local shared_cfolder_ret2 = shared.cfolder({
            Name = "GrabWeapon"
        });
        shared_cfolder_ret2:SetAttribute("inf", true);
        shared_cfolder_ret2.Parent = Character;
        table.insert(v275, shared_cfolder_ret2);
    end;

    table.insert(v275, shared.cfolder({
        Name = "HideWeapon",
        Parent = Character
    }));
    local Attribute = Character:GetAttribute("NoHeadLerp");
    Character:SetAttribute("NoHeadLerp", true);
    v273.CameraOffset = Vector3.new(0, 0, 0);
    local v277 = Assets["100T Hammer"];
    local v278 = Character:FindFirstChild("Right Arm") or Character:FindFirstChild("RightHand");
    local u279, u280;

    if v278 then
        u279 = v277:Clone();
        u280 = Instance.new("Motor6D");
        u280.Name = u279.PrimaryPart.Name;
        u280.Part0 = v278;
        u280.Part1 = u279.PrimaryPart;
        u280.C0 = v277:GetAttribute("C0") or CFrame.new();
        u280.C1 = v277:GetAttribute("C1") or CFrame.new();
        u280.Parent = v278;
        u279.Parent = Character;
    else
        u279 = nil;
        u280 = nil;
    end;

    local shared_intcheck_ret = shared.intcheck(Character, v275, function() -- Line: 1765
        -- upvalues: u231 (ref), u271 (copy), u276 (copy), u272 (copy), u249 (ref), Attribute (copy), Character (copy), u279 (ref), u280 (ref)
        u231.pay(u271, u276, u272);
        u276.Over = true;

        if u249[u271] == u276 then
            u249[u271] = nil;
        end;

        if u276.Freeze then
            u276.Freeze:Destroy();
        end;

        if u276.NoRotate then
            u276.NoRotate:Destroy();
        end;

        if u276.FF then
            u276.FF:Destroy();
        end;

        if not Attribute and Character.Parent then
            Character:SetAttribute("NoHeadLerp", nil);
        end;

        if u279 then
            u279:Destroy();
        end;

        if u280 then
            u280:Destroy();
        end;

        if u272:GetAttribute("Occupied") == u271.Name then
            u272:SetAttribute("Occupied", nil);
        end;
    end);
    table.insert(v275, v273.Died:Connect(function() -- Line: 1793
        -- upvalues: shared_intcheck_ret (copy)
        shared_intcheck_ret();
    end));
    table.insert(v275, shared_cfolder_ret.AncestryChanged:Connect(function() -- Line: 1796
        -- upvalues: shared_cfolder_ret (copy), shared_intcheck_ret (copy)
        if not shared_cfolder_ret:IsDescendantOf(workspace) then
            shared_intcheck_ret();
        end;
    end));
    table.insert(v275, Character.AncestryChanged:Connect(function() -- Line: 1801
        -- upvalues: Character (copy), shared_intcheck_ret (copy)
        if not Character:IsDescendantOf(workspace) then
            shared_intcheck_ret();
        end;
    end));
    table.insert(v275, u271.AncestryChanged:Connect(function() -- Line: 1806
        -- upvalues: u271 (copy), shared_intcheck_ret (copy)
        if not u271.Parent then
            shared_intcheck_ret();
        end;
    end));
    table.insert(v275, u272.AncestryChanged:Connect(function() -- Line: 1811
        -- upvalues: u272 (copy), shared_intcheck_ret (copy)
        if not u272:IsDescendantOf(workspace) then
            shared_intcheck_ret();
        end;
    end));

    if Character:FindFirstChild("Ragdoll") or v273.Health <= 0 then
        shared_intcheck_ret();
    end;

    if shared_intcheck_ret.interrupted then
        return;
    end;

    local v281, u282, v283 = u3.points(u272);
    Replication:FireClient(u271, {
        Effect = "StrengthStart",
        Model = u272,
        Bind = shared_cfolder_ret,
        Stairs = v281,
        Stand = u282,
        Look = v283
    });
    task.spawn(function() -- Line: 1833
        -- upvalues: shared_intcheck_ret (copy), u276 (copy), u274 (copy), u282 (copy), u3 (ref)
        while not (shared_intcheck_ret.interrupted or u276.Over) do
            if (u276.Arrived or u276.FF) and (u274.Parent and ((u274.Position - u282) * Vector3.new(1, 0, 1)).Magnitude > u3.Leash) then
                shared_intcheck_ret();

                return;
            end;

            task.wait(0.25);
        end;
    end);
    local v284 = 0;
    local v285 = 0;
    local v286 = 0;
    local v287 = nil;
    local v288 = nil;

    local function v292(p289, p290) -- Line: 1846
        -- upvalues: shared_cfolder_ret (copy), shared_intcheck_ret (copy)
        local v291 = tick();

        while shared_cfolder_ret:GetAttribute(p289) == nil and (tick() - v291 < p290 and not shared_intcheck_ret.interrupted) do
            task.wait();
        end;

        return shared_cfolder_ret:GetAttribute(p289);
    end;

    while v284 < 3 do
        v284 = v284 + 1;
        u276.At = v284;
        u276.Phase = "press";

        if v284 > 1 then
            Replication:FireClient(u271, {
                Effect = "StrengthQTE",
                Bind = shared_cfolder_ret,
                Model = u272,
                Attempt = v284,
                Streak = v285
            });
        end;

        local v293 = v292("Tier" .. v284, (v284 == 1 and 11 or 5) + u3.MaxTime);
        u276.Phase = nil;

        if shared_intcheck_ret.interrupted then
            return;
        end;

        v288 = v293 or "Miss";
        u231.hit(u271, u272, shared_cfolder_ret:GetAttribute("Pow" .. v284) or 0, v288);

        if v288 == "Miss" then
            v286 = 0;
            v287 = true;
            break;
        end;

        if v288 == "Perfect" then
            v285 = v285 + 1;
        end;

        v286 = v286 + u3.Candy[v288];

        if v284 >= 3 then
            break;
        end;

        task.wait(1.2);

        if shared_intcheck_ret.interrupted then
            return;
        end;

        u276.Phase = "choice";
        Replication:FireClient(u271, {
            Effect = "StrengthChoice",
            Bind = shared_cfolder_ret,
            Attempt = v284,
            Bank = v288,
            Candy = v286,
            Streak = v285
        });
        local v294 = v292("Choice" .. v284, u3.ChoiceTime + 1.5);
        u276.Phase = nil;

        if shared_intcheck_ret.interrupted then
            return;
        end;

        if v294 ~= "Swing" then
            break;
        end;

        if v285 > 0 then
            u231.boom(u272);
        end;
    end;

    u276.Over = true;
    local v295 = {
        Candy = v286,
        Bust = v287
    };
    local v296 = not v287;

    if v296 then
        if v288 then
            v288 = v286 == u3.Candy[v288];
        end;
    else
        v288 = v296;
    end;

    v295.Quiet = v288;
    u276.Pay = v295;
    u231.setcd(u271);

    if u276.FF then
        u276.FF:Destroy();
        u276.FF = nil;
    end;

    task.wait(3);

    if shared_intcheck_ret.interrupted then
        return;
    end;

    u231.pay(u271, u276, u272);
    shared_intcheck_ret();
end;

function u231.setup(u297) -- Line: 1949
    -- upvalues: u3 (copy), u249 (copy), u231 (copy)
    local HitSpot = u297:FindFirstChild("HitSpot");

    if HitSpot then
        HitSpot = HitSpot:FindFirstChild("PromptAttachment");
    end;

    if not HitSpot or HitSpot:FindFirstChild("StrengthPrompt") then
        return;
    end;

    local ProximityPrompt = Instance.new("ProximityPrompt");
    ProximityPrompt.Name = "StrengthPrompt";
    ProximityPrompt.ActionText = "Swing";
    ProximityPrompt.ObjectText = "Strength Test";
    ProximityPrompt.KeyboardKeyCode = Enum.KeyCode.E;
    ProximityPrompt.HoldDuration = 0;
    ProximityPrompt.MaxActivationDistance = u3.PromptRange;
    ProximityPrompt.RequiresLineOfSight = false;
    ProximityPrompt.Parent = HitSpot;
    u297:GetAttributeChangedSignal("Occupied"):Connect(function() -- Line: 1966
        -- upvalues: ProximityPrompt (copy), u297 (copy)
        ProximityPrompt.Enabled = not u297:GetAttribute("Occupied");
    end);
    ProximityPrompt.Triggered:Connect(function(p298) -- Line: 1970
        -- upvalues: u3 (ref), u297 (copy), u249 (ref), u231 (ref)
        if not u3.Allowed[p298.Name] then
            return;
        end;

        local Character = p298.Character;
        local v299;

        if Character then
            v299 = Character:FindFirstChildOfClass("Humanoid");
        else
            v299 = Character;
        end;

        if not (v299 and (v299.Health > 0 and not u297:GetAttribute("Occupied"))) then
            return;
        end;

        if u249[p298] or (Character:FindFirstChild("Freeze") or Character:FindFirstChild("Ragdoll")) then
            return;
        end;

        if not p298:FindFirstChild("LoadedData") or u231.cd(p298) > 0 then
            return;
        end;

        local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");
        local _, v300, v301 = u3.points(u297);

        if not HumanoidRootPart or (HumanoidRootPart.Position - v300):Dot(v301) > 1 then
            return;
        end;

        u231.boom(u297);
        task.spawn(u231.run, p298, u297);
    end);
end;

function u231.place(p302) -- Line: 1995
    -- upvalues: u232 (copy), u3 (copy), u231 (copy)
    local v303 = p302.Character or p302.CharacterAdded:Wait();
    local HumanoidRootPart = v303:WaitForChild("HumanoidRootPart", 10);

    if not HumanoidRootPart then
        return;
    end;

    task.wait(1);

    if not HumanoidRootPart.Parent then
        return;
    end;

    local StrengthGame = workspace:FindFirstChild("StrengthGame");

    while StrengthGame and StrengthGame:GetAttribute("Occupied") do
        task.wait(1);
        StrengthGame = workspace:FindFirstChild("StrengthGame");
    end;

    if not HumanoidRootPart.Parent then
        return;
    end;

    if StrengthGame and StrengthGame:GetAttribute("StrengthTest") then
        for i in pairs(u232) do
            if i:IsDescendantOf(StrengthGame) then
                u232[i] = nil;
            end;
        end;

        StrengthGame:Destroy();
    end;

    local v304 = script.Machine:Clone();
    v304.Name = "StrengthGame";
    v304:SetAttribute("StrengthTest", true);
    v304:SetAttribute("Occupied", nil);
    local v305 = HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1);
    local Unit = (v305.Magnitude < 0.01 and Vector3.new(0, 0, -1) or v305).Unit;
    local v306 = HumanoidRootPart.Position + Unit * 8;
    local _, v307, v308 = u3.points(v304);
    local CFrame_lookAt_ret = CFrame.lookAt(v307, v307 + v308);
    v304:PivotTo(CFrame.lookAt(v306, v306 + Unit) * CFrame_lookAt_ret:Inverse() * v304:GetPivot());
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { v303, workspace:FindFirstChild("Live") };
    local v309 = workspace:Raycast(v306 + Vector3.new(0, 30, 0), Vector3.new(0, -200, 0), RaycastParams_new_ret);
    local v310 = HumanoidRootPart.Position.Y - 3;

    if v309 then
        v310 = v309.Position.Y;
    end;

    local BoundingBox, v311 = v304:GetBoundingBox();
    v304:PivotTo(v304:GetPivot() + Vector3.new(0, v310 - (BoundingBox.Y - v311.Y / 2), 0));
    v304.Parent = workspace;
    u231.setup(v304);
end;

function u10.server() -- Line: 2052
    -- upvalues: u231 (copy), u3 (copy)
    if shared.strength then
        return;
    end;

    shared.strength = u231;
    game.Players.PlayerAdded:Connect(function(u312) -- Line: 2057
        -- upvalues: u231 (ref), u3 (ref)
        task.spawn(function() -- Line: 2058
            -- upvalues: u312 (copy), u231 (ref)
            if u312:WaitForChild("LoadedData", 60) then
                local v313 = u231.data(u312);

                if v313 and v313.Value > os.time() then
                    u312:SetAttribute("StrengthCD", v313.Value);
                end;
            end;
        end);

        if not u3.Allowed[u312.Name] then
            return;
        end;

        task.spawn(u231.place, u312);
    end);

    for _, v in pairs(game.Players:GetPlayers()) do
        task.spawn(function() -- Line: 2058
            -- upvalues: v (copy), u231 (ref)
            if v:WaitForChild("LoadedData", 60) then
                local v314 = u231.data(v);

                if v314 and v314.Value > os.time() then
                    v:SetAttribute("StrengthCD", v314.Value);
                end;
            end;
        end);

        if u3.Allowed[v.Name] then
            task.spawn(u231.place, v);
        end;
    end;
end;

function u10.client() -- Line: 2077
    -- upvalues: u10 (copy), u3 (copy), Replication (copy), LocalPlayer (copy), u64 (copy)
    if shared.strengthfx then
        return;
    end;

    shared.strengthfx = u10;
    task.spawn(function() -- Line: 2083
        -- upvalues: u3 (ref)
        local u315 = {};

        for _, v in pairs(u3.Anims) do
            table.insert(u315, "rbxassetid://" .. v);
        end;

        pcall(function() -- Line: 2088
            -- upvalues: u315 (copy)
            game:GetService("ContentProvider"):PreloadAsync(u315);
        end);
    end);
    Replication.OnClientEvent:Connect(function(p316) -- Line: 2093
        -- upvalues: u10 (ref)
        if typeof(p316) ~= "table" or (type(p316.Effect) ~= "string" or p316.Effect:sub(1, 8) ~= "Strength") then
            return;
        end;

        local v317 = u10[p316.Effect];

        if v317 then
            task.spawn(v317, p316);
        end;
    end);
    local u318 = {};

    local function u322(u319) -- Line: 2104
        -- upvalues: u318 (copy)
        if not (u319:IsA("Model") and (u319:GetAttribute("StrengthTest") and not table.find(u318, u319))) then
            return;
        end;

        local HitFX = u319:WaitForChild("HitFX", 10);

        if not HitFX then
            return;
        end;

        table.insert(u318, u319);
        local u320 = require(HitFX).StartIdle(u319);
        local PumpkinFX = u319:FindFirstChild("PumpkinFX");

        if PumpkinFX then
            require(PumpkinFX).Start(u319);
        end;

        local u321 = nil;
        u321 = u319.AncestryChanged:Connect(function() -- Line: 2118
            -- upvalues: u319 (copy), u321 (ref), u320 (copy), u318 (ref), PumpkinFX (copy)
            if u319.Parent then
                return;
            end;

            u321:Disconnect();

            if u320 then
                u320();
            end;

            local table_find_ret = table.find(u318, u319);

            if table_find_ret then
                table.remove(u318, table_find_ret);
            end;

            if PumpkinFX and #u318 == 0 then
                require(PumpkinFX).Stop();
            end;
        end);
    end;

    for _, child in pairs(workspace:GetChildren()) do
        task.spawn(u322, child);
    end;

    workspace.ChildAdded:Connect(function(p323) -- Line: 2138
        -- upvalues: u322 (copy)
        task.wait();
        u322(p323);
    end);
    task.spawn(function() -- Line: 2143
        -- upvalues: LocalPlayer (ref), u10 (ref), u64 (ref), u318 (copy), u3 (ref)
        while true do
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character:FindFirstChild("HumanoidRootPart");
            end;

            local Bar = LocalPlayer.PlayerGui:FindFirstChild("Bar");

            if Bar then
                Bar = Bar:FindFirstChild("MagicHealth");
            end;

            if Bar and (Bar:FindFirstChild("QTE") and not (u10.bind and u10.bind.Parent)) then
                u64(Bar);
            end;

            for _, v in pairs(u318) do
                local v324 = v.Parent and v:FindFirstChild("StrengthPrompt", true);

                if v324 then
                    local _, v325, v326 = u3.points(v);

                    if u3.Allowed[LocalPlayer.Name] and (Character and (Character.Position - v325):Dot(v326) <= 1) then
                        v324.MaxActivationDistance = u3.PromptRange;
                    else
                        v324.MaxActivationDistance = 0;
                    end;

                    local v327 = (LocalPlayer:GetAttribute("StrengthCD") or 0) - workspace:GetServerTimeNow();

                    if v327 > 0 then
                        v324.ActionText = string.format("%d:%02d", v327 // 60, v327 % 60);
                    else
                        v324.ActionText = "Swing";
                    end;
                end;
            end;

            task.wait(0.2);
        end;
    end);
end;

return u10;