-- ModuleScript: FrameShatter
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/FrameShatter

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Kit = script:WaitForChild("Kit");
local u1 = {
    Killer = 113047029082459,
    Victim = 130999674847387,
    Music = 126538148774329,
    Camera = 133433766758564,
    Kick = 136277544390464,
    BodyImpact = 92216472549198
};
local u2 = {
    Killer = 3,
    Victim = 3,
    Music = 3,
    Camera = 3,
    Kick = 3.5,
    BodyImpact = 1.25
};
local u3 = {
    Music = 2
};
local u4 = { { 395, 87797666005717 }, { 399, 93281826739499 }, { 403, 109399100274687 } };
local Color3_new_ret = Color3.new(0.6, 0.6, 0.6);
local Color3_new_ret2 = Color3.new(1, 1, 1);
local CFrame_new_ret = CFrame.new(0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0);
local u5 = {
    M1 = CFrame.new(0, 0, -8.4305) * CFrame_new_ret,
    M2 = CFrame.new(0, 0, 1.1966, 0, -1, 0, 0, 0, -1, 1, 0, 0),
    M3 = CFrame.new(0, 0, -1.1045) * CFrame_new_ret,
    M4 = CFrame.new(0, 0, -10.3583) * CFrame_new_ret,
    M5 = CFrame.new(0, 0, -10.3583) * CFrame_new_ret,
    M6 = CFrame.new(0, 0.683, 0),
    M7 = CFrame.new(0, -5.2807, 0),
    M8 = CFrame.new(0, -5.2807, 0)
};
local u6 = {
    M1 = CFrame.new(0, 0, 12.8019, 0, 0, -1, 0, 1, 0, 1, 0, 0),
    M2 = CFrame.new(0, 1.2, -3.3375, 0.4967, 0.5558, -0.6666, 0.2868, 0.6198, 0.7305, 0.8192, -0.554, 0.1485),
    M3 = CFrame.new(0, 1.2, -3.337, -0.4967, -0.5558, -0.6666, -0.2868, -0.6198, 0.7305, -0.8192, 0.554, 0.1484)
};
local u7 = { "Head", "Torso", "Right Arm", "Left Arm", "Right Leg", "Left Leg" };
local v8 = {
    CAMERA_FRAME = 213
};
local u9 = nil;

local function load() -- Line: 42
    -- upvalues: u9 (ref), Kit (copy)
    u9 = u9 or {
        meshes = require(script.Parent.KingOfCurses.Kit.Utils.ZLib.MeshEmit),
        poses = require(Kit.Afterimage.FrameData)
    };

    return u9;
end;

local function later(u10, p11) -- Line: 50
    task.delay(p11, function() -- Line: 51
        -- upvalues: u10 (copy)
        u10:Destroy();
    end);
end;

local function each(p12, p13, p14) -- Line: 54
    for _, descendant in ipairs(p12:GetDescendants()) do
        if descendant:IsA(p13) then
            p14(descendant);
        end;
    end;
end;

local function tween(p15, p16, p17, p18, p19) -- Line: 60
    -- upvalues: TweenService (copy)
    TweenService:Create(p15, TweenInfo.new(p16, p17, p18), p19):Play();
end;

local function emit(p20) -- Line: 64
    -- upvalues: each (copy)
    each(p20, "ParticleEmitter", function(u21) -- Line: 65
        if u21:HasTag("MatchGround") then
            return;
        end;

        local Attribute = u21:GetAttribute("EmitCount");
        local Attribute2 = u21:GetAttribute("EmitDuration");
        task.delay(u21:GetAttribute("EmitDelay") or 0, function() -- Line: 68
            -- upvalues: Attribute (copy), u21 (copy), Attribute2 (copy)
            if Attribute then
                u21:Emit(Attribute);
            end;

            if Attribute2 and Attribute2 > 0 then
                u21.Enabled = true;
                task.delay(Attribute2, function() -- Line: 72
                    -- upvalues: u21 (ref)
                    u21.Enabled = false;
                end);
            end;
        end);
    end);
end;

local function upright(p22) -- Line: 78
    local v23 = p22.LookVector * Vector3.new(1, 0, 1);

    return CFrame.lookAlong(p22.Position, v23.Magnitude > 0.001 and v23.Unit or Vector3.new(0, 0, -1));
end;

local function fade(p24, p25) -- Line: 83
    local v26 = {};

    for i, v in ipairs(p24.Keypoints) do
        v26[i] = NumberSequenceKeypoint.new(v.Time, v.Value + (1 - v.Value) * p25);
    end;

    return NumberSequence.new(v26);
end;

local function slide(p27, p28, p29) -- Line: 91
    return p27 * p29 / 6.931471805599453 * (1 - 2 ^ (-10 * p28 / p29));
end;

function v8.distance(u30) -- Line: 95
    local function part(p31, p32) -- Line: 97
        -- upvalues: u30 (copy)
        return p31 < u30 and (math.min(u30, p32) - p31) / 60 or 0;
    end;

    local v33 = 0 + 10.820212806667225 * (1 - 2 ^ (-10 * (u30 > 4 and ((math.min(u30, 28) - 4) / 60 or 0) or 0) / 1)) + 10.820212806667225 * (1 - 2 ^ (-10 * (u30 > 28 and ((math.min(u30, 50) - 28) / 60 or 0) or 0) / 1));
    local v34 = u30 > 50 and ((math.min(u30, 213) - 50) / 60 or 0) or 0;

    return v33 + (23 * v34 + 8.829293650240455 * (1 - 2 ^ (-10 * v34 / 0.6))) + 10 * (u30 > 213 and (math.min(u30, 350) - 213) / 60 or 0);
