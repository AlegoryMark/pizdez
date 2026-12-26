-- ModuleScript: 7 Page
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/7 Page

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
local _ = libraryNew.PlayAttachment;
local _ = libraryNew.Maid;
local _ = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local _ = libraryNew.dtwait;
local _ = libraryNew.EFP;
local _ = libraryNew.PlayMesh;
local _ = libraryNew.Impact;
local _ = libraryNew.GlassLight;
local _ = libraryNew.RaiseZIndex;
local _ = libraryNew.Able;
local _ = libraryNew.LifeScale;
local _ = libraryNew.QuickFX;
local _ = libraryNew.QuickWeld;
local _ = libraryNew.Yield;
local _ = libraryNew.ProcessPart;
local _ = libraryNew.WeldObject;
local _ = libraryNew.Bezier;
local v2 = {};
v2.__index = v2;
Random.new();
game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local Players = game:GetService("Players");
local Lighting = game:GetService("Lighting");
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local _ = game.Workspace.CurrentCamera;
local MeshControl = require(script.Parent.MeshControl);
local u3 = workspace:FindFirstChild("Thrown") or (workspace:FindFirstChild("Effects") or workspace);
local script_vfx = script.vfx;
local u4 = {};
local u5 = {};
local u6 = {};
local u7 = {};
local u8 = {};
local u9 = {};

local function delaytask(p10, u11) -- Line: 53
    -- upvalues: u7 (copy)
    local u12 = nil;
    u12 = task.delay(p10 or 0, function() -- Line: 55
        -- upvalues: u7 (ref), u12 (ref), u11 (copy)
        local table_find_ret = table.find(u7, u12);

        if table_find_ret then
            table.remove(u7, table_find_ret);
        end;

        u11();
    end);
    table.insert(u7, u12);

    return u12;
end;

local function spawntask(u13) -- Line: 68
    -- upvalues: u7 (copy)
    local u14 = nil;
    u14 = task.spawn(function() -- Line: 70
        -- upvalues: u7 (ref), u14 (ref), u13 (copy)
        local table_find_ret = table.find(u7, u14);

        if table_find_ret then
            table.remove(u7, table_find_ret);
        end;

        u13();
    end);
    table.insert(u7, u14);

    return u14;
end;

local u15 = {};
local u16 = {};
local u17 = {};
local u18 = {
    CameraBeam1 = { {
            LightEmission = 0
        }, {
            LightEmission = 1
        } },
    CameraBeam2 = { {
            LightEmission = 0.25
        }, {
            LightEmission = 1
        } },
    ShadowBeam1 = { {
            LightEmission = 1
        }, {
            LightEmission = 0
        }, {
            LightEmission = 0
        }, {
            LightEmission = 0.786
        }, {
            LightEmission = 1
        } },
    ShadowBeam2 = { {
            LightEmission = 1
        }, {
            LightEmission = 0
        }, {
            LightEmission = 0
        }, {
            LightEmission = 0.786
        }, {
            LightEmission = 1
        } },
    ShadowBeam3 = { {
            LightEmission = 1
        }, {
            LightEmission = 0
        }, {
            LightEmission = 0
        }, {
            LightEmission = 0.786
        }, {
            LightEmission = 1
        } },
    ColorCorrelation = {
        {
            Brightness = 0,
            Contrast = 0,
            Saturation = 0,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = -0.5,
            Contrast = 0.2,
            Saturation = 0.25,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = 0.2
        },
        {
            Brightness = 0
        },
        {
            Contrast = 0.2,
            Saturation = 0.25,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Contrast = 555,
            Saturation = -1
        },
        {
            Contrast = -21555,
            TintColor = Color3.fromRGB(11, 255, 0)
        },
        {
            Contrast = 25
        },
        {
            Contrast = -5
        },
        {
            Contrast = 0.25,
            Saturation = -1,
            TintColor = Color3.fromRGB(11, 255, 0)
        },
        {
            Contrast = 0.2,
            Saturation = 0.25
        },
        {
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = 0
        },
        {
            Brightness = 0.2
        },
        {
            Brightness = 0.15
        },
        {
            Brightness = 0
        },
        {
            Brightness = 0,
            Contrast = 0.2,
            Saturation = 0.25,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = 0.15,
            Contrast = 0.45,
            Saturation = 0.5,
            TintColor = Color3.fromRGB(255, 213, 135)
        },
        {
            TintColor = Color3.fromRGB(255, 213, 135)
        },
        {
            Contrast = 0,
            Saturation = 0.2
        },
        {
            Brightness = 0,
            Contrast = 0.2,
            Saturation = 0.5
        },
        {
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = -0.25
        },
        {
            Contrast = 0.8
        },
        {
            Brightness = -0.05
        },
        {
            Contrast = 0.8,
            Saturation = 0.5
        },
        {
            Brightness = 0
        },
        {
            Contrast = 0.2,
            Saturation = 0.5
        },
        {
            Brightness = 0,
            Contrast = 0.2,
            Saturation = 0.5,
            TintColor = Color3.fromRGB(255, 213, 135)
        },
        {
            Contrast = 0.5,
            Saturation = 0.4
        },
        {
            Contrast = 0.5
        },
        {
            Contrast = 1,
            Saturation = 0.4
        },
        {
            Brightness = 0,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Contrast = 0.15,
            Saturation = 0.9
        },
        {
            Brightness = 0.5
        },
        {
            TintColor = Color3.fromRGB(255, 222, 157)
        },
        {
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = 0
        },
        {
            Brightness = 0,
            Contrast = 0.15,
            Saturation = 0.9,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = -0.005,
            Contrast = 0.7,
            Saturation = -0.7,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = -0.005,
            Contrast = 0.7,
            Saturation = -0.7,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = 0.35,
            Contrast = 0.15,
            Saturation = 0.4,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Contrast = 0.8
        },
        {
            Brightness = 0.35
        },
        {
            Brightness = -0.005
        },
        {
            Contrast = 0.25
        },
        {
            Brightness = -0.005,
            Contrast = 0.25,
            Saturation = 0.4,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = 0,
            Contrast = 0,
            Saturation = 0,
            TintColor = Color3.fromRGB(255, 255, 255)
        }
    },
    WindBeam = { {
            TextureSpeed = 3
        }, {
            TextureSpeed = 3
        }, {
            TextureSpeed = 0
        } },
    WindBeam1 = { {
            TextureSpeed = 3
        }, {
            TextureSpeed = 3
        }, {
            TextureSpeed = 0
        } },
    WindBeam2 = { {
            TextureSpeed = 3
        }, {
            TextureSpeed = 3
        }, {
            TextureSpeed = 0
        } },
    WindBeam3 = { {
            TextureSpeed = 3
        }, {
            TextureSpeed = 3
        }, {
            TextureSpeed = 0
        } },
    WindBeam4 = { {
            TextureSpeed = 5
        }, {
            TextureSpeed = 5
        }, {
            TextureSpeed = 0
        } },
    WindBeam5 = { {
            TextureSpeed = 2.656
        }, {
            TextureSpeed = 2.656
        }, {
            TextureSpeed = 0
        } },
    WindBeam6 = { {
            TextureSpeed = 2.656
        }, {
            TextureSpeed = 2.656
        }, {
            TextureSpeed = 0
        } },
    WindBeam7 = { {
            TextureSpeed = 5
        }, {
            TextureSpeed = 5
        }, {
            TextureSpeed = 0
        } }
};
local u19 = {
    CameraBeam1 = { TweenInfo.new(3.966, Enum.EasingStyle.Linear), TweenInfo.new(4.783, Enum.EasingStyle.Linear) },
    CameraBeam2 = { TweenInfo.new(3.966, Enum.EasingStyle.Linear), TweenInfo.new(4.783, Enum.EasingStyle.Linear) },
    ShadowBeam1 = {
        TweenInfo.new(2.316, Enum.EasingStyle.Linear),
        TweenInfo.new(2.866, Enum.EasingStyle.Linear),
        TweenInfo.new(4.516, Enum.EasingStyle.Linear),
        TweenInfo.new(5, Enum.EasingStyle.Linear),
        TweenInfo.new(5.3, Enum.EasingStyle.Linear)
    },
    ShadowBeam2 = {
        TweenInfo.new(2.316, Enum.EasingStyle.Linear),
        TweenInfo.new(2.866, Enum.EasingStyle.Linear),
        TweenInfo.new(4.516, Enum.EasingStyle.Linear),
        TweenInfo.new(5, Enum.EasingStyle.Linear),
        TweenInfo.new(5.3, Enum.EasingStyle.Linear)
    },
    ShadowBeam3 = {
        TweenInfo.new(2.316, Enum.EasingStyle.Linear),
        TweenInfo.new(2.866, Enum.EasingStyle.Linear),
        TweenInfo.new(4.516, Enum.EasingStyle.Linear),
        TweenInfo.new(5, Enum.EasingStyle.Linear),
        TweenInfo.new(5.3, Enum.EasingStyle.Linear)
    },
    ColorCorrelation = {
        TweenInfo.new(0.583333, Enum.EasingStyle.Linear),
        TweenInfo.new(0.65, Enum.EasingStyle.Linear),
        TweenInfo.new(0.9, Enum.EasingStyle.Linear),
        TweenInfo.new(1.233, Enum.EasingStyle.Linear),
        TweenInfo.new(1.316, Enum.EasingStyle.Linear),
        TweenInfo.new(1.333, Enum.EasingStyle.Linear),
        TweenInfo.new(1.366, Enum.EasingStyle.Linear),
        TweenInfo.new(1.383, Enum.EasingStyle.Linear),
        TweenInfo.new(1.4, Enum.EasingStyle.Linear),
        TweenInfo.new(1.416, Enum.EasingStyle.Linear),
        TweenInfo.new(1.5, Enum.EasingStyle.Linear),
        TweenInfo.new(1.8166, Enum.EasingStyle.Linear),
        TweenInfo.new(1.866, Enum.EasingStyle.Linear),
        TweenInfo.new(2.383, Enum.EasingStyle.Linear),
        TweenInfo.new(2.65, Enum.EasingStyle.Linear),
        TweenInfo.new(3.45, Enum.EasingStyle.Linear),
        TweenInfo.new(3.55, Enum.EasingStyle.Linear),
        TweenInfo.new(3.766, Enum.EasingStyle.Linear),
        TweenInfo.new(4.0166, Enum.EasingStyle.Linear),
        TweenInfo.new(4.366, Enum.EasingStyle.Linear),
        TweenInfo.new(4.466, Enum.EasingStyle.Linear),
        TweenInfo.new(4.4833, Enum.EasingStyle.Linear),
        TweenInfo.new(4.516, Enum.EasingStyle.Linear),
        TweenInfo.new(4.5833, Enum.EasingStyle.Linear),
        TweenInfo.new(4.733, Enum.EasingStyle.Linear),
        TweenInfo.new(4.783, Enum.EasingStyle.Linear),
        TweenInfo.new(5, Enum.EasingStyle.Linear),
        TweenInfo.new(5.416, Enum.EasingStyle.Linear),
        TweenInfo.new(5.7, Enum.EasingStyle.Linear),
        TweenInfo.new(11.58, Enum.EasingStyle.Linear),
        TweenInfo.new(12.983, Enum.EasingStyle.Linear),
        TweenInfo.new(13.01, Enum.EasingStyle.Linear),
        TweenInfo.new(13.033, Enum.EasingStyle.Linear),
        TweenInfo.new(13.05, Enum.EasingStyle.Linear),
        TweenInfo.new(13.066, Enum.EasingStyle.Linear),
        TweenInfo.new(13.383, Enum.EasingStyle.Linear),
        TweenInfo.new(13.4166, Enum.EasingStyle.Linear),
        TweenInfo.new(14.6833, Enum.EasingStyle.Linear),
        TweenInfo.new(14.93, Enum.EasingStyle.Linear),
        TweenInfo.new(15.883, Enum.EasingStyle.Linear),
        TweenInfo.new(15.95, Enum.EasingStyle.Linear),
        TweenInfo.new(16.016, Enum.EasingStyle.Linear),
        TweenInfo.new(16.03, Enum.EasingStyle.Linear),
        TweenInfo.new(16.183, Enum.EasingStyle.Linear),
        TweenInfo.new(16.4, Enum.EasingStyle.Linear),
        TweenInfo.new(16.983, Enum.EasingStyle.Linear),
        TweenInfo.new(17.016, Enum.EasingStyle.Linear)
    },
    WindBeam = { TweenInfo.new(6.333, Enum.EasingStyle.Linear), TweenInfo.new(11.916, Enum.EasingStyle.Linear), TweenInfo.new(13.966, Enum.EasingStyle.Linear) },
    WindBeam1 = { TweenInfo.new(6.333, Enum.EasingStyle.Linear), TweenInfo.new(11.916, Enum.EasingStyle.Linear), TweenInfo.new(13.966, Enum.EasingStyle.Linear) },
    WindBeam2 = { TweenInfo.new(6.333, Enum.EasingStyle.Linear), TweenInfo.new(11.916, Enum.EasingStyle.Linear), TweenInfo.new(13.966, Enum.EasingStyle.Linear) },
    WindBeam3 = { TweenInfo.new(6.333, Enum.EasingStyle.Linear), TweenInfo.new(11.916, Enum.EasingStyle.Linear), TweenInfo.new(13.966, Enum.EasingStyle.Linear) },
    WindBeam4 = { TweenInfo.new(6.333, Enum.EasingStyle.Linear), TweenInfo.new(11.916, Enum.EasingStyle.Linear), TweenInfo.new(13.966, Enum.EasingStyle.Linear) },
    WindBeam5 = { TweenInfo.new(6.333, Enum.EasingStyle.Linear), TweenInfo.new(11.916, Enum.EasingStyle.Linear), TweenInfo.new(13.966, Enum.EasingStyle.Linear) },
    WindBeam6 = { TweenInfo.new(6.333, Enum.EasingStyle.Linear), TweenInfo.new(11.916, Enum.EasingStyle.Linear), TweenInfo.new(13.966, Enum.EasingStyle.Linear) },
    WindBeam7 = { TweenInfo.new(6.333, Enum.EasingStyle.Linear), TweenInfo.new(11.916, Enum.EasingStyle.Linear), TweenInfo.new(13.966, Enum.EasingStyle.Linear) }
};

