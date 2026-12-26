-- ModuleScript: Isagi
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Isagi

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(game.ReplicatedStorage.library);
local _ = library.PlayAttachment;
local _ = library.Maid;
local _ = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local _ = library.dtwait;
local _ = library.EFP;
local _ = library.PlayMesh;
local _ = library.Impact;
local _ = library.GlassLight;
local _ = library.RaiseZIndex;
local _ = library.Able;
local _ = library.LifeScale;
local _ = library.QuickFX;
local _ = library.QuickWeld;
local _ = library.Yield;
local _ = library.ProcessPart;
local _ = library.WeldObject;
local _ = library.Bezier;
local v2 = {};
v2.__index = v2;
Random.new();
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local Players = game:GetService("Players");
local Lighting = game:GetService("Lighting");
local RunService = game:GetService("RunService");
game:GetService("Debris");
local _ = game.Workspace.CurrentCamera;
local MeshControl = require(ReplicatedStorage.Emotes.VFX.VfxMods.MeshControl);
local workspace_Thrown = workspace.Thrown;
local script_vfx = script.vfx;
local u3 = {
    Lighting = { {
            ClockTime = 14.5
        }, {
            ClockTime = 4.3
        }, {
            ClockTime = 4.3
        }, {
            ClockTime = 14.5
        } },
    Atmosphere = { {
            Density = 0.27
        }, {
            Density = 0
        }, {
            Density = 0
        }, {
            Density = 0.27
        } },
    Baseplate = { {
            Transparency = 0
        }, {
            Transparency = 0
        }, {
            Transparency = 1
        }, {
            Transparency = 1
        }, {
            Transparency = 0
        } },
    ["Box|T"] = { {
            Transparency = 1
        }, {
            Transparency = 1
        }, {
            Transparency = 0
        }, {
            Transparency = 0
        }, {
            Transparency = 0
        }, {
            Transparency = 0
        }, {
            Transparency = 1
        }, {
            Transparency = 1
        }, {
            Transparency = 0
        }, {
            Transparency = 0
        }, {
            Transparency = 1
        } },
    ["Box|C"] = {
        {
            Color = Color3.fromRGB(0, 0, 0)
        },
        {
            Color = Color3.fromRGB(0, 0, 0)
        },
        {
            Color = Color3.fromRGB(151, 151, 151)
        },
        {
            Color = Color3.fromRGB(151, 151, 151)
        },
        {
            Color = Color3.fromRGB(0, 0, 0)
        }
    },
    ["Box1|T"] = { {
            Transparency = 1
        }, {
            Transparency = 0
        }, {
            Transparency = 0
        }, {
            Transparency = 1
        } },
    ["Box1|C"] = {
        {
            Color = Color3.fromRGB(151, 151, 151)
        },
        {
            Color = Color3.fromRGB(151, 151, 151)
        },
        {
            Color = Color3.fromRGB(0, 0, 0)
        }
    },
    CameraSL = { {
            Brightness = 0
        }, {
            Brightness = 2
        }, {
            Brightness = 2
        }, {
            Brightness = 0
        } },
    CameraSL0 = { {
            Brightness = 0
        }, {
            Brightness = 25
        }, {
            Brightness = 25
        }, {
            Brightness = 0
        } },
    CameraSL1 = { {
            Brightness = 0
        }, {
            Brightness = 2
        }, {
            Brightness = 2
        }, {
            Brightness = 0
        } }
};
local u4 = {
    Lighting = {
        TweenInfo.new(6, Enum.EasingStyle.Linear),
        TweenInfo.new(6.33, Enum.EasingStyle.Linear),
        TweenInfo.new(8.73, Enum.EasingStyle.Linear),
        TweenInfo.new(9.85, Enum.EasingStyle.Linear)
    },
    Atmosphere = {
        TweenInfo.new(0, Enum.EasingStyle.Linear),
        TweenInfo.new(0.483, Enum.EasingStyle.Linear),
        TweenInfo.new(8.86, Enum.EasingStyle.Linear),
        TweenInfo.new(9.73, Enum.EasingStyle.Linear)
    },
    Baseplate = {
        TweenInfo.new(0, Enum.EasingStyle.Linear),
        TweenInfo.new(4.25, Enum.EasingStyle.Linear),
        TweenInfo.new(4.5, Enum.EasingStyle.Linear),
        TweenInfo.new(6.2, Enum.EasingStyle.Linear),
        TweenInfo.new(6.233, Enum.EasingStyle.Linear)
    },
    ["Box|T"] = {
        TweenInfo.new(0, Enum.EasingStyle.Linear),
        TweenInfo.new(0.15, Enum.EasingStyle.Linear),
        TweenInfo.new(0.36666666, Enum.EasingStyle.Linear),
        TweenInfo.new(1.8, Enum.EasingStyle.Linear),
        TweenInfo.new(2.33, Enum.EasingStyle.Linear),
        TweenInfo.new(4.416, Enum.EasingStyle.Linear),
        TweenInfo.new(4.55, Enum.EasingStyle.Linear),
        TweenInfo.new(6, Enum.EasingStyle.Linear),
        TweenInfo.new(6.25, Enum.EasingStyle.Linear),
        TweenInfo.new(9.366, Enum.EasingStyle.Linear),
        TweenInfo.new(9.6, Enum.EasingStyle.Linear)
    },
    ["Box|C"] = {
        TweenInfo.new(0, Enum.EasingStyle.Linear),
        TweenInfo.new(1.95, Enum.EasingStyle.Linear),
        TweenInfo.new(2.333, Enum.EasingStyle.Linear),
        TweenInfo.new(5.66, Enum.EasingStyle.Linear),
        TweenInfo.new(6.28, Enum.EasingStyle.Linear)
    },
    ["Box1|T"] = {
        TweenInfo.new(4.366, Enum.EasingStyle.Linear),
        TweenInfo.new(4.383, Enum.EasingStyle.Linear),
        TweenInfo.new(6.266, Enum.EasingStyle.Linear),
        TweenInfo.new(6.2833, Enum.EasingStyle.Linear)
    },
    ["Box1|C"] = { TweenInfo.new(4.366, Enum.EasingStyle.Linear), TweenInfo.new(5.616, Enum.EasingStyle.Linear), TweenInfo.new(5.65, Enum.EasingStyle.Linear) },
    CameraSL = {
        TweenInfo.new(6.6, Enum.EasingStyle.Linear),
        TweenInfo.new(6.45, Enum.EasingStyle.Linear),
        TweenInfo.new(9, Enum.EasingStyle.Linear),
        TweenInfo.new(9.866, Enum.EasingStyle.Linear)
    },
    CameraSL0 = {
        TweenInfo.new(1.916, Enum.EasingStyle.Linear),
        TweenInfo.new(2.433, Enum.EasingStyle.Linear),
        TweenInfo.new(4.4, Enum.EasingStyle.Linear),
        TweenInfo.new(4.76, Enum.EasingStyle.Linear)
    },
    CameraSL1 = {
        TweenInfo.new(0.1833, Enum.EasingStyle.Linear),
        TweenInfo.new(0.5666, Enum.EasingStyle.Linear),
        TweenInfo.new(1.683, Enum.EasingStyle.Linear),
        TweenInfo.new(2.383, Enum.EasingStyle.Linear)
    }
};