end;

function v8.preload() -- Line: 107
    -- upvalues: Kit (copy), u4 (copy)
    local v35 = {};

    for _, descendant in ipairs(Kit:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Decal") or (descendant:IsA("MeshPart") or (descendant:IsA("SpecialMesh") or descendant:IsA("Beam")))) then
            table.insert(v35, descendant);
        end;
    end;

    for _, v in ipairs(u4) do
        table.insert(v35, "rbxassetid://" .. v[2]);
    end;

    return v35;
end;

function v8.new(p36) -- Line: 120
    -- upvalues: load (copy), Players (copy), u1 (copy), u2 (copy), u3 (copy), each (copy), Kit (copy), u7 (copy), TweenService (copy), Color3_new_ret2 (copy), fade (copy), u6 (copy), u5 (copy), u4 (copy), Color3_new_ret (copy), RunService (copy)
    local u37 = load();
    local Killer = p36.Killer;
    local Root = p36.Root;
    local Victim = p36.Victim;
    local Participant = p36.Participant;
    local LocalPlayer = Players.LocalPlayer;
    local u38 = {};
    local Folder = Instance.new("Folder");
    Folder.Name = "FrameShatterFX";
    Folder.Parent = workspace:WaitForChild("Thrown");
    local u39 = true;
    local u40 = 0;
    local u41 = {};
    local u42 = {};
    local u43 = {};
    local u44 = nil;
    local u45 = 0;
    local u46 = 0;
    local u47 = nil;
    local u48 = nil;
    local u49 = nil;
    local u50 = nil;
    local u51 = nil;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = {
        workspace:FindFirstChild("Live"),
        workspace:FindFirstChild("Thrown"),
        Killer,
        Victim
    };

    local function at(p52, p53) -- Line: 137
        -- upvalues: u41 (copy)
        table.insert(u41, {
            frame = p52,
            run = p53
        });
    end;

    local function nearby(p54) -- Line: 141
        -- upvalues: LocalPlayer (copy), Participant (copy), Root (copy)
        local v55 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");
        local v56 = Participant;

        if v56 then
            v55 = v56;
        elseif v55 then
            v55 = (v55.Position - Root.Position).Magnitude <= p54;
        end;

        return v55;
    end;

    local function shake(p57, p58) -- Line: 146
        shared.repfire({
            Effect = "Camshake",
            Intensity = p57,
            Last = p58
        });
    end;

    local function play(p59, p60, p61) -- Line: 150
        -- upvalues: u1 (ref), Participant (copy), LocalPlayer (copy), u2 (ref), u3 (ref), u43 (copy)
        if u1[p59] == 0 or not p60 then
            return;
        end;

        local shared_sfx = shared.sfx;
        local v62 = {
            RollOffMaxDistance = 120,
            SoundId = "rbxassetid://" .. u1[p59]
        };

        if Participant then
            p60 = LocalPlayer:FindFirstChildOfClass("PlayerGui") or p60;
        end;

        v62.Parent = p60;
        v62.Volume = u2[p59] * (Participant and 0.4 or 1);
        local u63 = shared_sfx(v62);
        u63.PlaybackSpeed = u3[p59] or 1;
        u63:Play();
        task.delay(20, function() -- Line: 51
            -- upvalues: u63 (copy)
            u63:Destroy();
        end);

        if not p61 then
            table.insert(u43, u63);
        end;
    end;

    local function burst(p64, p65) -- Line: 164
        -- upvalues: u37 (copy), Folder (copy)
        u37.meshes:GroupEmit({ p64 }, p65, Folder);
    end;

    local function tintGround(p66, p67) -- Line: 168
        -- upvalues: RaycastParams_new_ret (copy)
        local v68 = workspace:Raycast(p67, Vector3.new(0, -10, 0), RaycastParams_new_ret);

        for _, v in ipairs(p66) do
            if v68 then
                v.Color = ColorSequence.new(v68.Instance.Color);
            else
                v:Destroy();
            end;
        end;
    end;

    local function named(p69, u70) -- Line: 175
        -- upvalues: each (ref)
        local u71 = {};
        each(p69, "ParticleEmitter", function(p72) -- Line: 177
            -- upvalues: u70 (copy), u71 (copy)
            if p72.Name == u70 then
                table.insert(u71, p72);
            end;
        end);

        return u71;
    end;

    local function attach(p73, p74) -- Line: 183
        -- upvalues: Folder (copy)
        local v75 = p73:Clone();
        v75:PivotTo(p74.CFrame);
        v75.Attach.Part0 = p74;
        v75.Parent = Folder;

        return v75;
    end;

    local function settle(u76, p77) -- Line: 191
        u76.Anchored = true;
        u76.Attach:Destroy();
        task.delay(p77, function() -- Line: 51
            -- upvalues: u76 (copy)
            u76:Destroy();
        end);
    end;

    local function afterimage(p78, p79) -- Line: 197
        -- upvalues: u37 (copy), Root (copy), Kit (ref), u7 (ref), Folder (copy), TweenService (ref)
        local v80 = u37.poses[p78];
        local CFrame2 = Root.CFrame;
        local v81 = CFrame2.LookVector * Vector3.new(1, 0, 1);
        local CFrame_lookAlong_ret = CFrame.lookAlong(CFrame2.Position, v81.Magnitude > 0.001 and v81.Unit or Vector3.new(0, 0, -1));
        local u82;

        if type(v80) == "table" then
            u82 = Kit.Afterimage.Pose:Clone();
            local v83 = CFrame_lookAlong_ret * v80[1];

            for i, v in ipairs(u7) do
                u82[v].CFrame = v83 * v80[i + 1];
            end;
        else
            u82 = Kit.Afterimage.ArmPose:Clone();
            u82.Arm.CFrame = CFrame_lookAlong_ret * v80;
        end;

        u82.Parent = Folder;
        local u84 = (p79 - p78) / 120;
        TweenService:Create(u82.H, TweenInfo.new(u84, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            FillTransparency = 0.875
        }):Play();
        task.delay(u84, function() -- Line: 212
            -- upvalues: u82 (ref), u84 (copy), TweenService (ref)
            if u82.Parent then
                TweenService:Create(u82.H, TweenInfo.new(u84, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    FillTransparency = 1,
                    OutlineTransparency = 1
                }):Play();
            end;
        end);
        local u85 = u82;
        task.delay(u84 * 2, function() -- Line: 51
            -- upvalues: u85 (copy)
            u85:Destroy();
        end);
    end;

    local function flashVictim() -- Line: 220
        -- upvalues: Victim (copy), Color3_new_ret2 (ref), u44 (ref), Folder (copy), TweenService (ref)
        if not Victim.Parent then
            return;
        end;

        local Highlight = Instance.new("Highlight");
        local v86 = u44.small and 0.8 or 0;
        Highlight.FillColor = Color3_new_ret2;
        Highlight.FillTransparency = v86;
        Highlight.OutlineTransparency = 1;
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
        Highlight.Adornee = Victim;
        Highlight.Parent = Folder;
        TweenService:Create(Highlight, TweenInfo.new(0.075, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            FillTransparency = 1
        }):Play();
        task.delay(0.075, function() -- Line: 51
            -- upvalues: Highlight (copy)
            Highlight:Destroy();
        end);
    end;

    local function stopBarrage() -- Line: 231
        -- upvalues: u44 (ref), each (ref)
        if not u44 then
            return;
        end;

        each(u44.model, "ParticleEmitter", function(p87) -- Line: 233
            p87.Enabled = false;
        end);
        each(u44.model, "Beam", function(p88) -- Line: 234
            p88.Enabled = false;
        end);
        local model = u44.model;
        task.delay(3, function() -- Line: 51
            -- upvalues: model (copy)
            model:Destroy();
        end);
        u44 = nil;
    end;

    local function startBarrage(p89) -- Line: 239
        -- upvalues: stopBarrage (copy), Kit (ref), each (ref), fade (ref), Root (copy), Folder (copy), u44 (ref), u45 (ref)
        stopBarrage();
        local v90 = Kit.Barrage.Barrage:Clone();

        if p89 then
            v90:ScaleTo(0.5);
            v90.MainStuff.Ground:Destroy();
            v90.Primary.A1:Destroy();
            v90.Primary.A2:Destroy();
            each(v90, "ParticleEmitter", function(p91) -- Line: 247
                -- upvalues: fade (ref)
                p91.Transparency = fade(p91.Transparency, 0.55);
            end);
        end;

        v90:PivotTo(Root.CFrame);
        v90.Attach.Part0 = Root;
        v90.Parent = Folder;
        each(v90, "ParticleEmitter", function(u92) -- Line: 65
            if u92:HasTag("MatchGround") then
                return;
            end;

            local Attribute = u92:GetAttribute("EmitCount");
            local Attribute2 = u92:GetAttribute("EmitDuration");
            task.delay(u92:GetAttribute("EmitDelay") or 0, function() -- Line: 68
                -- upvalues: Attribute (copy), u92 (copy), Attribute2 (copy)
                if Attribute then
                    u92:Emit(Attribute);
                end;

                if Attribute2 and Attribute2 > 0 then
                    u92.Enabled = true;
                    task.delay(Attribute2, function() -- Line: 72
                        -- upvalues: u92 (ref)
                        u92.Enabled = false;
                    end);
                end;
            end);
        end);
        u44 = {
            model = v90,
            small = p89
        };
        u45 = 0;
    end;

    local function slash() -- Line: 257
        -- upvalues: u44 (ref), Kit (ref), u6 (ref), u37 (copy), Folder (copy), flashVictim (copy)
        local Pivot = u44.model:GetPivot();

        for _, v in ipairs({ "M1", "M2", "M3" }) do
            local v93 = v == "M1" and not u44.small and CFrame.Angles(math.random(-45, 45), 0, 0) or CFrame.Angles(math.random(-45, 45), math.random(-45, 45), (function() -- Line: 260, Name: r
                return math.random(-45, 45);
            end)());
            local v94;

            if u44.small then
                v94 = v .. "Small" or v;
            else
                v94 = v;
            end;

            u37.meshes:GroupEmit({ Kit.Barrage[v94] }, Pivot * (u44.small and CFrame.identity or u6[v]) * v93, Folder);
        end;

        flashVictim();
    end;

    local function punch() -- Line: 268
        -- upvalues: Root (copy), Kit (ref), Folder (copy), tintGround (copy), each (ref), u5 (ref), u37 (copy), LocalPlayer (copy), Participant (copy)
        local CFrame2 = Root.CFrame;
        local v95 = CFrame2.LookVector * Vector3.new(1, 0, 1);
        local CFrame_lookAlong_ret = CFrame.lookAlong(CFrame2.Position, v95.Magnitude > 0.001 and v95.Unit or Vector3.new(0, 0, -1));
        local u96 = Kit.HeavyPunch:Clone();
        u96:PivotTo(CFrame_lookAlong_ret);
        u96.Parent = Folder;
        local u97 = {};
        local u98 = "Dust";
        each(u96.Primary.Smoke, "ParticleEmitter", function(p99) -- Line: 177
            -- upvalues: u98 (copy), u97 (copy)
            if p99.Name == u98 then
                table.insert(u97, p99);
            end;
        end);
        tintGround(u97, CFrame_lookAlong_ret.Position);
        each(u96, "ParticleEmitter", function(u100) -- Line: 65
            if u100:HasTag("MatchGround") then
                return;
            end;

            local Attribute = u100:GetAttribute("EmitCount");
            local Attribute2 = u100:GetAttribute("EmitDuration");
            task.delay(u100:GetAttribute("EmitDelay") or 0, function() -- Line: 68
                -- upvalues: Attribute (copy), u100 (copy), Attribute2 (copy)
                if Attribute then
                    u100:Emit(Attribute);
                end;

                if Attribute2 and Attribute2 > 0 then
                    u100.Enabled = true;
                    task.delay(Attribute2, function() -- Line: 72
                        -- upvalues: u100 (ref)
                        u100.Enabled = false;
                    end);
                end;
            end);
        end);
        task.delay(3, function() -- Line: 51
            -- upvalues: u96 (copy)
            u96:Destroy();
        end);

        for i, v in pairs(u5) do
            u37.meshes:GroupEmit({ Kit.HeavyPunchMeshes[i] }, CFrame_lookAlong_ret * v, Folder);
        end;

        local v101 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");
        local v102 = Participant;

        if v102 then
            v101 = v102;
        elseif v101 then
            v101 = (v101.Position - Root.Position).Magnitude <= 20;
        end;

        if v101 then
            shared.repfire({
                Effect = "Camshake",
                Intensity = 4,
                Last = nil
            });
        end;
    end;

    local function emitCamera() -- Line: 280
        -- upvalues: u48 (ref), u38 (copy), u40 (ref), Kit (ref), Folder (copy), each (ref)
        if u48 or (not u38.cameraPart or u40 >= 407) then
            return;
        end;

        local cameraPart = u38.cameraPart;
        local v103 = Kit.CamFX:Clone();
        v103:PivotTo(cameraPart.CFrame);
        v103.Attach.Part0 = cameraPart;
        v103.Parent = Folder;
        u48 = v103;
        u48.Transparency = 1;
        each(u48, "ParticleEmitter", function(u104) -- Line: 65
            if u104:HasTag("MatchGround") then
                return;
            end;

            local Attribute = u104:GetAttribute("EmitCount");
            local Attribute2 = u104:GetAttribute("EmitDuration");
            task.delay(u104:GetAttribute("EmitDelay") or 0, function() -- Line: 68
                -- upvalues: Attribute (copy), u104 (copy), Attribute2 (copy)
                if Attribute then
                    u104:Emit(Attribute);
                end;

                if Attribute2 and Attribute2 > 0 then
                    u104.Enabled = true;
                    task.delay(Attribute2, function() -- Line: 72
                        -- upvalues: u104 (ref)
                        u104.Enabled = false;
                    end);
                end;
            end);
        end);
    end;

    local function startLook() -- Line: 287
        -- upvalues: u49 (ref), TweenService (ref)
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
        ColorCorrectionEffect.Name = "FrameShatterLook";
        ColorCorrectionEffect.Brightness = 0.12;
        local DepthOfFieldEffect = Instance.new("DepthOfFieldEffect");
        DepthOfFieldEffect.Name = "FrameShatterFocus";
        DepthOfFieldEffect.FarIntensity = 0.75;
        DepthOfFieldEffect.NearIntensity = 0.75;
        DepthOfFieldEffect.FocusDistance = 0.05;
        DepthOfFieldEffect.InFocusRadius = 10;
        ColorCorrectionEffect.Parent = workspace_CurrentCamera;
        DepthOfFieldEffect.Parent = workspace_CurrentCamera;
        u49 = { ColorCorrectionEffect, DepthOfFieldEffect };
        task.delay(8, function() -- Line: 51
            -- upvalues: ColorCorrectionEffect (copy)
            ColorCorrectionEffect:Destroy();
        end);
        task.delay(8, function() -- Line: 51
            -- upvalues: DepthOfFieldEffect (copy)
            DepthOfFieldEffect:Destroy();
        end);
        TweenService:Create(ColorCorrectionEffect, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Contrast = 0.05,
            Saturation = 0.35,
            Brightness = 0
        }):Play();
    end;

    local function buildGui() -- Line: 303
        -- upvalues: u50 (ref), u51 (ref), u4 (ref), Color3_new_ret (ref), LocalPlayer (copy)
        u50 = Instance.new("ScreenGui");
        u50.Name = "FrameShatterOverlay";
        u50.IgnoreGuiInset = true;
        u50.ScreenInsets = Enum.ScreenInsets.None;
        u50.ResetOnSpawn = false;
        u50.DisplayOrder = 1000;
        u51 = {};

        for i, v in ipairs(u4) do
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Size = UDim2.fromOffset(2, 2);
            ImageLabel.ImageTransparency = 0.99;
            ImageLabel.ImageColor3 = Color3_new_ret;
            ImageLabel.ScaleType = Enum.ScaleType.Crop;
            ImageLabel.Image = "rbxassetid://" .. v[2];
            ImageLabel.ZIndex = i;
            ImageLabel.Parent = u50;
            u51[i] = ImageLabel;
        end;

        u50.Parent = LocalPlayer:FindFirstChildOfClass("PlayerGui");
        local u105 = u50;
        task.delay(8, function() -- Line: 51
            -- upvalues: u105 (copy)
            u105:Destroy();
        end);
    end;

    local function kickFlash() -- Line: 327
        -- upvalues: u50 (ref), u51 (ref), Color3_new_ret2 (ref), TweenService (ref)
        if not u50 then
            return;
        end;

        for _, v in ipairs(u51) do
            v:Destroy();
        end;

        u51 = {};
        local Frame = Instance.new("Frame");
        Frame.Size = UDim2.fromScale(1, 1);
        Frame.BackgroundColor3 = Color3_new_ret2;
        Frame.BackgroundTransparency = 0.7;
        Frame.BorderSizePixel = 0;
        Frame.Parent = u50;
        TweenService:Create(Frame, TweenInfo.new(0.35, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        }):Play();
        local u106 = u50;
        task.delay(0.4, function() -- Line: 51
            -- upvalues: u106 (copy)
            u106:Destroy();
        end);
        u50 = nil;
    end;

    local function watchBody() -- Line: 342
        -- upvalues: Victim (copy), RunService (ref), RaycastParams_new_ret (copy), Kit (ref), play (copy), Participant (copy)
        local Torso = Victim:FindFirstChild("Torso");

        if not Torso then
            return;
        end;

        local os_clock_ret = os.clock();
        local u107 = nil;
        u107 = RunService.Heartbeat:Connect(function() -- Line: 346
            -- upvalues: os_clock_ret (copy), Torso (copy), u107 (ref), RaycastParams_new_ret (ref), Kit (ref), play (ref), Participant (ref)
            local v108 = os.clock() - os_clock_ret;

            if v108 > 6 or not Torso:IsDescendantOf(workspace) then
                u107:Disconnect();

                return;
            end;

            if v108 < 0.4 then
                return;
            end;

            local AssemblyLinearVelocity = Torso.AssemblyLinearVelocity;
            local math_clamp_ret = math.clamp(AssemblyLinearVelocity.X, -5.3, 5.3);
            local math_clamp_ret2 = math.clamp(AssemblyLinearVelocity.Y, -5.3, 5.3);
            local math_clamp_ret3 = math.clamp(AssemblyLinearVelocity.Z, -5.3, 5.3);
            local Vector3_new_ret = Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret3);
            local v109 = workspace:Raycast(Torso.Position, Vector3_new_ret, RaycastParams_new_ret);

            if not v109 then
                return;
            end;

            u107:Disconnect();
            local Part = Instance.new("Part");
            Part.Name = "FrameShatterImpact";
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.Transparency = 1;
            Part.Size = Vector3.new(1, 1, 1);
            Part.Position = v109.Position;
            Part.Parent = workspace.Thrown;
            task.delay(4, function() -- Line: 51
                -- upvalues: Part (copy)
                Part:Destroy();
            end);

            for _, child in ipairs(Kit.ImpactSmokeBig:GetChildren()) do
                local v110 = child:Clone();
                v110.Color = ColorSequence.new(v109.Instance.Color);
                v110.Parent = Part;
                v110:Emit(30);
            end;

            play("BodyImpact", Part, true);

            if Participant then
                shared.repfire({
                    Effect = "Camshake",
                    Intensity = 4,
                    Last = nil
                });
            end;
        end);
    end;

    table.insert(u41, {
        frame = 0,

        run = function() -- Line: 374
            -- upvalues: play (copy), Root (copy), Victim (copy), afterimage (copy)
            play("Killer", Root);
            play("Victim", Victim:FindFirstChild("HumanoidRootPart"));
            play("Music", Root);
            afterimage(0, 5);
        end
    });
    table.insert(u41, {
        frame = 4,
        run = punch
    });
    table.insert(u41, {
        frame = 5,

        run = function() -- Line: 381
            -- upvalues: afterimage (copy)
            afterimage(5, 28);
        end
    });
    table.insert(u41, {
        frame = 28,
        run = punch
    });
    table.insert(u41, {
        frame = 29,

        run = function() -- Line: 383
            -- upvalues: afterimage (copy)
            afterimage(29, 56);
        end
    });
    table.insert(u41, {
        frame = 50,

        run = function() -- Line: 384
            -- upvalues: stopBarrage (copy), Kit (ref), Root (copy), Folder (copy), each (ref), u44 (ref), u45 (ref), Participant (copy)
            stopBarrage();
            local v111 = Kit.Barrage.Barrage:Clone();
            v111:PivotTo(Root.CFrame);
            v111.Attach.Part0 = Root;
            v111.Parent = Folder;
            each(v111, "ParticleEmitter", function(u112) -- Line: 65
                if u112:HasTag("MatchGround") then
                    return;
                end;

                local Attribute = u112:GetAttribute("EmitCount");
                local Attribute2 = u112:GetAttribute("EmitDuration");
                task.delay(u112:GetAttribute("EmitDelay") or 0, function() -- Line: 68
                    -- upvalues: Attribute (copy), u112 (copy), Attribute2 (copy)
                    if Attribute then
                        u112:Emit(Attribute);
                    end;

                    if Attribute2 and Attribute2 > 0 then
                        u112.Enabled = true;
                        task.delay(Attribute2, function() -- Line: 72
                            -- upvalues: u112 (ref)
                            u112.Enabled = false;
                        end);
                    end;
                end);
            end);
            u44 = {
                small = false,
                model = v111
            };
            u45 = 0;

            if Participant then
                shared.repfire({
                    Effect = "Camshake",
                    Intensity = 4,
                    Last = nil
                });
            end;
        end
    });
    local u113 = nil;

    for i = 57, 189, 3 do
        table.insert(u41, {
            frame = i,

            run = function() -- Line: 389
                -- upvalues: afterimage (copy), i (copy)
                afterimage(i, i + 10);
            end
        });
        local _ = i;
    end;

    table.insert(u41, {
        frame = 213,

        run = function() -- Line: 391
            -- upvalues: Victim (copy), Kit (ref), u42 (copy), Participant (copy), play (copy), Root (copy), startBarrage (copy), startLook (copy), buildGui (copy), u48 (ref), u38 (copy), u40 (ref), Folder (copy), each (ref)
            for i, v in pairs({
                Head = "H",
                Torso = "T"
            }) do
                local v114 = Victim:FindFirstChild(i);

                if v114 then
                    local u115 = Kit[v]:Clone();
                    u115.Parent = v114;
                    table.insert(u42, u115);
                    task.delay(8, function() -- Line: 51
                        -- upvalues: u115 (copy)
                        u115:Destroy();
                    end);
                end;
            end;

            if not Participant then
                return;
            end;

            play("Camera", Root);
            startBarrage(true);
            startLook();
            buildGui();

            if not u48 and u38.cameraPart then
                if u40 >= 407 then
                    return;
                end;

                local cameraPart = u38.cameraPart;
                local v116 = Kit.CamFX:Clone();
                v116:PivotTo(cameraPart.CFrame);
                v116.Attach.Part0 = cameraPart;
                v116.Parent = Folder;
                u48 = v116;
                u48.Transparency = 1;
                each(u48, "ParticleEmitter", function(u117) -- Line: 65
                    if u117:HasTag("MatchGround") then
                        return;
                    end;

                    local Attribute = u117:GetAttribute("EmitCount");
                    local Attribute2 = u117:GetAttribute("EmitDuration");
                    task.delay(u117:GetAttribute("EmitDelay") or 0, function() -- Line: 68
                        -- upvalues: Attribute (copy), u117 (copy), Attribute2 (copy)
                        if Attribute then
                            u117:Emit(Attribute);
                        end;

                        if Attribute2 and Attribute2 > 0 then
                            u117.Enabled = true;
                            task.delay(Attribute2, function() -- Line: 72
                                -- upvalues: u117 (ref)
                                u117.Enabled = false;
                            end);
                        end;
                    end);
                end);
            end;
        end
    });

    for i = 213, 345, 3 do
        table.insert(u41, {
            frame = i,

            run = function() -- Line: 409
                -- upvalues: afterimage (copy), i (copy)
                afterimage(i, i + 10);
            end
        });
        local _ = i;
    end;

    table.insert(u41, {
        frame = 350,

        run = function() -- Line: 411
            -- upvalues: stopBarrage (copy), u42 (copy)
            stopBarrage();

            for _, v in ipairs(u42) do
                v.Enabled = false;
                task.delay(1, function() -- Line: 51
                    -- upvalues: v (copy)
                    v:Destroy();
                end);
            end;

            table.clear(u42);
        end
    });
    table.insert(u41, {
        frame = 395,

        run = function() -- Line: 419
            -- upvalues: u47 (ref), Kit (ref), Root (copy), Folder (copy), tintGround (copy), each (ref), TweenService (ref), afterimage (copy)
            local v118 = Root;
            local v119 = Kit.Contact:Clone();
            v119:PivotTo(v118.CFrame);
            v119.Attach.Part0 = v118;
            v119.Parent = Folder;
            u47 = v119;
            local u120 = {};
            local u121 = "Dust";
            each(u47, "ParticleEmitter", function(p122) -- Line: 177
                -- upvalues: u121 (copy), u120 (copy)
                if p122.Name == u121 then
                    table.insert(u120, p122);
                end;
            end);
            tintGround(u120, Root.Position);
            each(u47, "ParticleEmitter", function(p123) -- Line: 422
                -- upvalues: TweenService (ref)
                p123:Emit(p123:GetAttribute("EmitCount") or 1);
                TweenService:Create(p123, TweenInfo.new(0.1, Enum.EasingStyle.Cubic, Enum.EasingDirection.In), {
                    TimeScale = 0.1
                }):Play();
            end);
            afterimage(395, 428);
        end
    });

    for i, v in ipairs(u4) do
        table.insert(u41, {
            frame = v[1],

            run = function() -- Line: 429
                -- upvalues: u51 (ref), i (copy)
                local v124 = u51 and u51[i];

                if not v124 then
                    return;
                end;

                v124.Size = UDim2.fromScale(1, 1);
                v124.ImageTransparency = 0;
            end
        });
    end;

    table.insert(u41, {
        frame = 403,

        run = function() -- Line: 436
            -- upvalues: afterimage (copy)
            afterimage(403, 436);
        end
    });
    table.insert(u41, {
        frame = 407,

        run = function() -- Line: 437
            -- upvalues: Root (copy), Kit (ref), tintGround (copy), Folder (copy), each (ref), play (copy), u37 (copy), RaycastParams_new_ret (copy), Players (ref), Killer (copy), kickFlash (copy), LocalPlayer (copy), Participant (copy), u47 (ref), TweenService (ref), u48 (ref), Victim (copy), RunService (ref)
            local CFrame2 = Root.CFrame;
            local v125 = CFrame2.LookVector * Vector3.new(1, 0, 1);
            local v126 = CFrame.lookAlong(CFrame2.Position, v125.Magnitude > 0.001 and v125.Unit or Vector3.new(0, 0, -1)) * CFrame.new(0, 0, -4) * CFrame.Angles(0, 3.141592653589793, 0) * CFrame.Angles(-0.2094, 0, 0);
            local u127 = Kit.Release:Clone();
            u127:PivotTo(v126);
            local v128 = {};

            for _, v in ipairs({ u127.G.Part, u127.G.Part.G }) do
                for _, child in ipairs(v:GetChildren()) do
                    if child:IsA("ParticleEmitter") and child.Name:match("^S%d?$") then
                        table.insert(v128, child);
                    end;
                end;
            end;

            tintGround(v128, v126.Position);
            u127.Parent = Folder;
            each(u127, "ParticleEmitter", function(u129) -- Line: 65
                if u129:HasTag("MatchGround") then
                    return;
                end;

                local Attribute = u129:GetAttribute("EmitCount");
                local Attribute2 = u129:GetAttribute("EmitDuration");
                task.delay(u129:GetAttribute("EmitDelay") or 0, function() -- Line: 68
                    -- upvalues: Attribute (copy), u129 (copy), Attribute2 (copy)
                    if Attribute then
                        u129:Emit(Attribute);
                    end;

                    if Attribute2 and Attribute2 > 0 then
                        u129.Enabled = true;
                        task.delay(Attribute2, function() -- Line: 72
                            -- upvalues: u129 (ref)
                            u129.Enabled = false;
                        end);
                    end;
                end);
            end);
            task.delay(5, function() -- Line: 51
                -- upvalues: u127 (copy)
                u127:Destroy();
            end);
            play("Kick", u127.Primary, true);
            local _, v130 = u37.meshes:GroupEmit(Kit.ReleaseMeshes:GetChildren(), v126 * CFrame.Angles(0, 3.141592653589793, 0), Folder);

            for _, v in ipairs(v130) do
                task.delay(3, function() -- Line: 51
                    -- upvalues: v (copy)
                    v:Destroy();
                end);
            end;

            local v131 = workspace:Raycast(v126.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);

            if v131 then
                shared.repfire({
                    Effect = "Ground Crater",
                    Seed = math.random(1, 2000000000),
                    start = v131.Position + Vector3.new(0, 0.1, 0),
                    ["end"] = Vector3.new(0, -14, 0),
                    amount = 9,
                    size = 2,
                    sizemult = 1.6,
                    dontcollide = Players:GetPlayerFromCharacter(Killer),
                    nosound = true
                });
            end;

            kickFlash();
            local v132 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");
            local v133 = Participant;

            if v133 then
                v132 = v133;
            elseif v132 then
                v132 = (v132.Position - Root.Position).Magnitude <= 25;
            end;

            if v132 then
                shared.repfire({
                    Effect = "Camshake",
                    Intensity = 4,
                    Last = nil
                });
            end;

            if u47 then
                each(u47, "ParticleEmitter", function(p134) -- Line: 471
                    -- upvalues: TweenService (ref)
                    TweenService:Create(p134, TweenInfo.new(0.03, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                        TimeScale = 1
                    }):Play();
                end);
                local u135 = u47;
                u135.Anchored = true;
                u135.Attach:Destroy();
                task.delay(3.5, function() -- Line: 51
                    -- upvalues: u135 (copy)
                    u135:Destroy();
                end);
                u47 = nil;
            end;

            if u48 then
                local u136 = u48;
                u136.Anchored = true;
                u136.Attach:Destroy();
                task.delay(2, function() -- Line: 51
                    -- upvalues: u136 (copy)
                    u136:Destroy();
                end);
            end;

            local Torso = Victim:FindFirstChild("Torso");

            if not Torso then
                return;
            end;

            local os_clock_ret = os.clock();
            local u137 = nil;
            u137 = RunService.Heartbeat:Connect(function() -- Line: 346
                -- upvalues: os_clock_ret (copy), Torso (copy), u137 (ref), RaycastParams_new_ret (ref), Kit (ref), play (ref), Participant (ref)
                local v138 = os.clock() - os_clock_ret;

                if v138 > 6 or not Torso:IsDescendantOf(workspace) then
                    u137:Disconnect();

                    return;
                end;

                if v138 < 0.4 then
                    return;
                end;

                local AssemblyLinearVelocity = Torso.AssemblyLinearVelocity;
                local math_clamp_ret = math.clamp(AssemblyLinearVelocity.X, -5.3, 5.3);
                local math_clamp_ret2 = math.clamp(AssemblyLinearVelocity.Y, -5.3, 5.3);
                local math_clamp_ret3 = math.clamp(AssemblyLinearVelocity.Z, -5.3, 5.3);
                local Vector3_new_ret = Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret3);
                local v139 = workspace:Raycast(Torso.Position, Vector3_new_ret, RaycastParams_new_ret);

                if not v139 then
                    return;
                end;

                u137:Disconnect();
                local Part = Instance.new("Part");
                Part.Name = "FrameShatterImpact";
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.Transparency = 1;
                Part.Size = Vector3.new(1, 1, 1);
                Part.Position = v139.Position;
                Part.Parent = workspace.Thrown;
                task.delay(4, function() -- Line: 51
                    -- upvalues: Part (copy)
                    Part:Destroy();
                end);

                for _, child in ipairs(Kit.ImpactSmokeBig:GetChildren()) do
                    local v140 = child:Clone();
                    v140.Color = ColorSequence.new(v139.Instance.Color);
                    v140.Parent = Part;
                    v140:Emit(30);
                end;

                play("BodyImpact", Part, true);

                if Participant then
                    shared.repfire({
                        Effect = "Camshake",
                        Intensity = 4,
                        Last = nil
                    });
                end;
            end);
        end
    });
    table.sort(u41, function(p141, p142) -- Line: 480
        return p141.frame < p142.frame;
    end);

    function u38.attachCamera(p143) -- Line: 482
        -- upvalues: u38 (copy), u48 (ref), u40 (ref), Kit (ref), Folder (copy), each (ref)
        u38.cameraPart = p143:FindFirstChild("CamPart");

        if not u48 and u38.cameraPart then
            if u40 >= 407 then
                return;
            end;

            local cameraPart = u38.cameraPart;
            local v144 = Kit.CamFX:Clone();
            v144:PivotTo(cameraPart.CFrame);
            v144.Attach.Part0 = cameraPart;
            v144.Parent = Folder;
            u48 = v144;
            u48.Transparency = 1;
            each(u48, "ParticleEmitter", function(u145) -- Line: 65
                if u145:HasTag("MatchGround") then
                    return;
                end;

                local Attribute = u145:GetAttribute("EmitCount");
                local Attribute2 = u145:GetAttribute("EmitDuration");
                task.delay(u145:GetAttribute("EmitDelay") or 0, function() -- Line: 68
                    -- upvalues: Attribute (copy), u145 (copy), Attribute2 (copy)
                    if Attribute then
                        u145:Emit(Attribute);
                    end;

                    if Attribute2 and Attribute2 > 0 then
                        u145.Enabled = true;
                        task.delay(Attribute2, function() -- Line: 72
                            -- upvalues: u145 (ref)
                            u145.Enabled = false;
                        end);
                    end;
                end);
            end);
        end;
    end;

    local u146 = 1;

    function u38.update(p147) -- Line: 488
        -- upvalues: u39 (ref), u40 (ref), u41 (copy), u146 (ref), u44 (ref), u45 (ref), slash (copy), Participant (copy), u46 (ref)
        if not u39 then
            return;
        end;

        u40 = p147;

        while u41[u146] and u41[u146].frame <= p147 do
            local v148 = u41[u146];
            u146 = u146 + 1;

            if p147 - v148.frame <= 30 then
                local success, result = pcall(v148.run);

                if not success then
                    warn("[Frame Shatter] " .. tostring(result));
                end;
            end;
        end;

        local os_clock_ret = os.clock();

        if u44 and u45 <= os_clock_ret then
            u45 = os_clock_ret + 0.1;
            slash();
        end;

        if Participant and (p147 >= 62 and (p147 < 213 and u46 <= os_clock_ret)) then
            u46 = os_clock_ret + 0.2;
            shared.repfire({
                Effect = "Camshake",
                Intensity = 0.1,
                Last = 0.2
            });
        end;
    end;

    function u38.clearLook() -- Line: 510
        -- upvalues: u49 (ref)
        if not u49 then
            return;
        end;

        for _, v in ipairs(u49) do
            v:Destroy();
        end;

        u49 = nil;
    end;

    function u38.fadeLook(p149) -- Line: 516
        -- upvalues: u49 (ref), u113 (ref), TweenService (ref), u38 (copy)
        if not u49 or u113 then
            return;
        end;

        u113 = true;
        TweenService:Create(u49[1], TweenInfo.new(p149, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Brightness = 0,
            Contrast = 0,
            Saturation = 0
        }):Play();
        TweenService:Create(u49[2], TweenInfo.new(p149, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            FarIntensity = 0,
            NearIntensity = 0
        }):Play();
        task.delay(p149, u38.clearLook);
    end;

    function u38.stop(p150) -- Line: 524
        -- upvalues: u39 (ref), stopBarrage (copy), u40 (ref), u43 (copy), TweenService (ref), u42 (copy), u50 (ref), u38 (copy), Folder (copy)
        if not u39 then
            return;
        end;

        u39 = false;
        stopBarrage();

        if u40 < 395 then
            for _, v in ipairs(u43) do
                if v.Parent then
                    TweenService:Create(v, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                        Volume = 0
                    }):Play();
                end;

                task.delay(0.25, function() -- Line: 51
                    -- upvalues: v (copy)
                    v:Destroy();
                end);
            end;
        end;

        for _, v in ipairs(u42) do
            v:Destroy();
        end;

        table.clear(u42);

        if u50 then
            u50:Destroy();
            u50 = nil;
        end;

        if p150 then
            u38.clearLook();
            Folder:Destroy();

            return;
        end;

        local u151 = Folder;
        task.delay(6, function() -- Line: 51
            -- upvalues: u151 (copy)
            u151:Destroy();
        end);
    end;

    return u38;
end;

return v8;