function CreateWeld(p20, p21)
    local Motor6D = Instance.new("Motor6D");
    Motor6D.Part0 = p20;
    Motor6D.Part1 = p21;
    Motor6D.Parent = p21;

    return Motor6D;
end;

local function CreateTweenLoop(u22, u23, p24) -- Line: 340
    -- upvalues: u15 (copy), u18 (copy), u19 (copy), u16 (copy), u4 (copy), TweenService (copy), u8 (copy), CreateTweenLoop (copy)
    if not u15[u23] then
        u15[u23] = 1;
    end;

    local u25 = u15[u23];
    local v26 = u18[u23] and u18[u23][u25];
    local v27 = u19[u23] and u19[u23][u25];

    if not (v27 and v26) then
        u15[u23] = 1;
        u16[u23] = false;

        if u4[u23] then
            u4[u23]:Disconnect();
            u4[u23] = nil;
        end;

        return;
    end;

    if u4[u23] then
        u4[u23]:Disconnect();
    end;

    local Time = v27.Time;
    local math_max_ret = math.max(0, Time - (p24 or 0));
    local u28 = TweenService:Create(u22, TweenInfo.new(math_max_ret, v27.EasingStyle, v27.EasingDirection or Enum.EasingDirection.In), v26);
    table.insert(u8, u28);
    u28:Play();
    u4[u23] = u28.Completed:Connect(function() -- Line: 380
        -- upvalues: u4 (ref), u23 (copy), u8 (ref), u28 (copy), u15 (ref), u25 (copy), u18 (ref), u16 (ref), CreateTweenLoop (ref), u22 (copy), Time (copy)
        u4[u23]:Disconnect();
        u4[u23] = nil;
        local table_find_ret = table.find(u8, u28);

        if table_find_ret then
            table.remove(u8, table_find_ret);
        end;

        u28:Destroy();
        u15[u23] = u25 + 1;

        if u15[u23] > #u18[u23] then
            u15[u23] = 1;
            u16[u23] = false;
        end;

        if u16[u23] then
            CreateTweenLoop(u22, u23, Time);
        end;
    end);
end;

local function StartTweenLoop(p29, p30) -- Line: 403
    -- upvalues: u4 (copy), u16 (copy), u15 (copy), CreateTweenLoop (copy)
    if u4[p30] then
        u4[p30]:Disconnect();
        u4[p30] = nil;
    end;

    u16[p30] = true;
    u15[p30] = 1;
    CreateTweenLoop(p29, p30, 0);
end;