function CreateWeld(p5, p6)
    local Motor6D = Instance.new("Motor6D");
    Motor6D.Part0 = p5;
    Motor6D.Part1 = p6;
    Motor6D.Parent = p6;

    return Motor6D;
end;

function v1.FirstEvent(u7) -- Line: 198
    -- upvalues: Players (copy), Lighting (copy), u3 (copy), u4 (copy), TweenService (copy), RunService (copy), MeshControl (copy), script_vfx (copy), workspace_Thrown (copy)
    local Char = u7.Char;
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(Char);
    local u8 = nil;
    local CleanupTable = u7.CleanupTable;
    script:SetAttribute("PreviousClocktime", Lighting.ClockTime);
    local RealAnim = u7.RealAnim;
    local Bind = u7.Bind;
    local u9 = Char == game.Players.LocalPlayer.Character;
    local u10 = {};
    local u11 = {};
    local u12 = {};
    local u13 = {};
    local u14 = {};
    local u15 = {};

    local function CreateTweenLoop(u16, u17, p18) -- Line: 222
        -- upvalues: u14 (copy), u3 (ref), u4 (ref), u15 (copy), u10 (copy), TweenService (ref), CreateTweenLoop (copy)
        if not u14[u17] then
            u14[u17] = 1;
        end;

        local u19 = u14[u17];
        local v20 = u3[u17] and u3[u17][u19];
        local v21 = u4[u17] and u4[u17][u19];

        if not (v21 and v20) then
            u14[u17] = 1;
            u15[u17] = false;

            if u10[u17] then
                u10[u17]:Disconnect();
                u10[u17] = nil;
            end;

            return;
        end;

        if u10[u17] then
            u10[u17]:Disconnect();
        end;

        local Time = v21.Time;
        local math_max_ret = math.max(0, Time - (p18 or 0));
        local v22 = TweenService:Create(u16, TweenInfo.new(math_max_ret, v21.EasingStyle, v21.EasingDirection or Enum.EasingDirection.In), v20);
        v22:Play();
        u10[u17] = v22.Completed:Connect(function() -- Line: 261
            -- upvalues: u10 (ref), u17 (copy), u14 (ref), u19 (copy), u3 (ref), u15 (ref), CreateTweenLoop (ref), u16 (copy), Time (copy)
            u10[u17]:Disconnect();
            u10[u17] = nil;
            u14[u17] = u19 + 1;

            if u14[u17] > #u3[u17] then
                u14[u17] = 1;
                u15[u17] = false;
            end;

            if u15[u17] then
                CreateTweenLoop(u16, u17, Time);
            end;
        end);
    end;

    local function StartTweenLoop(p23, p24) -- Line: 278
        -- upvalues: u10 (copy), u15 (copy), u14 (copy), CreateTweenLoop (copy)
        if u10[p24] then
            u10[p24]:Disconnect();
            u10[p24] = nil;
        end;

        u15[p24] = true;
        u14[p24] = 1;
        CreateTweenLoop(p23, p24, 0);
    end;

    local u25 = false;

    local function CleanUp(p26, p27) -- Line: 291
        -- upvalues: CleanupTable (copy), u25 (ref), Players (ref), u10 (copy), u13 (copy), u12 (copy), u11 (copy), u9 (copy), Lighting (ref)
        if not CleanupTable or CleanupTable and (typeof(CleanupTable) == "table" and #CleanupTable == 0) then
            return;
        end;

        if u25 then
            return;
        end;

        u25 = true;
        print("actualllyyyyyyyyyyyyyyyyyyyyyyyyy");
        local PlayerFromCharacter2 = Players:GetPlayerFromCharacter(p26);
        local _ = workspace.CurrentCamera;
        local HumanoidRootPart = p26:FindFirstChild("HumanoidRootPart");
        local v28 = p26:FindFirstChildOfClass("Humanoid");
        local v29 = v28:FindFirstChildOfClass("Animator");
        PlayerFromCharacter2:FindFirstChildOfClass("PlayerGui");

        for _, v in u10 do
            v:Disconnect();
        end;

        for _, v in u13 do
            v:Cancel();
            v:Destroy();
        end;

        for _, v in u12 do
            task.cancel(v);
        end;

        for _, v in u11 do
            v:Disconnect();
        end;

        if not p27 then
            for _, v in v29:GetPlayingAnimationTracks() do
                v:Stop(0);
            end;
        end;

        if u9 and script:GetAttribute("PreviousClocktime") then
            Lighting.ClockTime = script:GetAttribute("PreviousClocktime");
            script:SetAttribute("PreviousClocktime", nil);
        end;

        HumanoidRootPart.Anchored = false;
        v28.WalkSpeed = 16;
        v28.JumpHeight = 7.2;
        v28.AutoRotate = true;

        for _, v in CleanupTable do
            if v and v.Parent then
                v:Destroy();
            end;
        end;

        table.clear(CleanupTable);
    end;

    local function LerpColor3(p30, p31, p32) -- Line: 362
        return Color3.new(p30.R + (p31.R - p30.R) * p32, p30.G + (p31.G - p30.G) * p32, p30.B + (p31.B - p30.B) * p32);
    end;

    local function TweenScale(u33: number, u34: number, u35: userdata, u36: userdata) -- Line: 370
        -- upvalues: TweenService (ref), u11 (copy), RunService (ref)
        local u37 = 0;
        local u38 = 0;

        local function onStep(p39: number) -- Line: 374
            -- upvalues: u37 (ref), u35 (copy), TweenService (ref), u38 (ref), u33 (copy), u34 (copy), u36 (copy), u11 (ref)
            u37 = math.min(u37 + p39, u35.Time);
            u38 = u33 + TweenService:GetValue(u37 / u35.Time, u35.EasingStyle, u35.EasingDirection) * (u34 - u33);

            if u38 <= 0 then
                u38 = 0.00001;
            end;

            u36:ScaleTo(u38);

            if u37 == u35.Time then
                u11.TweenScaleConnection:Disconnect();
            end;
        end;

        if u11.TweenScaleConnection then
            u11.TweenScaleConnection:Disconnect();
        end;

        u11.TweenScaleConnection = RunService.Heartbeat:Connect(onStep);
    end;

    local function TweenBeamColor(u40, u41, u42, p43, u44) -- Line: 395
        local u45 = p43 / u44;
        task.spawn(function() -- Line: 397
            -- upvalues: u44 (copy), u41 (copy), u42 (copy), u40 (copy), u45 (copy)
            for i = 1, u44 do
                local v46 = i / u44;
                local v47 = u41;
                local v48 = u42;
                local Color3_new_ret = Color3.new(v47.R + (v48.R - v47.R) * v46, v47.G + (v48.G - v47.G) * v46, v47.B + (v48.B - v47.B) * v46);
                u40.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_new_ret), ColorSequenceKeypoint.new(1, Color3_new_ret) });
                task.wait(u45);
                local _ = i;
            end;
        end);
    end;

    local function TweenBeamColors(p49, u50, u51) -- Line: 410
        for _, descendant in p49:GetDescendants() do
            if descendant:IsA("Beam") then
                descendant.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, u50), ColorSequenceKeypoint.new(1, u50) });
                local u52 = 2;
                local u53 = 0.5;
                task.spawn(function() -- Line: 397
                    -- upvalues: u52 (copy), u50 (copy), u51 (copy), descendant (copy), u53 (copy)
                    for i = 1, u52 do
                        local v54 = i / u52;
                        local v55 = u50;
                        local v56 = u51;
                        local Color3_new_ret = Color3.new(v55.R + (v56.R - v55.R) * v54, v55.G + (v56.G - v55.G) * v54, v55.B + (v56.B - v55.B) * v54);
                        descendant.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_new_ret), ColorSequenceKeypoint.new(1, Color3_new_ret) });
                        task.wait(u53);
                        local _ = i;
                    end;
                end);
            end;
        end;
    end;

    local function ToggleVisiblity(p57, p58, p59) -- Line: 424
        local v60 = p59 == nil and {} or p59;
        local v61 = p58 == false and 1 or 0;

        for _, descendant in p57:GetDescendants() do
            if not table.find(v60, descendant.Name) and (descendant:IsA("MeshPart") or descendant:IsA("BasePart")) then
                descendant.Transparency = v61;
            end;
        end;
    end;

    local function ApplySkinColor(p62, p63) -- Line: 436
        for _, descendant in p62:GetDescendants() do
            if (descendant:IsA("MeshPart") or descendant:IsA("BasePart")) and descendant:GetAttribute("SkinColor") then
                descendant.Color = p63;
            end;
        end;
    end;

    local function ApplyMeshEffects(p64) -- Line: 444
        -- upvalues: MeshControl (ref)
        for _, descendant in p64:GetDescendants() do
            if descendant:IsA("Model") then
                MeshControl(descendant);
            end;
        end;
    end;

    local function EmitEffects(p65) -- Line: 452
        for _, descendant in p65:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                task.delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 455
                    -- upvalues: descendant (copy)
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end);
            end;
        end;
    end;

    local function ToggleEffects(p66, p67) -- Line: 462
        for _, descendant in p66:GetDescendants() do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Light") or descendant:IsA("Trail"))) then
                descendant.Enabled = p67;
            end;
        end;
    end;

    local u68 = false;

    local function _() -- Line: 472
        -- upvalues: u68 (ref), RealAnim (copy), Bind (copy)
        if not u68 and (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            return true;
        end;

        u68 = true;

        return false;
    end;

    local v69;

    if u68 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
        u68 = true;
        v69 = false;
    else
        v69 = true;
    end;

    if not v69 then
        return;
    end;

    local u70 = nil;
    u11.cleanup = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 488
        -- upvalues: Bind (copy), u68 (ref), u70 (ref), u8 (ref), CleanUp (copy), Char (copy), CleanupTable (copy)
        if not (Bind and Bind.Parent) then
            u68 = true;

            if u70 then
                u70:Destroy();
            end;

            if u8 then
                u8(0);
            end;

            CleanUp(Char, false, CleanupTable);
        end;
    end);
    u11.lol = RealAnim.Stopped:Once(function() -- Line: 504
        -- upvalues: u8 (ref), CleanUp (copy), Char (copy), CleanupTable (copy)
        if u8 then
            u8(0);
        end;

        CleanUp(Char, false, CleanupTable);
    end);
    task.delay(15, function() -- Line: 512
        -- upvalues: u11 (copy), CleanUp (copy), Char (copy), CleanupTable (copy)
        local cleanup = u11.cleanup;

        if cleanup then
            cleanup:Disconnect();
        end;

        CleanUp(Char, false, CleanupTable);
    end);
    local _ = workspace.CurrentCamera;
    PlayerFromCharacter:FindFirstChildOfClass("PlayerGui");

    local function firstEvent() -- Line: 529
        -- upvalues: u68 (ref), RealAnim (copy), Bind (copy), u9 (copy), CleanupTable (copy), Char (copy), u8 (ref), Players (ref), u11 (copy), CleanUp (copy), script_vfx (ref), workspace_Thrown (ref), u15 (copy), u10 (copy), u14 (copy), CreateTweenLoop (copy), Lighting (ref), u7 (copy), u12 (copy), ToggleEffects (copy), EmitEffects (copy), u70 (ref), TweenBeamColors (copy)
        local v71;

        if u68 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u68 = true;
            v71 = false;
        else
            v71 = true;
        end;

        if not v71 then
            return;
        end;

        if u9 then
            local Part = Instance.new("Part");
            table.insert(CleanupTable, Part);
            Part.Size = Vector3.new(120, 120, 120);
            Part.Anchored = true;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CanCollide = false;
            Part.CFrame = Char.PrimaryPart.CFrame;
            Part.Parent = workspace.Thrown;
            Part.Transparency = 1;
            Part.CastShadow = false;
            game.Debris:AddItem(Part, 5);
            local OverlapParams_new_ret = OverlapParams.new();
            OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            OverlapParams_new_ret.FilterDescendantsInstances = { workspace.Live };
            local PartsInPart = workspace:GetPartsInPart(Part, OverlapParams_new_ret);

            u8 = function(p72) -- Line: 561
                -- upvalues: Char (ref), Players (ref), PartsInPart (copy)
                if Char ~= Players.LocalPlayer.Character then
                    return;
                end;

                if p72 == 0 then
                    for _, v in pairs(PartsInPart) do
                        if v:IsA("BasePart") then
                            v.LocalTransparencyModifier = 0;
                        end;
                    end;

                    return;
                end;

                for _, v in pairs(PartsInPart) do
                    if v:IsA("BasePart") then
                        v.LocalTransparencyModifier = p72;
                    end;
                end;
            end;

            task.spawn(function() -- Line: 582
                -- upvalues: u8 (ref)
                u8(1);
            end);
        end;

        local HumanoidRootPart = Char:FindFirstChild("HumanoidRootPart");
        local v73 = Char:FindFirstChildOfClass("Humanoid");
        v73:FindFirstChildOfClass("Animator");
        local v74 = Char:FindFirstChild("Left Arm");
        local v75 = Char:FindFirstChild("Right Arm");
        local v76 = Char:FindFirstChild("Left Leg");
        local v77 = Char:FindFirstChild("Right Leg");
        local Head = Char:FindFirstChild("Head");
        local Torso = Char:FindFirstChild("Torso");
        u11.ChildAdded = Char.ChildAdded:Connect(function(p78) -- Line: 601
            -- upvalues: CleanUp (ref), Char (ref)
            if p78.Name == "Freeze" then
                CleanUp(Char);
            end;
        end);
        HumanoidRootPart.Anchored = true;
        v73.WalkSpeed = 0;
        v73.JumpHeight = 0;

        if u9 then
            local v79 = script_vfx.Box:Clone();
            v79.CFrame = HumanoidRootPart.CFrame * (CFrame.new(-0.019, 6.925, -1.499) * CFrame.Angles(0, 1.5707963267948966, 0));
            v79.Parent = workspace_Thrown;
            table.insert(CleanupTable, v79);
            local v80 = script_vfx.Box1:Clone();
            v80.CFrame = HumanoidRootPart.CFrame * (CFrame.new(-0.272, -35.141, -6.657) * CFrame.Angles(0, 1.5707963267948966, 0));
            v80.Parent = workspace_Thrown;
            table.insert(CleanupTable, v80);

            if workspace:FindFirstChild("Baseplate") then
                u15.Baseplate = true;
                local workspace_Baseplate = workspace.Baseplate;

                if u10.Baseplate then
                    u10.Baseplate:Disconnect();
                    u10.Baseplate = nil;
                end;

                u15.Baseplate = true;
                u14.Baseplate = 1;
                CreateTweenLoop(workspace_Baseplate, "Baseplate", 0);
            end;

            local Atmosphere = Instance.new("Atmosphere");
            Atmosphere.Parent = Lighting;
            Atmosphere.Density = 0.27;
            Atmosphere.Offset = 0;
            Atmosphere.Color = Color3.new(0, 0, 0);
            Atmosphere.Decay = Color3.new(0, 0, 0);
            Atmosphere.Glare = 0;
            Atmosphere.Haze = 0;
            table.insert(CleanupTable, Atmosphere);
            u15.Atmosphere = true;

            if u10.Atmosphere then
                u10.Atmosphere:Disconnect();
                u10.Atmosphere = nil;
            end;

            u15.Atmosphere = true;
            u14.Atmosphere = 1;
            CreateTweenLoop(Atmosphere, "Atmosphere", 0);
            u15["Box|T"] = true;

            if u10["Box|T"] then
                u10["Box|T"]:Disconnect();
                u10["Box|T"] = nil;
            end;

            u15["Box|T"] = true;
            u14["Box|T"] = 1;
            CreateTweenLoop(v79, "Box|T", 0);
            u15["Box|C"] = true;

            if u10["Box|C"] then
                u10["Box|C"]:Disconnect();
                u10["Box|C"] = nil;
            end;

            u15["Box|C"] = true;
            u14["Box|C"] = 1;
            CreateTweenLoop(v79, "Box|C", 0);
            u15["Box1|T"] = true;

            if u10["Box1|T"] then
                u10["Box1|T"]:Disconnect();
                u10["Box1|T"] = nil;
            end;

            u15["Box1|T"] = true;
            u14["Box1|T"] = 1;
            CreateTweenLoop(v80, "Box1|T", 0);
            u15["Box1|C"] = true;

            if u10["Box1|C"] then
                u10["Box1|C"]:Disconnect();
                u10["Box1|C"] = nil;
            end;

            u15["Box1|C"] = true;
            u14["Box1|C"] = 1;
            CreateTweenLoop(v80, "Box1|C", 0);
            u15.Lighting = true;

            if u10.Lighting then
                u10.Lighting:Disconnect();
                u10.Lighting = nil;
            end;

            u15.Lighting = true;
            u14.Lighting = 1;
            CreateTweenLoop(Lighting, "Lighting", 0);
        end;

        local u81 = script_vfx.Fx:Clone();
        u81:PivotTo(HumanoidRootPart.CFrame * (CFrame.new(-6.488, -8.655, 3.847) * CFrame.Angles(1.5707963267948966, 3.141592653589793, 0)));
        u81.Parent = workspace_Thrown;
        table.insert(CleanupTable, u81);
        local v82 = script_vfx.Face:Clone();
        v82.Parent = workspace_Thrown;
        table.insert(CleanupTable, v82);
        v82:PivotTo(Head.CFrame);
        CreateWeld(v82.Handle, Head, v82.Handle);
        local u83 = script_vfx.Jigsore:Clone();
        u83.RootPart.Anchored = false;
        local Motor6D = Instance.new("Motor6D");
        local RootPart = u83.RootPart;
        Motor6D.Part0 = HumanoidRootPart;
        Motor6D.Part1 = RootPart;
        Motor6D.C0 = CFrame.new(0, -3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1);
        Motor6D.Parent = HumanoidRootPart;
        table.insert(CleanupTable, Motor6D);
        u83.Parent = Char;
        table.insert(CleanupTable, u83);
        local Animation = Instance.new("Animation");
        Animation.Parent = u83;
        Animation.AnimationId = script.JigsawPiece.AnimationId;
        local v84 = u83.AnimationController.Animator:LoadAnimation(Animation);
        v84:Play();
        v84.Looped = false;
        v84.TimePosition = u7.RealAnim.TimePosition;
        warn(v84.TimePosition);

        for _, child in script_vfx.TorsoEffects:GetChildren() do
            local v85 = child:Clone();
            v85.Parent = Torso;
            table.insert(CleanupTable, v85);
        end;

        for _, child in script_vfx.HeadEffects:GetChildren() do
            local v86 = child:Clone();
            v86.Parent = Head;
            table.insert(CleanupTable, v86);
        end;

        for _, child in script_vfx.LeftLegEffects:GetChildren() do
            local v87 = child:Clone();
            v87.Parent = v76;
            table.insert(CleanupTable, v87);
        end;

        for _, child in script_vfx.RightLegEffects:GetChildren() do
            local v88 = child:Clone();
            v88.Parent = v77;
            table.insert(CleanupTable, v88);
        end;

        for _, child in script_vfx.LeftArmEffects:GetChildren() do
            local v89 = child:Clone();
            v89.Parent = v74;
            table.insert(CleanupTable, v89);
        end;

        for _, child in script_vfx.RightArmEffects:GetChildren() do
            local v90 = child:Clone();
            v90.Parent = v75;
            table.insert(CleanupTable, v90);
        end;

        u12.EffectEmit1 = task.delay(0.2, function() -- Line: 741
            -- upvalues: ToggleEffects (ref), u81 (copy)
            ToggleEffects(u81.JFx0, true);
            ToggleEffects(u81.Bg1Fx, true);
            ToggleEffects(u81.RoomAura0Fx, true);
        end);
        u12.EffectEmit2 = task.delay(1.683333, function() -- Line: 747
            -- upvalues: ToggleEffects (ref), u81 (copy)
            ToggleEffects(u81.RoomAuraFx, true);
            ToggleEffects(u81.JFx0, false);
            ToggleEffects(u81.Bg1Fx, false);
            ToggleEffects(u81.RoomAura0Fx, false);
        end);
        u12.EffectEmit3 = task.delay(1.983, function() -- Line: 755
            -- upvalues: ToggleEffects (ref), u81 (copy)
            ToggleEffects(u81.JFx1, true);
        end);
        u12.EffectEmit4 = task.delay(4.4166, function() -- Line: 759
            -- upvalues: EmitEffects (ref), u81 (copy)
            EmitEffects(u81.BgFx);
        end);
        u12.EffectEmit5 = task.delay(4.883, function() -- Line: 763
            -- upvalues: ToggleEffects (ref), u81 (copy)
            ToggleEffects(u81.JFx1, false);
            ToggleEffects(u81.RoomAuraFx, false);
        end);
        u12.EffectEmit6 = task.delay(5.616, function() -- Line: 768
            -- upvalues: EmitEffects (ref), u81 (copy)
            EmitEffects(u81.DropFx);
        end);
        u12.EffectEmit7 = task.delay(6.283, function() -- Line: 772
            -- upvalues: EmitEffects (ref), u81 (copy), ToggleEffects (ref)
            EmitEffects(u81.WaterFx);
            ToggleEffects(u81.JFx2, true);
            ToggleEffects(u81.FloorFx, true);
            ToggleEffects(u81.RoomAura1Fx, true);
        end);
        u12.EffectEmit8 = task.delay(9, function() -- Line: 780
            -- upvalues: ToggleEffects (ref), u81 (copy)
            ToggleEffects(u81.JFx2, false);
            ToggleEffects(u81.FloorFx, false);
            ToggleEffects(u81.RoomAura1Fx, false);
        end);
        u12.EffectEmit9 = task.delay(9.45, function() -- Line: 786
            -- upvalues: EmitEffects (ref), u81 (copy)
            EmitEffects(u81.FuFx);
        end);
        u70 = Char:FindFirstChild("CamRigWithLetterBox");
        u70.Parent = workspace_Thrown;
        table.insert(CleanupTable, u70);

        for _, child in pairs(script_vfx.Folder:GetChildren()) do
            child:Clone().Parent = u70.camera;
        end;

        u15.CameraSL = true;
        local SpotLight = u70.camera.SpotLight;

        if u10.CameraSL then
            u10.CameraSL:Disconnect();
            u10.CameraSL = nil;
        end;

        u15.CameraSL = true;
        u14.CameraSL = 1;
        CreateTweenLoop(SpotLight, "CameraSL", 0);
        u15.CameraSL0 = true;
        local SpotLight0 = u70.camera.SpotLight0;

        if u10.CameraSL0 then
            u10.CameraSL0:Disconnect();
            u10.CameraSL0 = nil;
        end;

        u15.CameraSL0 = true;
        u14.CameraSL0 = 1;
        CreateTweenLoop(SpotLight0, "CameraSL0", 0);
        u15.CameraSL1 = true;
        local SpotLight1 = u70.camera.SpotLight1;

        if u10.CameraSL1 then
            u10.CameraSL1:Disconnect();
            u10.CameraSL1 = nil;
        end;

        u15.CameraSL1 = true;
        u14.CameraSL1 = 1;
        CreateTweenLoop(SpotLight1, "CameraSL1", 0);
        u12.BeamColors = task.delay(2.216, function() -- Line: 808
            -- upvalues: TweenBeamColors (ref), u70 (ref)
            TweenBeamColors(u70.camera.A, Color3.fromRGB(0, 0, 0), Color3.fromRGB(156, 156, 156), 0.144, 10);
        end);
        u12["BeamColors|A"] = task.delay(4.45, function() -- Line: 812
            -- upvalues: TweenBeamColors (ref), u70 (ref)
            TweenBeamColors(u70.camera.A, Color3.fromRGB(156, 156, 156), Color3.fromRGB(0, 0, 0), 0.266, 10);
        end);
        u12.DesignatedEmit = task.delay(1.9, function() -- Line: 816
            -- upvalues: u70 (ref)
            u70.camera.Emit.Transi0:Emit(1);
        end);
        u12["DesignatedEmit|A"] = task.delay(6.05, function() -- Line: 820
            -- upvalues: u70 (ref)
            u70.camera.Emit.Transi1:Emit(1);
        end);
        u12.DesignatedEnable = task.delay(5.85, function() -- Line: 824
            -- upvalues: Head (copy)
            Head.B.Beam1.Enabled = true;
            Head.B.Beam.Enabled = true;
            Head.A.Beam1.Enabled = true;
            Head.A.Beam.Enabled = true;
            Head["1"].Wave.Enabled = true;
            Head["1"].Wave1.Enabled = true;
            Head["1"].Wave2.Enabled = true;
            Head["2"].Wave.Enabled = true;
            Head["2"].Wave1.Enabled = true;
            Head["2"].Wave2.Enabled = true;
        end);
        u12["DesignatedEnable|A"] = task.delay(0.15, function() -- Line: 840
            -- upvalues: Char (ref)
            for _, descendant in Char:GetDescendants() do
                if descendant.Name == "J1" and descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = true;
                end;
            end;

            task.wait(1.216);

            for _, descendant in Char:GetDescendants() do
                if descendant.Name == "J1" and descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                end;
            end;
        end);
        u12["DesignatedEnable|B"] = task.delay(0.2, function() -- Line: 856
            -- upvalues: Char (ref)
            for _, descendant in Char:GetDescendants() do
                if descendant.Name == "J" and descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = true;
                end;
            end;

            task.wait(2.2833);

            for _, descendant in Char:GetDescendants() do
                if descendant.Name == "J" and descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                end;
            end;
        end);
        u12["DesignatedEnable|C"] = task.delay(0.266, function() -- Line: 872
            -- upvalues: u70 (ref)
            u70.camera.Shard1.Enabled = true;
            task.wait(1.75);
            u70.camera.Shard1.Enabled = false;
        end);
        u12["DesignatedEnable|D"] = task.delay(4.133, function() -- Line: 878
            -- upvalues: u83 (copy)
            u83["Curve.002"].Shard2.Enabled = true;
            task.wait(0.38333);
            u83["Curve.002"].Shard2.Enabled = false;
        end);
        u12["DesignatedEnable|E"] = task.delay(4.5, function() -- Line: 884
            -- upvalues: u70 (ref)
            u70.camera.Shard2.Enabled = true;
            task.wait(1.183);
            u70.camera.Shard2.Enabled = false;
        end);
    end;

    local v91;

    if u68 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
        u68 = true;
        v91 = false;
    else
        v91 = true;
    end;

    if not v91 then
        return;
    end;

    task.spawn(firstEvent);
end;

return v1;