local function CleanUp(p31, p32) -- Line: 414
    -- upvalues: Players (copy), u4 (copy), u8 (copy), u7 (copy), u5 (copy), u9 (copy), u15 (copy), u16 (copy), u17 (copy), Lighting (copy), u6 (copy)
    if not p31 then
        return;
    end;

    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p31);
    local v33 = PlayerFromCharacter == Players.LocalPlayer;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local HumanoidRootPart = p31:FindFirstChild("HumanoidRootPart");
    local v34 = p31:FindFirstChildOfClass("Humanoid");

    if PlayerFromCharacter then
        PlayerFromCharacter = PlayerFromCharacter:FindFirstChildOfClass("PlayerGui");
    end;

    for _, v in u4 do
        pcall(function() -- Line: 428
            -- upvalues: v (copy)
            v:Disconnect();
        end);
    end;

    table.clear(u4);

    for _, v in u8 do
        pcall(function() -- Line: 435
            -- upvalues: v (copy)
            v:Cancel();
            v:Destroy();
        end);
    end;

    table.clear(u8);
    local coroutine_running_ret = coroutine.running();

    for _, v in u7 do
        if v and v ~= coroutine_running_ret then
            pcall(function() -- Line: 445
                -- upvalues: v (copy)
                task.cancel(v);
            end);
        end;
    end;

    table.clear(u7);

    for _, v in u5 do
        pcall(function() -- Line: 453
            -- upvalues: v (copy)
            v:Disconnect();
        end);
    end;

    table.clear(u5);

    for _, v in u9 do
        pcall(function() -- Line: 460
            -- upvalues: v (copy)
            v:Stop(0);
            v:Destroy();
        end);
    end;

    table.clear(u9);
    table.clear(u15);
    table.clear(u16);
    table.clear(u17);

    if v33 and PlayerFromCharacter then
        if script:GetAttribute("PreviousClocktime") then
            Lighting.ClockTime = script:GetAttribute("PreviousClocktime");
            script:SetAttribute("PreviousClocktime", nil);
        end;

        if script:GetAttribute("PreviousGeographicLatitude") then
            Lighting.GeographicLatitude = script:GetAttribute("PreviousGeographicLatitude");
            script:SetAttribute("PreviousGeographicLatitude", nil);
        end;

        if script:GetAttribute("PreviousExposureCompensation") then
            Lighting.ExposureCompensation = script:GetAttribute("PreviousExposureCompensation");
            script:SetAttribute("PreviousExposureCompensation", nil);
        end;

        if script:GetAttribute("OriginalFOV") then
            workspace_CurrentCamera.FieldOfView = script:GetAttribute("OriginalFOV");
            script:SetAttribute("OriginalFOV", nil);
        end;
    end;

    if HumanoidRootPart then
        HumanoidRootPart.Anchored = false;
    end;

    if v34 then
        v34.WalkSpeed = 16;
        v34.JumpHeight = 7.2;
        v34.AutoRotate = true;
    end;

    for _, v in u6 do
        if v and v.Parent then
            pcall(function() -- Line: 504
                -- upvalues: v (copy)
                v:Destroy();
            end);
        end;
    end;

    table.clear(u6);
end;

local function LerpColor3(p35, p36, p37) -- Line: 512
    return Color3.new(p35.R + (p36.R - p35.R) * p37, p35.G + (p36.G - p35.G) * p37, p35.B + (p36.B - p35.B) * p37);
end;

local function TweenScale(u38: number, u39: number, u40: userdata, u41: userdata) -- Line: 520
    -- upvalues: TweenService (copy), u5 (copy), RunService (copy)
    local u42 = 0;
    local u43 = 0;
    u5.TweenScaleConnection = RunService.Heartbeat:Connect(function(p44: number) -- Line: 524, Name: onStep
        -- upvalues: u42 (ref), u40 (copy), TweenService (ref), u43 (ref), u38 (copy), u39 (copy), u41 (copy), u5 (ref)
        u42 = math.min(u42 + p44, u40.Time);
        u43 = u38 + TweenService:GetValue(u42 / u40.Time, u40.EasingStyle, u40.EasingDirection) * (u39 - u38);

        if u43 <= 0 then
            u43 = 0.00001;
        end;

        u41:ScaleTo(u43);
        local v45 = u42 == u40.Time and u5.TweenScaleConnection;

        if v45 then
            v45:Disconnect();
            u5.TweenScaleConnection = nil;
        end;
    end);
end;

local function TweenBeamColor(u46, u47, u48, p49, u50) -- Line: 546
    -- upvalues: u7 (copy)
    local u51 = p49 / u50;

    local function u55() -- Line: 548
        -- upvalues: u50 (copy), u47 (copy), u48 (copy), u46 (copy), u51 (copy)
        for i = 1, u50 do
            local v52 = i / u50;
            local v53 = u47;
            local v54 = u48;
            local Color3_new_ret = Color3.new(v53.R + (v54.R - v53.R) * v52, v53.G + (v54.G - v53.G) * v52, v53.B + (v54.B - v53.B) * v52);
            u46.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_new_ret), ColorSequenceKeypoint.new(1, Color3_new_ret) });
            task.wait(u51);
            local _ = i;
        end;
    end;

    local u56 = nil;
    u56 = task.spawn(function() -- Line: 70
        -- upvalues: u7 (ref), u56 (ref), u55 (copy)
        local table_find_ret = table.find(u7, u56);

        if table_find_ret then
            table.remove(u7, table_find_ret);
        end;

        u55();
    end);
    table.insert(u7, u56);
end;

local function TweenBeamColors(p57, u58, u59) -- Line: 561
    -- upvalues: u7 (copy)
    for _, descendant in p57:GetDescendants() do
        if descendant:IsA("Beam") then
            descendant.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, u58), ColorSequenceKeypoint.new(1, u58) });
            local u60 = 2;
            local u61 = 0.5;

            local function u65() -- Line: 548
                -- upvalues: u60 (copy), u58 (copy), u59 (copy), descendant (copy), u61 (copy)
                for i = 1, u60 do
                    local v62 = i / u60;
                    local v63 = u58;
                    local v64 = u59;
                    local Color3_new_ret = Color3.new(v63.R + (v64.R - v63.R) * v62, v63.G + (v64.G - v63.G) * v62, v63.B + (v64.B - v63.B) * v62);
                    descendant.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_new_ret), ColorSequenceKeypoint.new(1, Color3_new_ret) });
                    task.wait(u61);
                    local _ = i;
                end;
            end;

            local u66 = nil;
            u66 = task.spawn(function() -- Line: 70
                -- upvalues: u7 (ref), u66 (ref), u65 (copy)
                local table_find_ret = table.find(u7, u66);

                if table_find_ret then
                    table.remove(u7, table_find_ret);
                end;

                u65();
            end);
            table.insert(u7, u66);
        end;
    end;
end;

local function ToggleVisiblity(p67, p68, p69) -- Line: 575
    local v70 = p69 == nil and {} or p69;
    local v71 = p68 == false and 1 or 0;

    for _, descendant in p67:GetDescendants() do
        if not table.find(v70, descendant.Name) and (descendant:IsA("MeshPart") or descendant:IsA("BasePart")) then
            descendant.Transparency = v71;
        end;
    end;
end;

local function ApplySkinColor(p72, p73) -- Line: 587
    for _, descendant in p72:GetDescendants() do
        if (descendant:IsA("MeshPart") or descendant:IsA("BasePart")) and descendant:GetAttribute("SkinColor") then
            descendant.Color = p73;
        end;
    end;
end;

local function ApplyMeshEffects(p74) -- Line: 595
    -- upvalues: MeshControl (copy)
    for _, descendant in p74:GetDescendants() do
        if descendant:IsA("Model") then
            MeshControl(descendant);
        end;
    end;
end;

local function EmitEffects(p75) -- Line: 603
    -- upvalues: u7 (copy)
    for _, descendant in p75:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            local Attribute = descendant:GetAttribute("EmitDelay");

            local function u76() -- Line: 606
                -- upvalues: descendant (copy)
                descendant:Emit(descendant:GetAttribute("EmitCount"));
            end;

            local u77 = nil;
            u77 = task.delay(Attribute or 0, function() -- Line: 55
                -- upvalues: u7 (ref), u77 (ref), u76 (copy)
                local table_find_ret = table.find(u7, u77);

                if table_find_ret then
                    table.remove(u7, table_find_ret);
                end;

                u76();
            end);
            table.insert(u7, u77);
        end;
    end;
end;

local function ToggleEffects(p78, p79) -- Line: 613
    for _, descendant in p78:GetDescendants() do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Light") or descendant:IsA("Trail"))) then
            descendant.Enabled = p79;
        end;
    end;
end;

function v1.FirstEvent(p80) -- Line: 621
    -- upvalues: Players (copy), CleanUp (copy), Lighting (copy), u6 (copy), u7 (copy), u9 (copy), u5 (copy), Debris (copy), u16 (copy), u4 (copy), u15 (copy), CreateTweenLoop (copy), script_vfx (copy), u3 (copy), ApplyMeshEffects (copy), EmitEffects (copy), ToggleEffects (copy), TweenService (copy), u8 (copy), TweenBeamColors (copy)
    local Char = p80.Char;
    local targChar = p80.targChar;
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(Char);
    local v81;

    if targChar then
        v81 = Players:GetPlayerFromCharacter(targChar);
    else
        v81 = targChar;
    end;

    local LocalPlayer = Players.LocalPlayer;
    CleanUp(Char, true);
    CleanUp(targChar, true);
    script:SetAttribute("PreviousClocktime", Lighting.ClockTime);
    script:SetAttribute("PreviousGeographicLatitude", Lighting.GeographicLatitude);
    script:SetAttribute("PreviousExposureCompensation", Lighting.ExposureCompensation);
    local CleanupTable = p80.CleanupTable;
    local _ = p80.RealAnim;

    local function trackObject(u82) -- Line: 641
        -- upvalues: u6 (ref), CleanupTable (copy), u7 (ref)
        if not u82 then
            return u82;
        end;

        table.insert(u6, u82);

        if CleanupTable then
            table.insert(CleanupTable, u82);
        end;

        local function u83() -- Line: 651
            -- upvalues: u82 (copy)
            if u82 and u82.Parent then
                u82:Destroy();
            end;
        end;

        local u84 = nil;
        u84 = task.delay(29, function() -- Line: 55
            -- upvalues: u7 (ref), u84 (ref), u83 (copy)
            local table_find_ret = table.find(u7, u84);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u83();
        end);
        table.insert(u7, u84);

        return u82;
    end;

    local function trackAnimation(p85) -- Line: 660
        -- upvalues: u9 (ref)
        if p85 then
            table.insert(u9, p85);
        end;

        return p85;
    end;

    local Bind = p80.Bind;
    local u86 = false;

    local function _() -- Line: 671
        return true;
    end;

    if false then
        return;
    end;

    local u87 = nil;
    local u88 = false;

    local function u89() -- Line: 691
        -- upvalues: u88 (ref), u87 (ref), u6 (ref)
        if u88 then
            return;
        end;

        u88 = true;

        if u87 then
            local table_find_ret = table.find(u6, u87);

            if table_find_ret then
                table.remove(u6, table_find_ret);
            end;

            game:GetService("TweenService"):Create(u87, TweenInfo.new(0.5), {
                Contrast = 0,
                Saturation = 0,
                Brightness = 0,
                TintColor = Color3.fromRGB(255, 255, 255)
            }):Play();
            game.Debris:AddItem(u87, 0.6);
        end;
    end;

    local u90 = nil;
    u5.cleanup = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 711
        -- upvalues: Bind (copy), u86 (ref), u90 (ref), u87 (ref), u89 (copy), CleanUp (ref), Char (copy), targChar (copy)
        if not (Bind and Bind.Parent) then
            u86 = true;

            if u90 then
                u90:Destroy();
            end;

            if u87 then
                u89();
            end;

            CleanUp(Char);
            CleanUp(targChar);
        end;
    end);

    local function u91() -- Line: 728
        -- upvalues: u89 (copy), CleanUp (ref), Char (copy), targChar (copy)
        u89();
        CleanUp(Char);
        CleanUp(targChar);
    end;

    local u92 = nil;
    u92 = task.delay(29, function() -- Line: 55
        -- upvalues: u7 (ref), u92 (ref), u91 (copy)
        local table_find_ret = table.find(u7, u92);

        if table_find_ret then
            table.remove(u7, table_find_ret);
        end;

        u91();
    end);
    table.insert(u7, u92);

    local function _(p93) -- Line: 733
        -- upvalues: Debris (ref), CleanupTable (copy)
        Debris:AddItem(p93, 20);
        table.insert(CleanupTable, p93);
    end;

    local u94 = PlayerFromCharacter == LocalPlayer;
    local u95 = LocalPlayer == v81;
    local _ = workspace.CurrentCamera;

    if PlayerFromCharacter then
        PlayerFromCharacter:FindFirstChildOfClass("PlayerGui");
    end;

    LocalPlayer:FindFirstChildOfClass("PlayerGui");

    local function firstEvent() -- Line: 745
        -- upvalues: u94 (copy), u95 (copy), u90 (ref), Char (copy), targChar (copy), u87 (ref), Lighting (ref), u6 (ref), u16 (ref), u4 (ref), u15 (ref), CreateTweenLoop (ref), u5 (ref), u89 (copy), CleanUp (ref), u7 (ref), script_vfx (ref), u3 (ref), CleanupTable (copy), ApplyMeshEffects (ref), EmitEffects (ref), ToggleEffects (ref), TweenService (ref), u8 (ref), PlayerFromCharacter (copy), TweenBeamColors (ref)
        if false then
            return;
        end;

        if u94 or u95 then
            u90 = Char:WaitForChild("CameraRig25", 2);
        end;

        local HumanoidRootPart = Char:FindFirstChild("HumanoidRootPart");
        Char:FindFirstChildOfClass("Humanoid"):FindFirstChildOfClass("Animator");
        Char:FindFirstChild("Left Arm");
        Char:FindFirstChild("Right Arm");
        Char:FindFirstChild("Left Leg");
        Char:FindFirstChild("Right Leg");
        local Head = Char:FindFirstChild("Head");
        Char:FindFirstChild("Torso");
        targChar:FindFirstChild("HumanoidRootPart");
        targChar:FindFirstChildOfClass("Humanoid"):FindFirstChildOfClass("Animator");

        if u94 or u95 then
            u87 = Instance.new("ColorCorrectionEffect");
            u87.Parent = Lighting;
            table.insert(u6, u87);
            u16.ColorCorrelation = true;

            if u4.ColorCorrelation then
                u4.ColorCorrelation:Disconnect();
                u4.ColorCorrelation = nil;
            end;

            u16.ColorCorrelation = true;
            u15.ColorCorrelation = 1;
            CreateTweenLoop(u87, "ColorCorrelation", 0);
        end;

        u5.ChildAdded = Char.ChildAdded:Connect(function(p96) -- Line: 786
            -- upvalues: u89 (ref), CleanUp (ref), Char (ref), targChar (ref)
            if p96.Name == "Freeze" then
                u89();
                CleanUp(Char);
                CleanUp(targChar);
            end;
        end);

        local function _(u97) -- Line: 794
            -- upvalues: u7 (ref)
            local function u98() -- Line: 795
                -- upvalues: u97 (copy)
                if u97 and u97.Parent then
                    u97:Destroy();
                end;
            end;

            local u99 = nil;
            u99 = task.delay(29, function() -- Line: 55
                -- upvalues: u7 (ref), u99 (ref), u98 (copy)
                local table_find_ret = table.find(u7, u99);

                if table_find_ret then
                    table.remove(u7, table_find_ret);
                end;

                u98();
            end);
            table.insert(u7, u99);
        end;

        local u100 = script_vfx.Fx:Clone();
        u100:PivotTo(HumanoidRootPart.CFrame * (CFrame.new(0, 15.55, -7.3) * CFrame.Angles(0, 1.2271060904921733, 0)));
        u100.Parent = u3;

        local function u101() -- Line: 795
            -- upvalues: u100 (copy)
            if u100 and u100.Parent then
                u100:Destroy();
            end;
        end;

        local u102 = nil;
        u102 = task.delay(29, function() -- Line: 55
            -- upvalues: u7 (ref), u102 (ref), u101 (copy)
            local table_find_ret = table.find(u7, u102);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u101();
        end);
        table.insert(u7, u102);

        if u100 then
            table.insert(u6, u100);

            if CleanupTable then
                table.insert(CleanupTable, u100);
            end;

            local function u103() -- Line: 651
                -- upvalues: u100 (copy)
                if u100 and u100.Parent then
                    u100:Destroy();
                end;
            end;

            local u104 = nil;
            u104 = task.delay(29, function() -- Line: 55
                -- upvalues: u7 (ref), u104 (ref), u103 (copy)
                local table_find_ret = table.find(u7, u104);

                if table_find_ret then
                    table.remove(u7, table_find_ret);
                end;

                u103();
            end);
            table.insert(u7, u104);
        end;

        for _, child in script_vfx.HeadEffects:GetChildren() do
            local u105 = child:Clone();
            u105.Parent = Head;

            if u105 then
                table.insert(u6, u105);

                if CleanupTable then
                    table.insert(CleanupTable, u105);
                end;

                local function u106() -- Line: 651
                    -- upvalues: u105 (copy)
                    if u105 and u105.Parent then
                        u105:Destroy();
                    end;
                end;

                local u107 = nil;
                u107 = task.delay(29, function() -- Line: 55
                    -- upvalues: u7 (ref), u107 (ref), u106 (copy)
                    local table_find_ret = table.find(u7, u107);

                    if table_find_ret then
                        table.remove(u7, table_find_ret);
                    end;

                    u106();
                end);
                table.insert(u7, u107);
            end;
        end;

        if false then
            return;
        end;

        local function u108() -- Line: 821
            -- upvalues: ApplyMeshEffects (ref), u100 (copy)
            if false then
                return;
            end;

            ApplyMeshEffects(u100.Mesh.Punch);
        end;

        local u109 = nil;
        u109 = task.delay(3.566, function() -- Line: 55
            -- upvalues: u7 (ref), u109 (ref), u108 (copy)
            local table_find_ret = table.find(u7, u109);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u108();
        end);
        table.insert(u7, u109);
        u7.CameraEmit3 = u109;

        local function u110() -- Line: 828
            -- upvalues: EmitEffects (ref), u100 (copy), u90 (ref)
            if false then
                return;
            end;

            EmitEffects(u100.TextFx);

            if u90 then
            end;
        end;

        local u111 = nil;
        u111 = task.delay(4.55, function() -- Line: 55
            -- upvalues: u7 (ref), u111 (ref), u110 (copy)
            local table_find_ret = table.find(u7, u111);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u110();
        end);
        table.insert(u7, u111);
        u7.CameraEmit6 = u111;

        local function u112() -- Line: 840
            -- upvalues: u90 (ref), ToggleEffects (ref)
            if false then
                return;
            end;

            if not u90 then
                return;
            end;

            ToggleEffects(u90.CamPart.LinesScreen, false);
        end;

        local u113 = nil;
        u113 = task.delay(4.683, function() -- Line: 55
            -- upvalues: u7 (ref), u113 (ref), u112 (copy)
            local table_find_ret = table.find(u7, u113);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u112();
        end);
        table.insert(u7, u113);
        u7.CameraEmit7 = u113;

        local function u114() -- Line: 851
            -- upvalues: u90 (ref), ToggleEffects (ref)
            if false then
                return;
            end;

            if not u90 then
                return;
            end;

            ToggleEffects(u90.CamPart.TextBeam.M1, false);
            ToggleEffects(u90.CamPart.Beams.M1, false);
        end;

        local u115 = nil;
        u115 = task.delay(5.1, function() -- Line: 55
            -- upvalues: u7 (ref), u115 (ref), u114 (copy)
            local table_find_ret = table.find(u7, u115);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u114();
        end);
        table.insert(u7, u115);
        u7.CameraEmit8 = u115;

        local function u116() -- Line: 863
            -- upvalues: u90 (ref), ToggleEffects (ref)
            if false then
                return;
            end;

            if not u90 then
                return;
            end;

            ToggleEffects(u90.CamPart.Fx.Enable1, true);
            ToggleEffects(u90.CamPart.TextScreen, true);
        end;

        local u117 = nil;
        u117 = task.delay(6.033, function() -- Line: 55
            -- upvalues: u7 (ref), u117 (ref), u116 (copy)
            local table_find_ret = table.find(u7, u117);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u116();
        end);
        table.insert(u7, u117);
        u7.CameraEmit9 = u117;

        local function u118() -- Line: 876
            -- upvalues: u90 (ref), ToggleEffects (ref)
            if false then
                return;
            end;

            if not u90 then
                return;
            end;

            ToggleEffects(u90.CamPart.LinesScreen1, true);
        end;

        local u119 = nil;
        u119 = task.delay(8.8, function() -- Line: 55
            -- upvalues: u7 (ref), u119 (ref), u118 (copy)
            local table_find_ret = table.find(u7, u119);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u118();
        end);
        table.insert(u7, u119);
        u7.CameraEmit10 = u119;

        local function u120() -- Line: 886
            -- upvalues: u90 (ref), ToggleEffects (ref)
            if false then
                return;
            end;

            if not u90 then
                return;
            end;

            ToggleEffects(u90.CamPart.LinesScreen1, false);
        end;

        local u121 = nil;
        u121 = task.delay(8.933, function() -- Line: 55
            -- upvalues: u7 (ref), u121 (ref), u120 (copy)
            local table_find_ret = table.find(u7, u121);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u120();
        end);
        table.insert(u7, u121);
        u7.CameraEmit11 = u121;

        local function u122() -- Line: 896
            -- upvalues: u90 (ref), ToggleEffects (ref)
            if false then
                return;
            end;

            if not u90 then
                return;
            end;

            ToggleEffects(u90.CamPart.LinesScreen1, true);
        end;

        local u123 = nil;
        u123 = task.delay(9.85, function() -- Line: 55
            -- upvalues: u7 (ref), u123 (ref), u122 (copy)
            local table_find_ret = table.find(u7, u123);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u122();
        end);
        table.insert(u7, u123);
        u7.CameraEmit12 = u123;

        local function u124() -- Line: 906
            -- upvalues: u90 (ref), ToggleEffects (ref)
            if false then
                return;
            end;

            if not u90 then
                return;
            end;

            ToggleEffects(u90.CamPart.LinesScreen1, false);
        end;

        local u125 = nil;
        u125 = task.delay(10.0166, function() -- Line: 55
            -- upvalues: u7 (ref), u125 (ref), u124 (copy)
            local table_find_ret = table.find(u7, u125);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u124();
        end);
        table.insert(u7, u125);
        u7.CameraEmit13 = u125;

        local function u126() -- Line: 916
            -- upvalues: ToggleEffects (ref), u100 (copy), u90 (ref)
            if false then
                return;
            end;

            ToggleEffects(u100.HandFx, true);

            if not u90 then
                return;
            end;

            ToggleEffects(u90.CamPart.LinesScreen1, true);
        end;

        local u127 = nil;
        u127 = task.delay(11.33, function() -- Line: 55
            -- upvalues: u7 (ref), u127 (ref), u126 (copy)
            local table_find_ret = table.find(u7, u127);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u126();
        end);
        table.insert(u7, u127);
        u7.CameraEmit14 = u127;

        local function u128() -- Line: 927
            -- upvalues: u90 (ref), ToggleEffects (ref)
            if false then
                return;
            end;

            if not u90 then
                return;
            end;

            ToggleEffects(u90.CamPart.LinesScreen1, false);
        end;

        local u129 = nil;
        u129 = task.delay(11.5, function() -- Line: 55
            -- upvalues: u7 (ref), u129 (ref), u128 (copy)
            local table_find_ret = table.find(u7, u129);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u128();
        end);
        table.insert(u7, u129);
        u7.CameraEmit15 = u129;

        local function u130() -- Line: 936
            -- upvalues: u90 (ref), ToggleEffects (ref)
            if false then
                return;
            end;

            if not u90 then
                return;
            end;

            ToggleEffects(u90.CamPart.TextScreen, false);
        end;

        local u131 = nil;
        u131 = task.delay(12.73, function() -- Line: 55
            -- upvalues: u7 (ref), u131 (ref), u130 (copy)
            local table_find_ret = table.find(u7, u131);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u130();
        end);
        table.insert(u7, u131);
        u7.CameraEmit16 = u131;

        local function u132() -- Line: 945
            -- upvalues: ToggleEffects (ref), u100 (copy), u90 (ref)
            if false then
                return;
            end;

            ToggleEffects(u100.HandFx, false);

            if not u90 then
                return;
            end;

            ToggleEffects(u90.CamPart.LinesScreen1, true);
        end;

        local u133 = nil;
        u133 = task.delay(13, function() -- Line: 55
            -- upvalues: u7 (ref), u133 (ref), u132 (copy)
            local table_find_ret = table.find(u7, u133);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u132();
        end);
        table.insert(u7, u133);
        u7.CameraEmit17 = u133;

        local function u134() -- Line: 957
            -- upvalues: u90 (ref), ToggleEffects (ref)
            if false then
                return;
            end;

            if not u90 then
                return;
            end;

            ToggleEffects(u90.CamPart.LinesScreen1, false);
            ToggleEffects(u90.CamPart.Fx.Enable1, false);
            ToggleEffects(u90.CamPart.Beams.M3, false);
            ToggleEffects(u90.CamPart.Beams.M2, false);
            ToggleEffects(u90.CamPart.LinesScreen, true);
        end;

        local u135 = nil;
        u135 = task.delay(13.166, function() -- Line: 55
            -- upvalues: u7 (ref), u135 (ref), u134 (copy)
            local table_find_ret = table.find(u7, u135);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u134();
        end);
        table.insert(u7, u135);
        u7.CameraEmit18 = u135;

        local function u136() -- Line: 971
            -- upvalues: u90 (ref), EmitEffects (ref)
            if false then
                return;
            end;

            if not u90 then
                return;
            end;

            EmitEffects(u90.CamPart.Fx.Emit11);
        end;

        local u137 = nil;
        u137 = task.delay(13.4833, function() -- Line: 55
            -- upvalues: u7 (ref), u137 (ref), u136 (copy)
            local table_find_ret = table.find(u7, u137);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u136();
        end);
        table.insert(u7, u137);
        u7.CameraEmit19 = u137;

        local function u138() -- Line: 981
            -- upvalues: u90 (ref)
            if false then
                return;
            end;

            if u90 then
            end;
        end;

        local u139 = nil;
        u139 = task.delay(13.716, function() -- Line: 55
            -- upvalues: u7 (ref), u139 (ref), u138 (copy)
            local table_find_ret = table.find(u7, u139);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u138();
        end);
        table.insert(u7, u139);
        u7.CameraEmit20 = u139;

        local function u140() -- Line: 991
            -- upvalues: u90 (ref), EmitEffects (ref)
            if false then
                return;
            end;

            if not u90 then
                return;
            end;

            EmitEffects(u90.CamPart.Fx.Emit6);
        end;

        local u141 = nil;
        u141 = task.delay(14.283, function() -- Line: 55
            -- upvalues: u7 (ref), u141 (ref), u140 (copy)
            local table_find_ret = table.find(u7, u141);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u140();
        end);
        table.insert(u7, u141);
        u7.CameraEmit21 = u141;

        local function u142() -- Line: 1001
            -- upvalues: u90 (ref), EmitEffects (ref)
            if false then
                return;
            end;

            if not u90 then
                return;
            end;

            EmitEffects(u90.CamPart.Fx.Emit6);
        end;

        local u143 = nil;
        u143 = task.delay(14.283, function() -- Line: 55
            -- upvalues: u7 (ref), u143 (ref), u142 (copy)
            local table_find_ret = table.find(u7, u143);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u142();
        end);
        table.insert(u7, u143);
        u7.CameraEmit22 = u143;

        local function u144() -- Line: 1011
            -- upvalues: u90 (ref), EmitEffects (ref)
            if false then
                return;
            end;

            if not u90 then
                return;
            end;

            EmitEffects(u90.CamPart.Fx.Emit0);
        end;

        local u145 = nil;
        u145 = task.delay(14.45, function() -- Line: 55
            -- upvalues: u7 (ref), u145 (ref), u144 (copy)
            local table_find_ret = table.find(u7, u145);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u144();
        end);
        table.insert(u7, u145);
        u7.CameraEmit23 = u145;

        local function u146() -- Line: 1021
            -- upvalues: u90 (ref), ToggleEffects (ref)
            if false then
                return;
            end;

            if not u90 then
                return;
            end;

            ToggleEffects(u90.CamPart.Beams.M4, false);
        end;

        local u147 = nil;
        u147 = task.delay(14.9, function() -- Line: 55
            -- upvalues: u7 (ref), u147 (ref), u146 (copy)
            local table_find_ret = table.find(u7, u147);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u146();
        end);
        table.insert(u7, u147);
        u7.CameraEmit24 = u147;

        local function u148() -- Line: 1031
            -- upvalues: u90 (ref)
            if false then
                return;
            end;

            if u90 then
            end;
        end;

        local u149 = nil;
        u149 = task.delay(15.65, function() -- Line: 55
            -- upvalues: u7 (ref), u149 (ref), u148 (copy)
            local table_find_ret = table.find(u7, u149);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u148();
        end);
        table.insert(u7, u149);
        u7.CameraEmit25 = u149;

        local function u150() -- Line: 1041
            -- upvalues: u90 (ref)
            if false then
                return;
            end;

            if u90 then
            end;
        end;

        local u151 = nil;
        u151 = task.delay(15.95, function() -- Line: 55
            -- upvalues: u7 (ref), u151 (ref), u150 (copy)
            local table_find_ret = table.find(u7, u151);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u150();
        end);
        table.insert(u7, u151);
        u7.CameraEmit26 = u151;

        local function u152() -- Line: 1051
            -- upvalues: u90 (ref), ToggleEffects (ref)
            if false then
                return;
            end;

            if not u90 then
                return;
            end;

            ToggleEffects(u90.CamPart.LinesScreen, false);
            ToggleEffects(u90.CamPart.Beams.M4, false);
            ToggleEffects(u90.CamPart.Beams.M6, false);
        end;

        local u153 = nil;
        u153 = task.delay(15.95, function() -- Line: 55
            -- upvalues: u7 (ref), u153 (ref), u152 (copy)
            local table_find_ret = table.find(u7, u153);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u152();
        end);
        table.insert(u7, u153);
        u7.CameraEmit27 = u153;

        local function u154() -- Line: 1065
            -- upvalues: EmitEffects (ref), u100 (copy), ApplyMeshEffects (ref)
            if false then
                return;
            end;

            EmitEffects(u100.SummonFx);
            ApplyMeshEffects(u100.Mesh.Summon);
        end;

        local u155 = nil;
        u155 = task.delay(0.55, function() -- Line: 55
            -- upvalues: u7 (ref), u155 (ref), u154 (copy)
            local table_find_ret = table.find(u7, u155);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u154();
        end);
        table.insert(u7, u155);
        u7.EffectEmit1 = u155;

        local function u156() -- Line: 1073
            -- upvalues: EmitEffects (ref), u100 (copy), ApplyMeshEffects (ref)
            if false then
                return;
            end;

            EmitEffects(u100.SlamFx);
            ApplyMeshEffects(u100.Mesh.Tree);
        end;

        local u157 = nil;
        u157 = task.delay(1.166, function() -- Line: 55
            -- upvalues: u7 (ref), u157 (ref), u156 (copy)
            local table_find_ret = table.find(u7, u157);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u156();
        end);
        table.insert(u7, u157);
        u7.EffectEmit2 = u157;

        local function u158() -- Line: 1081
            -- upvalues: u90 (ref)
            if false then
                return;
            end;

            if u90 then
            end;
        end;

        local u159 = nil;
        u159 = task.delay(1.3333, function() -- Line: 55
            -- upvalues: u7 (ref), u159 (ref), u158 (copy)
            local table_find_ret = table.find(u7, u159);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u158();
        end);
        table.insert(u7, u159);
        u7.EffectEmit3 = u159;

        local function u160() -- Line: 1091
            -- upvalues: u90 (ref), EmitEffects (ref)
            if false then
                return;
            end;

            if not u90 then
                return;
            end;

            EmitEffects(u90.CamPart.Fx.Emit4);
        end;

        local u161 = nil;
        u161 = task.delay(3.4333, function() -- Line: 55
            -- upvalues: u7 (ref), u161 (ref), u160 (copy)
            local table_find_ret = table.find(u7, u161);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u160();
        end);
        table.insert(u7, u161);
        u7.EffectEmit4 = u161;

        local function u162() -- Line: 1100
            -- upvalues: u90 (ref)
            if false then
                return;
            end;

            if u90 then
            end;
        end;

        local u163 = nil;
        u163 = task.delay(3.5166, function() -- Line: 55
            -- upvalues: u7 (ref), u163 (ref), u162 (copy)
            local table_find_ret = table.find(u7, u163);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u162();
        end);
        table.insert(u7, u163);
        u7.EffectEmit5 = u163;

        local function u164() -- Line: 1110
            -- upvalues: EmitEffects (ref), u100 (copy), u90 (ref), ToggleEffects (ref)
            if false then
                return;
            end;

            EmitEffects(u100.Muda1Fx);

            if not u90 then
                return;
            end;

            ToggleEffects(u90.CamPart.Beams.M5, false);
        end;

        local u165 = nil;
        u165 = task.delay(3.56666, function() -- Line: 55
            -- upvalues: u7 (ref), u165 (ref), u164 (copy)
            local table_find_ret = table.find(u7, u165);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u164();
        end);
        table.insert(u7, u165);
        u7.EffectEmit6 = u165;

        local function u170() -- Line: 1121
            -- upvalues: u100 (copy), TweenService (ref), u8 (ref), u7 (ref)
            if false then
                return;
            end;

            for i, descendant in u100.Hit.BeamsSlash:GetDescendants() do
                if descendant:IsA("Beam") then
                    descendant.Enabled = true;
                    descendant.Width0 = 15;
                    descendant.Width1 = 6;
                    local u166 = TweenService:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Width0 = 0,
                        Width1 = 0
                    });
                    table.insert(u8, u166);
                    u166:Play();
                    local v167 = "BeamDelay" .. tostring(i);

                    local function u168() -- Line: 1134
                        -- upvalues: u166 (copy)
                        u166:Destroy();
                    end;

                    local u169 = nil;
                    u169 = task.delay(0.2, function() -- Line: 55
                        -- upvalues: u7 (ref), u169 (ref), u168 (copy)
                        local table_find_ret = table.find(u7, u169);

                        if table_find_ret then
                            table.remove(u7, table_find_ret);
                        end;

                        u168();
                    end);
                    table.insert(u7, u169);
                    u7[v167] = u169;
                end;
            end;
        end;

        local u171 = nil;
        u171 = task.delay(3.6166, function() -- Line: 55
            -- upvalues: u7 (ref), u171 (ref), u170 (copy)
            local table_find_ret = table.find(u7, u171);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u170();
        end);
        table.insert(u7, u171);
        u7.EffectEmit7 = u171;

        local function u172() -- Line: 1141
            -- upvalues: u90 (ref), ToggleEffects (ref)
            if false then
                return;
            end;

            if not u90 then
                return;
            end;

            ToggleEffects(u90.CamPart.Beams.M0, false);
        end;

        local u173 = nil;
        u173 = task.delay(4.9, function() -- Line: 55
            -- upvalues: u7 (ref), u173 (ref), u172 (copy)
            local table_find_ret = table.find(u7, u173);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u172();
        end);
        table.insert(u7, u173);
        u7.EffectEmit8 = u173;

        local function u174() -- Line: 1151
            -- upvalues: EmitEffects (ref), u100 (copy)
            if false then
                return;
            end;

            EmitEffects(u100.SymbolFx);
        end;

        local u175 = nil;
        u175 = task.delay(5.15, function() -- Line: 55
            -- upvalues: u7 (ref), u175 (ref), u174 (copy)
            local table_find_ret = table.find(u7, u175);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u174();
        end);
        table.insert(u7, u175);
        u7.EffectEmit9 = u175;

        local function u176() -- Line: 1158
            -- upvalues: EmitEffects (ref), u100 (copy)
            if false then
                return;
            end;

            EmitEffects(u100.Muda2Fx);
        end;

        local u177 = nil;
        u177 = task.delay(5.5833, function() -- Line: 55
            -- upvalues: u7 (ref), u177 (ref), u176 (copy)
            local table_find_ret = table.find(u7, u177);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u176();
        end);
        table.insert(u7, u177);
        u7.EffectEmit10 = u177;

        local function u178() -- Line: 1166
            -- upvalues: ToggleEffects (ref), u100 (copy)
            if false then
                return;
            end;

            ToggleEffects(u100.BarrageFx, true);
        end;

        local u179 = nil;
        u179 = task.delay(6.0166, function() -- Line: 55
            -- upvalues: u7 (ref), u179 (ref), u178 (copy)
            local table_find_ret = table.find(u7, u179);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u178();
        end);
        table.insert(u7, u179);
        u7.EffectEmit11 = u179;

        local function u180() -- Line: 1174
            -- upvalues: ToggleEffects (ref), u100 (copy)
            if false then
                return;
            end;

            ToggleEffects(u100.BarrageFx, false);
        end;

        local u181 = nil;
        u181 = task.delay(13.033, function() -- Line: 55
            -- upvalues: u7 (ref), u181 (ref), u180 (copy)
            local table_find_ret = table.find(u7, u181);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u180();
        end);
        table.insert(u7, u181);
        u7.EffectEmit12 = u181;

        local function u182() -- Line: 1182
            -- upvalues: EmitEffects (ref), u100 (copy)
            if false then
                return;
            end;

            EmitEffects(u100.TextFx);
        end;

        local u183 = nil;
        u183 = task.delay(14.4, function() -- Line: 55
            -- upvalues: u7 (ref), u183 (ref), u182 (copy)
            local table_find_ret = table.find(u7, u183);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u182();
        end);
        table.insert(u7, u183);
        u7.EffectEmit13 = u183;

        local function u184() -- Line: 1190
            -- upvalues: EmitEffects (ref), u100 (copy)
            if false then
                return;
            end;

            warn("ye");
            EmitEffects(u100.LastSceneFx.Fly);
        end;

        local u185 = nil;
        u185 = task.delay(14.833, function() -- Line: 55
            -- upvalues: u7 (ref), u185 (ref), u184 (copy)
            local table_find_ret = table.find(u7, u185);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u184();
        end);
        table.insert(u7, u185);
        u7.EffectEmit14 = u185;

        local function u190() -- Line: 1199
            -- upvalues: u100 (copy), TweenService (ref), u8 (ref), u7 (ref)
            if false then
                return;
            end;

            for i, descendant in u100.LastSceneFx.Hit:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                    descendant.TimeScale = 1;
                    local u186 = TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        TimeScale = 0.03
                    });
                    table.insert(u8, u186);
                    u186:Play();
                    local v187 = "ParticleDelay" .. tostring(i);

                    local function u188() -- Line: 1213
                        -- upvalues: u186 (copy)
                        u186:Destroy();
                    end;

                    local u189 = nil;
                    u189 = task.delay(0.4, function() -- Line: 55
                        -- upvalues: u7 (ref), u189 (ref), u188 (copy)
                        local table_find_ret = table.find(u7, u189);

                        if table_find_ret then
                            table.remove(u7, table_find_ret);
                        end;

                        u188();
                    end);
                    table.insert(u7, u189);
                    u7[v187] = u189;
                end;
            end;
        end;

        local u191 = nil;
        u191 = task.delay(15.933, function() -- Line: 55
            -- upvalues: u7 (ref), u191 (ref), u190 (copy)
            local table_find_ret = table.find(u7, u191);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u190();
        end);
        table.insert(u7, u191);
        u7.EffectEmit15 = u191;

        local function u206() -- Line: 1227
            -- upvalues: Char (ref), PlayerFromCharacter (ref), u7 (ref), u100 (copy), TweenService (ref), u8 (ref), script_vfx (ref)
            if false then
                return;
            end;

            local function u199() -- Line: 1234
                -- upvalues: Char (ref), PlayerFromCharacter (ref), u7 (ref)
                local u192 = Char:FindFirstChild("StandClone" .. tostring(PlayerFromCharacter.UserId));

                if u192 then
                    local u193 = 0;
                    local u194 = {};

                    for _, descendant in ipairs(u192:GetDescendants()) do
                        if descendant:IsA("BasePart") and (descendant.Name ~= "HumanoidRootPart" and (descendant.Transparency < 1 and not descendant.Name:find("Hitbox"))) then
                            u193 = u193 + 1;
                            u194[u193] = descendant;
                        end;
                    end;

                    local function u197() -- Line: 1251
                        -- upvalues: u192 (copy), u193 (ref), u194 (copy)
                        for i = 1, 6 do
                            task.wait(0.03916666666666666);

                            if not (u192 and u192.Parent) then
                                return;
                            end;

                            local v195 = i * 0.16666666666666666;
                            local _ = i;

                            for i2 = 1, u193 do
                                local v196;

                                if u194[i2] and u194[i2].Parent then
                                    u194[i2].LocalTransparencyModifier = v195;
                                    v196 = i2;
                                else
                                    v196 = i2;
                                end;
                            end;
                        end;
                    end;

                    local u198 = nil;
                    u198 = task.spawn(function() -- Line: 70
                        -- upvalues: u7 (ref), u198 (ref), u197 (copy)
                        local table_find_ret = table.find(u7, u198);

                        if table_find_ret then
                            table.remove(u7, table_find_ret);
                        end;

                        u197();
                    end);
                    table.insert(u7, u198);
                end;
            end;

            local u200 = nil;
            u200 = task.delay(0.6, function() -- Line: 55
                -- upvalues: u7 (ref), u200 (ref), u199 (copy)
                local table_find_ret = table.find(u7, u200);

                if table_find_ret then
                    table.remove(u7, table_find_ret);
                end;

                u199();
            end);
            table.insert(u7, u200);
            task.wait(0.5);

            for i, descendant in u100.LastSceneFx.Hit:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                    descendant.TimeScale = 1;
                    local u201 = TweenService:Create(descendant, TweenInfo.new(0.001, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        TimeScale = 1
                    });
                    table.insert(u8, u201);
                    u201:Play();
                    local v202 = "ParticleDelay|A" .. tostring(i);

                    local function u203() -- Line: 1277
                        -- upvalues: u201 (copy)
                        u201:Destroy();
                    end;

                    local u204 = nil;
                    u204 = task.delay(0.001, function() -- Line: 55
                        -- upvalues: u7 (ref), u204 (ref), u203 (copy)
                        local table_find_ret = table.find(u7, u204);

                        if table_find_ret then
                            table.remove(u7, table_find_ret);
                        end;

                        u203();
                    end);
                    table.insert(u7, u204);
                    u7[v202] = u204;
                end;
            end;

            local v205 = script_vfx.last:Clone();
            game.Debris:AddItem(v205, 5);
            v205:PivotTo(Char:GetPivot() * v205:GetAttribute("Offset"):Inverse());
            v205.Parent = game.Workspace.Thrown;
            shared.vfx.emit(v205);
        end;

        local u207 = nil;
        u207 = task.delay(16.55, function() -- Line: 55
            -- upvalues: u7 (ref), u207 (ref), u206 (copy)
            local table_find_ret = table.find(u7, u207);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u206();
        end);
        table.insert(u7, u207);
        u7.EffectEmit16 = u207;

        local function u208() -- Line: 1291
            -- upvalues: u90 (ref), TweenBeamColors (ref)
            if false then
                return;
            end;

            if u90 then
                for _, child in u90.CamPart:GetChildren() do
                    if child:IsA("Beam") then
                        TweenBeamColors(child, Color3.fromRGB(0, 0, 0), Color3.fromRGB(90, 90, 90), 0.25, 10);
                    end;
                end;
            end;

            task.wait(1.8);

            if false then
                return;
            end;

            if u90 then
                for _, child in u90.CamPart:GetChildren() do
                    if child:IsA("Beam") then
                        TweenBeamColors(child, Color3.fromRGB(90, 90, 90), Color3.fromRGB(0, 0, 0), 0.1833, 10);
                    end;
                end;
            end;

            task.wait(0.4);

            if false then
                return;
            end;

            if u90 then
                for _, child in u90.CamPart:GetChildren() do
                    if child:IsA("Beam") then
                        TweenBeamColors(child, Color3.fromRGB(0, 0, 0), Color3.fromRGB(255, 255, 255), 0.0833, 10);
                    end;
                end;
            end;

            task.wait(0.85);

            if false then
                return;
            end;

            if u90 then
                for _, child in u90.CamPart:GetChildren() do
                    if child:IsA("Beam") then
                        TweenBeamColors(child, Color3.fromRGB(255, 255, 255), Color3.fromRGB(0, 0, 0), 0.1, 10);
                    end;
                end;
            end;
        end;

        local u209 = nil;
        u209 = task.delay(13.266, function() -- Line: 55
            -- upvalues: u7 (ref), u209 (ref), u208 (copy)
            local table_find_ret = table.find(u7, u209);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u208();
        end);
        table.insert(u7, u209);
        u7.BeamColors = u209;

        if u94 and u95 then
            if false then
                return;
            end;

            if u90 then
                for i, descendant in u90.CamPart:GetDescendants() do
                    if descendant:IsA("Beam") then
                        descendant.Enabled = false;
                        u5["BeamChanged" .. tostring(i)] = descendant:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 1359
                            -- upvalues: descendant (copy)
                            if descendant.Enabled == true then
                                descendant.Enabled = false;
                            end;
                        end);
                    end;
                end;
            end;
        end;

        local function u210() -- Line: 1369
            -- upvalues: u90 (ref)
            if false then
                return;
            end;

            if u90 then
                u90.CamPart.Specs.Enabled = true;
                u90.CamPart.Specs1.Enabled = true;
                u90.CamPart.Specs2.Enabled = true;
            end;

            task.wait(11.85);

            if false then
                return;
            end;

            if u90 then
                u90.CamPart.Specs.Enabled = false;
                u90.CamPart.Specs1.Enabled = false;
                u90.CamPart.Specs2.Enabled = false;
            end;
        end;

        local u211 = nil;
        u211 = task.delay(1.033, function() -- Line: 55
            -- upvalues: u7 (ref), u211 (ref), u210 (copy)
            local table_find_ret = table.find(u7, u211);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u210();
        end);
        table.insert(u7, u211);
        u7.DesignatedEnable = u211;

        local function u212() -- Line: 1397
            -- upvalues: u100 (copy), TweenBeamColors (ref)
            if false then
                return;
            end;

            for _, child in u100.BarrageFx.WindBeams:GetChildren() do
                if child:IsA("Beam") then
                    TweenBeamColors(child, Color3.fromRGB(0, 0, 0), Color3.fromRGB(124, 124, 124), 0.2833, 10);
                end;
            end;

            task.wait(5.3);

            if false then
                return;
            end;

            for _, child in u100.BarrageFx.WindBeams:GetChildren() do
                if child:IsA("Beam") then
                    TweenBeamColors(child, Color3.fromRGB(124, 124, 124), Color3.fromRGB(0, 0, 0), 1.9666, 10);
                end;
            end;
        end;

        local u213 = nil;
        u213 = task.delay(6.333, function() -- Line: 55
            -- upvalues: u7 (ref), u213 (ref), u212 (copy)
            local table_find_ret = table.find(u7, u213);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u212();
        end);
        table.insert(u7, u213);
        u7.WindBeamColors = u213;

        local function u214() -- Line: 1417
            -- upvalues: u90 (ref), TweenBeamColors (ref)
            if false then
                return;
            end;

            if u90 then
                TweenBeamColors(u90.CamPart.Beams.M0.Beam3, Color3.fromRGB(22, 25, 31), Color3.fromRGB(0, 0, 0), 0.81666, 10);
                TweenBeamColors(u90.CamPart.Beams.M0.Beam2, Color3.fromRGB(255, 192, 103), Color3.fromRGB(0, 0, 0), 0.81666, 10);
                TweenBeamColors(u90.CamPart.Beams.M0.Beam1, Color3.fromRGB(255, 189, 76), Color3.fromRGB(0, 0, 0), 0.81666, 10);
            end;
        end;

        local u215 = nil;
        u215 = task.delay(3.966, function() -- Line: 55
            -- upvalues: u7 (ref), u215 (ref), u214 (copy)
            local table_find_ret = table.find(u7, u215);

            if table_find_ret then
                table.remove(u7, table_find_ret);
            end;

            u214();
        end);
        table.insert(u7, u215);
        u7.CameraBeamColors = u215;

        if false then
            return;
        end;

        if u90 then
            u16.CameraBeam1 = true;
            local Beam3 = u90.CamPart.Beams.M0.Beam3;

            if u4.CameraBeam1 then
                u4.CameraBeam1:Disconnect();
                u4.CameraBeam1 = nil;
            end;

            u16.CameraBeam1 = true;
            u15.CameraBeam1 = 1;
            CreateTweenLoop(Beam3, "CameraBeam1", 0);
            u16.CameraBeam2 = true;
            local Beam0 = u90.CamPart.Beams.M0.Beam0;

            if u4.CameraBeam2 then
                u4.CameraBeam2:Disconnect();
                u4.CameraBeam2 = nil;
            end;

            u16.CameraBeam2 = true;
            u15.CameraBeam2 = 1;
            CreateTweenLoop(Beam0, "CameraBeam2", 0);
            u16.ShadowBeam1 = true;
            local Beam = Head.ShadowBeams.B.Beam;

            if u4.ShadowBeam1 then
                u4.ShadowBeam1:Disconnect();
                u4.ShadowBeam1 = nil;
            end;

            u16.ShadowBeam1 = true;
            u15.ShadowBeam1 = 1;
            CreateTweenLoop(Beam, "ShadowBeam1", 0);
            u16.ShadowBeam2 = true;
            local Beam2 = Head.ShadowBeams.A.Beam;

            if u4.ShadowBeam2 then
                u4.ShadowBeam2:Disconnect();
                u4.ShadowBeam2 = nil;
            end;

            u16.ShadowBeam2 = true;
            u15.ShadowBeam2 = 1;
            CreateTweenLoop(Beam2, "ShadowBeam2", 0);
            u16.ShadowBeam3 = true;
            local Beam1 = Head.ShadowBeams.A.Beam1;

            if u4.ShadowBeam3 then
                u4.ShadowBeam3:Disconnect();
                u4.ShadowBeam3 = nil;
            end;

            u16.ShadowBeam3 = true;
            u15.ShadowBeam3 = 1;
            CreateTweenLoop(Beam1, "ShadowBeam3", 0);
            u16.WindBeam = true;
            local Wind = u100.BarrageFx.WindBeams.Wind;

            if u4.WindBeam then
                u4.WindBeam:Disconnect();
                u4.WindBeam = nil;
            end;

            u16.WindBeam = true;
            u15.WindBeam = 1;
            CreateTweenLoop(Wind, "WindBeam", 0);
            u16.WindBeam1 = true;
            local Wind1 = u100.BarrageFx.WindBeams.Wind1;

            if u4.WindBeam1 then
                u4.WindBeam1:Disconnect();
                u4.WindBeam1 = nil;
            end;

            u16.WindBeam1 = true;
            u15.WindBeam1 = 1;
            CreateTweenLoop(Wind1, "WindBeam1", 0);
            u16.WindBeam2 = true;
            local Wind2 = u100.BarrageFx.WindBeams.Wind2;

            if u4.WindBeam2 then
                u4.WindBeam2:Disconnect();
                u4.WindBeam2 = nil;
            end;

            u16.WindBeam2 = true;
            u15.WindBeam2 = 1;
            CreateTweenLoop(Wind2, "WindBeam2", 0);
            u16.WindBeam3 = true;
            local Wind3 = u100.BarrageFx.WindBeams.Wind3;

            if u4.WindBeam3 then
                u4.WindBeam3:Disconnect();
                u4.WindBeam3 = nil;
            end;

            u16.WindBeam3 = true;
            u15.WindBeam3 = 1;
            CreateTweenLoop(Wind3, "WindBeam3", 0);
            u16.WindBeam4 = true;
            local Wind4 = u100.BarrageFx.WindBeams.Wind4;

            if u4.WindBeam4 then
                u4.WindBeam4:Disconnect();
                u4.WindBeam4 = nil;
            end;

            u16.WindBeam4 = true;
            u15.WindBeam4 = 1;
            CreateTweenLoop(Wind4, "WindBeam4", 0);
            u16.WindBeam5 = true;
            local Wind5 = u100.BarrageFx.WindBeams.Wind5;

            if u4.WindBeam5 then
                u4.WindBeam5:Disconnect();
                u4.WindBeam5 = nil;
            end;

            u16.WindBeam5 = true;
            u15.WindBeam5 = 1;
            CreateTweenLoop(Wind5, "WindBeam5", 0);
            u16.WindBeam6 = true;
            local Wind6 = u100.BarrageFx.WindBeams.Wind6;

            if u4.WindBeam6 then
                u4.WindBeam6:Disconnect();
                u4.WindBeam6 = nil;
            end;

            u16.WindBeam6 = true;
            u15.WindBeam6 = 1;
            CreateTweenLoop(Wind6, "WindBeam6", 0);
            u16.WindBeam7 = true;
            local Wind7 = u100.BarrageFx.WindBeams.Wind7;

            if u4.WindBeam7 then
                u4.WindBeam7:Disconnect();
                u4.WindBeam7 = nil;
            end;

            u16.WindBeam7 = true;
            u15.WindBeam7 = 1;
            CreateTweenLoop(Wind7, "WindBeam7", 0);
        end;
    end;

    if false then
        return;
    end;

    local u216 = nil;
    u216 = task.spawn(function() -- Line: 70
        -- upvalues: u7 (ref), u216 (ref), firstEvent (copy)
        local table_find_ret = table.find(u7, u216);

        if table_find_ret then
            table.remove(u7, table_find_ret);
        end;

        firstEvent();
    end);
    table.insert(u7, u216);
end;

return v1;