-- ModuleScript: LightningEmote
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/LightningEmote

-- Decompiled with Potassium's decompiler.

local v1 = {};
local Players = game:GetService("Players");
local library = require(game.ReplicatedStorage.library);
local _ = library.PlayAttachment;
local _ = library.Maid;
local _ = library.Able;
local script_Threader = require(script.Threader);
local script_Line = require(script.Line);
local meshemit2 = require(game.ReplicatedStorage.Emotes.VFX.VfxMods.meshemit2);
local script_Lightning = require(script.Lightning);
local script_vfx = script.vfx;
local v2 = {};
v2.__index = v2;
Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local RunService = game:GetService("RunService");
game:GetService("HttpService");
local Lighting = game:GetService("Lighting");
local Debris = game:GetService("Debris");
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };

local function scheduleDestroy(u3) -- Line: 37
    task.delay(15, function() -- Line: 38
        -- upvalues: u3 (copy)
        if u3 and u3.Parent then
            u3:Destroy();
        end;
    end);
end;

local function simpleEmit(u4: userdata) -- Line: 45
    for _, descendant in u4:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            local Attribute = descendant:GetAttribute("EmitCount");

            if Attribute then
                local Attribute2 = descendant:GetAttribute("EmitDelay");

                if Attribute2 and Attribute2 > 0 then
                    task.delay(Attribute2, function() -- Line: 52
                        -- upvalues: descendant (copy), Attribute (copy)
                        descendant:Emit(Attribute);
                    end);
                else
                    descendant:Emit(Attribute);
                end;
            end;
        elseif descendant:IsA("Trail") then
            descendant.Enabled = true;
        elseif descendant:IsA("Beam") then
            descendant.Enabled = true;
        end;
    end;

    local u5 = u4:IsA("ParticleEmitter") and u4:GetAttribute("EmitCount");

    if u5 then
        local Attribute = u4:GetAttribute("EmitDelay");

        if Attribute and Attribute > 0 then
            task.delay(Attribute, function() -- Line: 71
                -- upvalues: u4 (copy), u5 (copy)
                u4:Emit(u5);
            end);

            return;
        end;

        u4:Emit(u5);
    end;
end;

local function emitMeshVFX(p6: userdata) -- Line: 81
    if not p6 then
        return;
    end;

    local function process(u7) -- Line: 84
        if not u7:IsA("ParticleEmitter") then
            if u7:IsA("Trail") or u7:IsA("Beam") then
                local v8 = u7:GetAttribute("EmitDelay") or 0;
                task.delay(v8, function() -- Line: 102
                    -- upvalues: u7 (copy)
                    if u7.Parent then
                        u7.Enabled = true;
                    end;
                end);
            end;

            return;
        end;

        local u9 = u7:GetAttribute("EmitCount") or u7:GetAttribute("Count");
        local v10 = u7:GetAttribute("EmitDelay") or 0;
        local u11 = u7:GetAttribute("EmitDuration") or u7:GetAttribute("Duration");
        task.delay(v10, function() -- Line: 90
            -- upvalues: u7 (copy), u9 (copy), u11 (copy)
            if not u7.Parent then
                return;
            end;

            if u9 then
                u7:Emit(u9);
            end;

            if u11 and u11 > 0 then
                u7.Enabled = true;
                task.wait(u11);

                if u7.Parent then
                    u7.Enabled = false;
                end;
            end;
        end);
    end;

    process(p6);

    for _, descendant in p6:GetDescendants() do
        process(descendant);
    end;
end;

local function toggleFX(u12, u13) -- Line: 116
    task.spawn(function() -- Line: 117
        -- upvalues: u12 (copy), u13 (copy)
        for _, descendant in u12:GetDescendants() do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                descendant.Enabled = u13;
            end;
        end;
    end);
end;

local function emitFX(u14) -- Line: 126
    task.spawn(function() -- Line: 127
        -- upvalues: u14 (copy)
        for _, descendant in u14:GetDescendants() do
            if descendant.ClassName == "ParticleEmitter" then
                local Attribute = descendant:GetAttribute("EmitCount");

                if Attribute then
                    local Attribute2 = descendant:GetAttribute("EmitDelay");

                    if Attribute2 then
                        task.delay(Attribute2, function() -- Line: 141
                            -- upvalues: descendant (copy), Attribute (copy)
                            descendant:Emit(Attribute);
                        end);
                    else
                        descendant:Emit(Attribute);
                    end;
                end;
            end;
        end;
    end);
end;

local Thrown = game.Workspace.Thrown;
local u15 = {};
local u16 = {};
local u17 = {};
local u18 = {
    Beam = {
        {
            Color = Color3.fromRGB(85, 125, 255)
        },
        {
            Color = Color3.fromRGB(222, 77, 0)
        }
    },
    Beam1 = {
        {
            Color = Color3.fromRGB(167, 167, 167)
        },
        {
            Color = Color3.fromRGB(108, 108, 108)
        }
    },
    Beam2 = {
        {
            Color = Color3.fromRGB(167, 167, 167)
        },
        {
            Color = Color3.fromRGB(108, 108, 108)
        }
    },
    Beam3 = {
        {
            Color = Color3.fromRGB(167, 167, 167)
        },
        {
            Color = Color3.fromRGB(108, 108, 108)
        }
    },
    Beam4 = {
        {
            Color = Color3.fromRGB(167, 167, 167)
        },
        {
            Color = Color3.fromRGB(108, 108, 108)
        }
    },
    DepthOfField = {
        {
            FocusDistance = 0,
            InFocusRadius = 0,
            FarIntensity = 0,
            NearIntensity = 0
        },
        {
            FocusDistance = 4.62,
            InFocusRadius = 0,
            FarIntensity = 0.461,
            NearIntensity = 1
        },
        {
            FocusDistance = 32.3,
            InFocusRadius = 0,
            FarIntensity = 0.592,
            NearIntensity = 10.269
        },
        {
            FocusDistance = 41.54,
            InFocusRadius = 0,
            FarIntensity = 0.615,
            NearIntensity = 0
        },
        {
            FocusDistance = 38.345,
            InFocusRadius = 0,
            FarIntensity = 0.568,
            NearIntensity = 0
        },
        {
            FocusDistance = 35.887,
            InFocusRadius = 0,
            FarIntensity = 0.531,
            NearIntensity = 1
        },
        {
            FocusDistance = 12.3,
            InFocusRadius = 0,
            FarIntensity = 0.455,
            NearIntensity = 0
        },
        {
            FocusDistance = 27.284,
            InFocusRadius = 0,
            FarIntensity = 0.404,
            NearIntensity = 0
        },
        {
            FocusDistance = 24.047,
            InFocusRadius = 0,
            FarIntensity = 0.356,
            NearIntensity = 0
        },
        {
            FocusDistance = 22.944,
            InFocusRadius = 22.31,
            FarIntensity = 0.3,
            NearIntensity = 1
        },
        {
            FocusDistance = 0,
            InFocusRadius = 0,
            FarIntensity = 1,
            NearIntensity = 1
        },
        {
            FocusDistance = 0,
            InFocusRadius = 0,
            FarIntensity = 0.87,
            NearIntensity = 0.87
        },
        {
            FocusDistance = 12.3,
            InFocusRadius = 1.495,
            FarIntensity = 1,
            NearIntensity = 0.671
        },
        {
            FocusDistance = 0,
            InFocusRadius = 6.54,
            FarIntensity = 1,
            NearIntensity = 0
        },
        {
            FocusDistance = 21.053,
            InFocusRadius = 5.45,
            FarIntensity = 0.745,
            NearIntensity = 0
        },
        {
            FocusDistance = 40,
            InFocusRadius = 4.469,
            FarIntensity = 1,
            NearIntensity = 0.346
        },
        {
            FocusDistance = 0,
            InFocusRadius = 7.31,
            FarIntensity = 1,
            NearIntensity = 0
        },
        {
            FocusDistance = 0,
            InFocusRadius = 0,
            FarIntensity = 0,
            NearIntensity = 0
        },
        {
            FocusDistance = 0,
            InFocusRadius = 0,
            FarIntensity = 0,
            NearIntensity = 0
        },
        {
            FocusDistance = 1,
            InFocusRadius = 1,
            FarIntensity = 1,
            NearIntensity = 1
        },
        {
            FocusDistance = 75.38,
            InFocusRadius = 20,
            FarIntensity = 1,
            NearIntensity = 1
        },
        {
            FocusDistance = 4.62,
            InFocusRadius = 0,
            FarIntensity = 0.746,
            NearIntensity = 1
        },
        {
            FocusDistance = 0,
            InFocusRadius = 13.845,
            FarIntensity = 0.554,
            NearIntensity = 1
        },
        {
            FocusDistance = 24.62,
            InFocusRadius = 0,
            FarIntensity = 0.323,
            NearIntensity = 1
        },
        {
            FocusDistance = 70.76,
            InFocusRadius = 13.845,
            FarIntensity = 1,
            NearIntensity = 1
        },
        {
            FocusDistance = 0,
            InFocusRadius = 5.77,
            FarIntensity = 0.592,
            NearIntensity = 1
        },
        {
            FocusDistance = 0,
            InFocusRadius = 5.77,
            FarIntensity = 0.592,
            NearIntensity = 1
        },
        {
            FocusDistance = 0,
            InFocusRadius = 0,
            FarIntensity = 0,
            NearIntensity = 0
        }
    },
    ColorSkill = {
        {
            Brightness = 0,
            Contrast = 0,
            Saturation = 0,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = 0.1,
            Contrast = 0.4,
            Saturation = 0.2,
            TintColor = Color3.fromRGB(255, 123, 123)
        },
        {
            Brightness = -0.1,
            Contrast = 0.322,
            Saturation = 0,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = 0,
            Contrast = 0,
            Saturation = 0,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = 0,
            Contrast = 0.2,
            Saturation = 0.3,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = 0,
            Contrast = 0.2,
            Saturation = 0.3,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = 0.1,
            Contrast = 0.4,
            Saturation = 0.2,
            TintColor = Color3.fromRGB(157, 199, 255)
        },
        {
            Brightness = 0.1,
            Contrast = 0.2,
            Saturation = 0.7,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = 0.062,
            Contrast = 0.2,
            Saturation = 0.546,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = 0.5,
            Contrast = 0.45,
            Saturation = 0.544,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = 0.062,
            Contrast = 0.2,
            Saturation = 0.546,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = 0,
            Contrast = 0.2,
            Saturation = 0.3,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        {
            Brightness = 0,
            Contrast = 0,
            Saturation = 0,
            TintColor = Color3.fromRGB(255, 255, 255)
        }
    },
    Lighting = { {
            EnvironmentDiffuseScale = 0,
            EnvironmentSpecularScale = 0
        }, {
            EnvironmentDiffuseScale = 1,
            EnvironmentSpecularScale = 1
        }, {
            EnvironmentDiffuseScale = 1,
            EnvironmentSpecularScale = 1
        }, {
            EnvironmentDiffuseScale = 0,
            EnvironmentSpecularScale = 0
        } },
    Bloom = { {
            Intensity = 1,
            Size = 24,
            Threshold = 2
        }, {
            Intensity = 5,
            Size = 56,
            Threshold = 1.2
        }, {
            Intensity = 5,
            Size = 56,
            Threshold = 1.2
        }, {
            Intensity = 1,
            Size = 24,
            Threshold = 2
        }, {
            Intensity = 1,
            Size = 24,
            Threshold = 2
        } },
    Atmosphere = {
        {
            Density = 0.3,
            Haze = 0,
            Color = Color3.fromRGB(255, 255, 255),
            Decay = Color3.fromRGB(255, 255, 255)
        },
        {
            Density = 0.3,
            Haze = 15,
            Color = Color3.fromRGB(0, 0, 0),
            Decay = Color3.fromRGB(0, 0, 0)
        },
        {
            Density = 0.3,
            Haze = 10,
            Color = Color3.fromRGB(0, 0, 0),
            Decay = Color3.fromRGB(0, 0, 0)
        },
        {
            Density = 0.3,
            Haze = 0,
            Color = Color3.fromRGB(255, 255, 255),
            Decay = Color3.fromRGB(255, 255, 255)
        }
    },
    Highlight = { {
            FillTransparency = 1
        }, {
            FillTransparency = 0
        }, {
            FillTransparency = 0
        }, {
            FillTransparency = 1
        } },
    Highlight2 = { {
            FillTransparency = 1
        }, {
            FillTransparency = 0
        }, {
            FillTransparency = 0
        }, {
            FillTransparency = 1
        } }
};
local u19 = {
    Beam = { TweenInfo.new(8.95, Enum.EasingStyle.Linear), TweenInfo.new(9.65, Enum.EasingStyle.Linear) },
    Beam1 = { TweenInfo.new(8.95, Enum.EasingStyle.Linear), TweenInfo.new(9.65, Enum.EasingStyle.Linear) },
    Beam2 = { TweenInfo.new(8.95, Enum.EasingStyle.Linear), TweenInfo.new(9.65, Enum.EasingStyle.Linear) },
    Beam3 = { TweenInfo.new(8.95, Enum.EasingStyle.Linear), TweenInfo.new(9.65, Enum.EasingStyle.Linear) },
    Beam4 = { TweenInfo.new(8.95, Enum.EasingStyle.Linear), TweenInfo.new(9.65, Enum.EasingStyle.Linear) },
    DepthOfField = {
        TweenInfo.new(0.533, Enum.EasingStyle.Linear),
        TweenInfo.new(0.75, Enum.EasingStyle.Linear),
        TweenInfo.new(0.917, Enum.EasingStyle.Linear),
        TweenInfo.new(1.35, Enum.EasingStyle.Linear),
        TweenInfo.new(1.567, Enum.EasingStyle.Linear),
        TweenInfo.new(1.733, Enum.EasingStyle.Linear),
        TweenInfo.new(1.817, Enum.EasingStyle.Linear),
        TweenInfo.new(2.2, Enum.EasingStyle.Linear),
        TweenInfo.new(2.35, Enum.EasingStyle.Linear),
        TweenInfo.new(2.383, Enum.EasingStyle.Linear),
        TweenInfo.new(2.5, Enum.EasingStyle.Linear),
        TweenInfo.new(2.717, Enum.EasingStyle.Linear),
        TweenInfo.new(2.85, Enum.EasingStyle.Linear),
        TweenInfo.new(3.167, Enum.EasingStyle.Linear),
        TweenInfo.new(3.333, Enum.EasingStyle.Linear),
        TweenInfo.new(3.483, Enum.EasingStyle.Linear),
        TweenInfo.new(3.717, Enum.EasingStyle.Linear),
        TweenInfo.new(3.933, Enum.EasingStyle.Linear),
        TweenInfo.new(4.083, Enum.EasingStyle.Linear),
        TweenInfo.new(4.167, Enum.EasingStyle.Linear),
        TweenInfo.new(4.783, Enum.EasingStyle.Linear),
        TweenInfo.new(5.417, Enum.EasingStyle.Linear),
        TweenInfo.new(5.85, Enum.EasingStyle.Linear),
        TweenInfo.new(6.583, Enum.EasingStyle.Linear),
        TweenInfo.new(7.05, Enum.EasingStyle.Linear),
        TweenInfo.new(7.533, Enum.EasingStyle.Linear),
        TweenInfo.new(8.233, Enum.EasingStyle.Linear),
        TweenInfo.new(8.267, Enum.EasingStyle.Linear)
    },
    ColorSkill = {
        TweenInfo.new(1.567, Enum.EasingStyle.Linear),
        TweenInfo.new(1.617, Enum.EasingStyle.Linear),
        TweenInfo.new(2.117, Enum.EasingStyle.Linear),
        TweenInfo.new(4.167, Enum.EasingStyle.Linear),
        TweenInfo.new(4.45, Enum.EasingStyle.Linear),
        TweenInfo.new(6.617, Enum.EasingStyle.Linear),
        TweenInfo.new(6.717, Enum.EasingStyle.Linear),
        TweenInfo.new(7.217, Enum.EasingStyle.Linear),
        TweenInfo.new(8.25, Enum.EasingStyle.Linear),
        TweenInfo.new(8.267, Enum.EasingStyle.Linear),
        TweenInfo.new(8.533, Enum.EasingStyle.Linear),
        TweenInfo.new(9.95, Enum.EasingStyle.Linear),
        TweenInfo.new(9.983, Enum.EasingStyle.Linear)
    },
    Lighting = {
        TweenInfo.new(4.433, Enum.EasingStyle.Linear),
        TweenInfo.new(5.017, Enum.EasingStyle.Linear),
        TweenInfo.new(9.767, Enum.EasingStyle.Linear),
        TweenInfo.new(9.983, Enum.EasingStyle.Linear)
    },
    Bloom = {
        TweenInfo.new(3.117, Enum.EasingStyle.Linear),
        TweenInfo.new(3.417, Enum.EasingStyle.Linear),
        TweenInfo.new(4.167, Enum.EasingStyle.Linear),
        TweenInfo.new(4.633, Enum.EasingStyle.Linear),
        TweenInfo.new(8.35, Enum.EasingStyle.Linear)
    },
    Atmosphere = {
        TweenInfo.new(4.133, Enum.EasingStyle.Linear),
        TweenInfo.new(4.233, Enum.EasingStyle.Linear),
        TweenInfo.new(9.783, Enum.EasingStyle.Linear),
        TweenInfo.new(9.983, Enum.EasingStyle.Linear)
    },
    Highlight = {
        TweenInfo.new(8.25, Enum.EasingStyle.Linear),
        TweenInfo.new(8.267, Enum.EasingStyle.Linear),
        TweenInfo.new(9.467, Enum.EasingStyle.Linear),
        TweenInfo.new(9.533, Enum.EasingStyle.Linear)
    },
    Highlight2 = {
        TweenInfo.new(8.25, Enum.EasingStyle.Linear),
        TweenInfo.new(8.267, Enum.EasingStyle.Linear),
        TweenInfo.new(9.467, Enum.EasingStyle.Linear),
        TweenInfo.new(9.533, Enum.EasingStyle.Linear)
    }
};

local function CreateTweenLoop(u20, u21, p22) -- Line: 385
    -- upvalues: u16 (copy), u18 (copy), u19 (copy), u17 (copy), u15 (copy), TweenService (copy), CreateTweenLoop (copy)
    if not u16[u21] then
        u16[u21] = 1;
    end;

    local u23 = u16[u21];
    local v24 = u18[u21] and u18[u21][u23];
    local v25 = u19[u21] and u19[u21][u23];

    if not (v25 and v24) then
        u16[u21] = 1;
        u17[u21] = false;

        if u15[u21] then
            u15[u21]:Disconnect();
            u15[u21] = nil;
        end;

        return;
    end;

    if u15[u21] then
        u15[u21]:Disconnect();
    end;

    local Time = v25.Time;
    local math_max_ret = math.max(0, Time - (p22 or 0));
    local v26 = TweenService:Create(u20, TweenInfo.new(math_max_ret, v25.EasingStyle, v25.EasingDirection or Enum.EasingDirection.In), v24);
    v26:Play();
    u15[u21] = v26.Completed:Connect(function() -- Line: 424
        -- upvalues: u15 (ref), u21 (copy), u16 (ref), u23 (copy), u18 (ref), u17 (ref), CreateTweenLoop (ref), u20 (copy), Time (copy)
        u15[u21]:Disconnect();
        u15[u21] = nil;
        u16[u21] = u23 + 1;

        if u16[u21] > #u18[u21] then
            u16[u21] = 1;
            u17[u21] = false;
        end;

        if u17[u21] then
            CreateTweenLoop(u20, u21, Time);
        end;
    end);
end;

local function StartTweenLoop(p27, p28) -- Line: 441
    -- upvalues: u15 (copy), u17 (copy), u16 (copy), CreateTweenLoop (copy)
    if u15[p28] then
        u15[p28]:Disconnect();
        u15[p28] = nil;
    end;

    u17[p28] = true;
    u16[p28] = 1;
    CreateTweenLoop(p27, p28, 0);
end;

local function isLocalCharacter(p29) -- Line: 455
    -- upvalues: Players (copy)
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character == p29;
    end;

    return LocalPlayer;
end;

local u181 = {
    {
        Time = 0,

        Fn = function(p30: table) -- Line: 464, Name: Fn
            if not p30.IsCutscene then
                return;
            end;

            local kakashicamrig = p30.Character:FindFirstChild("kakashicamrig");

            if kakashicamrig then
                local M1 = kakashicamrig.CamPart.Beams.M1;
                local u31 = true;
                task.spawn(function() -- Line: 117
                    -- upvalues: M1 (copy), u31 (copy)
                    for _, descendant in M1:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                            descendant.Enabled = u31;
                        end;
                    end;
                end);
            end;
        end
    },
    {
        Time = 1.633,

        Fn = function(p32: table) -- Line: 478, Name: Fn
            -- upvalues: script_vfx (copy), Thrown (copy)
            local Character = p32.Character;
            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");
            local Cleanup = p32.Cleanup;
            local u33 = script_vfx.SharingunFx:Clone();
            task.delay(15, function() -- Line: 38
                -- upvalues: u33 (copy)
                if u33 and u33.Parent then
                    u33:Destroy();
                end;
            end);
            task.spawn(Cleanup, u33);
            u33.CFrame = HumanoidRootPart.CFrame;
            u33.Parent = Thrown;
            task.spawn(function() -- Line: 127
                -- upvalues: u33 (copy)
                for _, descendant in u33:GetDescendants() do
                    if descendant.ClassName == "ParticleEmitter" then
                        local Attribute = descendant:GetAttribute("EmitCount");

                        if Attribute then
                            local Attribute2 = descendant:GetAttribute("EmitDelay");

                            if Attribute2 then
                                task.delay(Attribute2, function() -- Line: 141
                                    -- upvalues: descendant (copy), Attribute (copy)
                                    descendant:Emit(Attribute);
                                end);
                            else
                                descendant:Emit(Attribute);
                            end;
                        end;
                    end;
                end;
            end);
            local u34 = script_vfx.HeadFx:Clone();
            task.delay(15, function() -- Line: 38
                -- upvalues: u34 (copy)
                if u34 and u34.Parent then
                    u34:Destroy();
                end;
            end);
            game.Debris:AddItem(u34, 4);
            u34.Anchored = false;
            u34.Massless = true;
            u34.CanCollide = false;
            u34.Parent = workspace.Thrown;
            u34.Transparency = 1;
            u34.HeadFx.Part0 = Character.Head;
            u34.HeadFx.Part1 = u34;
            local EyesFx = u34.EyesFx;
            task.spawn(function() -- Line: 127
                -- upvalues: EyesFx (copy)
                for _, descendant in EyesFx:GetDescendants() do
                    if descendant.ClassName == "ParticleEmitter" then
                        local Attribute = descendant:GetAttribute("EmitCount");

                        if Attribute then
                            local Attribute2 = descendant:GetAttribute("EmitDelay");

                            if Attribute2 then
                                task.delay(Attribute2, function() -- Line: 141
                                    -- upvalues: descendant (copy), Attribute (copy)
                                    descendant:Emit(Attribute);
                                end);
                            else
                                descendant:Emit(Attribute);
                            end;
                        end;
                    end;
                end;
            end);
        end
    },
    {
        Time = 2.283,

        Fn = function(p35: table) -- Line: 507, Name: Fn
            if not p35.IsCutscene then
                return;
            end;

            local kakashicamrig = p35.Character:FindFirstChild("kakashicamrig");

            if kakashicamrig then
                local TransitionFx = kakashicamrig.TransitionFx;
                local u36 = true;
                task.spawn(function() -- Line: 117
                    -- upvalues: TransitionFx (copy), u36 (copy)
                    for _, descendant in TransitionFx:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                            descendant.Enabled = u36;
                        end;
                    end;
                end);
            end;
        end
    },
    {
        Time = 3.217,
        Threaded = true,

        Fn = function(p37: table) -- Line: 521, Name: Fn
            -- upvalues: script_Line (copy), script_vfx (copy), Thrown (copy), emitMeshVFX (copy)
            local Character = p37.Character;
            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");
            local Cleanup = p37.Cleanup;
            local v38 = p37.IsCutscene and Character:FindFirstChild("kakashicamrig");

            if v38 then
                local M2 = v38.CamPart.Beams.M2;
                local u39 = true;
                task.spawn(function() -- Line: 117
                    -- upvalues: M2 (copy), u39 (copy)
                    for _, descendant in M2:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                            descendant.Enabled = u39;
                        end;
                    end;
                end);
                local TransitionFx = v38.TransitionFx;
                local u40 = false;
                task.spawn(function() -- Line: 117
                    -- upvalues: TransitionFx (copy), u40 (copy)
                    for _, descendant in TransitionFx:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                            descendant.Enabled = u40;
                        end;
                    end;
                end);
            end;

            task.wait(0.01);
            task.spawn(script_Line, 55, HumanoidRootPart.CFrame * CFrame.new(0.702, 1.4450000000000003, 0));
            local u41 = script_vfx.WarpFx:Clone();
            task.delay(15, function() -- Line: 38
                -- upvalues: u41 (copy)
                if u41 and u41.Parent then
                    u41:Destroy();
                end;
            end);
            task.spawn(Cleanup, u41);
            u41.CFrame = HumanoidRootPart.CFrame * CFrame.new(-0.782726765, 1.18564892, -0.32432121, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            u41.Name = Character.Name .. "sumchillaxWarpOk";
            u41.Parent = Thrown;
            local u42 = true;
            task.spawn(function() -- Line: 117
                -- upvalues: u41 (copy), u42 (copy)
                for _, descendant in u41:GetDescendants() do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                        descendant.Enabled = u42;
                    end;
                end;
            end);

            for _, descendant in u41:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 547
                        -- upvalues: descendant (copy)
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end);
                end;
            end;

            local u43 = script_vfx.Mesh.Flipbook1.Wave:Clone();
            task.delay(15, function() -- Line: 38
                -- upvalues: u43 (copy)
                if u43 and u43.Parent then
                    u43:Destroy();
                end;
            end);
            task.spawn(Cleanup, u43);
            u43:PivotTo(HumanoidRootPart.CFrame * CFrame.new(-0.396772504, -3.21936464, 0.418985367, 0, 1, 0, 1, 0, 0, 0, 0, -1));
            u43.Parent = Thrown;
            emitMeshVFX(u43);
        end
    },
    {
        Time = 3.267,

        Fn = function(p44: table) -- Line: 565, Name: Fn
            -- upvalues: script_vfx (copy), Debris (copy), Thrown (copy), meshemit2 (copy), emitMeshVFX (copy)
            local Character = p44.Character;
            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");
            local Cleanup = p44.Cleanup;
            local u45 = script_vfx.Mesh.warpmeshes:Clone();
            task.delay(15, function() -- Line: 38
                -- upvalues: u45 (copy)
                if u45 and u45.Parent then
                    u45:Destroy();
                end;
            end);
            task.spawn(Cleanup, u45);
            Debris:AddItem(u45, 15);
            u45:PivotTo(HumanoidRootPart.CFrame);
            u45.Name = Character.Name .. "warprwaprwarpMeshess";
            u45.Parent = Thrown;

            for _, child in u45:GetChildren() do
                if child:IsA("Model") then
                    task.spawn(meshemit2, child);
                end;
            end;

            local u46 = script_vfx.Trail:Clone();
            task.delay(15, function() -- Line: 38
                -- upvalues: u46 (copy)
                if u46 and u46.Parent then
                    u46:Destroy();
                end;
            end);
            task.spawn(Cleanup, u46);
            Debris:AddItem(u46, 15);
            u46.CFrame = HumanoidRootPart.CFrame * CFrame.new(
                0,
                -3.13946939,
                0,
                1.91068547e-15,
                4.37113883e-8,
                1,
                1,
                -4.37113883e-8,
                0,
                4.37113883e-8,
                1,
                -4.37113883e-8
            );
            u46.Name = Character.Name .. "trailtrailtail";
            u46.Parent = Thrown;
            emitMeshVFX(u46);
        end
    },
    {
        Time = 3.35,

        Fn = function(p47: table) -- Line: 598, Name: Fn
            -- upvalues: script_vfx (copy), Debris (copy), Thrown (copy), emitMeshVFX (copy)
            local Character = p47.Character;
            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");
            local Cleanup = p47.Cleanup;
            local u48 = script_vfx.Mesh.glassmeshes:Clone();
            task.delay(15, function() -- Line: 38
                -- upvalues: u48 (copy)
                if u48 and u48.Parent then
                    u48:Destroy();
                end;
            end);
            task.spawn(Cleanup, u48);
            Debris:AddItem(u48, 15);
            u48:PivotTo(HumanoidRootPart.CFrame);
            u48.Name = Character.Name .. "glassmesheshaha";
            u48.Parent = Thrown;
            emitMeshVFX(u48);
        end
    },
    {
        Time = 3.433,
        Threaded = true,

        Fn = function(p49: table) -- Line: 617, Name: Fn
            -- upvalues: Thrown (copy), meshemit2 (copy), emitMeshVFX (copy)
            local Character = p49.Character;
            local v50 = Thrown:FindFirstChild(Character.Name .. "warprwaprwarpMeshess");

            if v50 then
                for _, child in v50:GetChildren() do
                    if child:IsA("Model") then
                        task.spawn(meshemit2, child);
                    end;
                end;
            end;

            local v51 = Thrown:FindFirstChild(Character.Name .. "glassmesheshaha");

            if v51 then
                emitMeshVFX(v51);
            end;

            local v52 = Thrown:FindFirstChild(Character.Name .. "trailtrailtail");

            if v52 then
                emitMeshVFX(v52);
            end;
        end
    },
    {
        Time = 3.55,

        Fn = function(p53: table) -- Line: 644, Name: Fn
            -- upvalues: Thrown (copy), emitMeshVFX (copy)
            local v54 = Thrown:FindFirstChild(p53.Character.Name .. "glassmesheshaha");

            if v54 then
                emitMeshVFX(v54);
            end;
        end
    },
    {
        Time = 3.667,

        Fn = function(p55: table) -- Line: 656, Name: Fn
            -- upvalues: Thrown (copy), meshemit2 (copy), emitMeshVFX (copy)
            local Character = p55.Character;
            local v56 = Thrown:FindFirstChild(Character.Name .. "warprwaprwarpMeshess");

            if v56 then
                for _, child in v56:GetChildren() do
                    if child:IsA("Model") then
                        task.spawn(meshemit2, child);
                    end;
                end;
            end;

            local v57 = Thrown:FindFirstChild(Character.Name .. "glassmesheshaha");

            if v57 then
                emitMeshVFX(v57);
            end;

            local v58 = Thrown:FindFirstChild(Character.Name .. "trailtrailtail");

            if v58 then
                emitMeshVFX(v58);
            end;
        end
    },
    {
        Time = 3.767,

        Fn = function(p59: table) -- Line: 683, Name: Fn
            -- upvalues: Thrown (copy), emitMeshVFX (copy)
            local v60 = Thrown:FindFirstChild(p59.Character.Name .. "glassmesheshaha");

            if v60 then
                emitMeshVFX(v60);
            end;
        end
    },
    {
        Time = 3.883,

        Fn = function(p61: table) -- Line: 695, Name: Fn
            -- upvalues: Thrown (copy), meshemit2 (copy), emitMeshVFX (copy)
            local Character = p61.Character;
            local v62 = Thrown:FindFirstChild(Character.Name .. "warprwaprwarpMeshess");

            if v62 then
                for _, child in v62:GetChildren() do
                    if child:IsA("Model") then
                        task.spawn(meshemit2, child);
                    end;
                end;
            end;

            local v63 = Thrown:FindFirstChild(Character.Name .. "glassmesheshaha");

            if v63 then
                emitMeshVFX(v63);
            end;

            local u64 = Thrown:FindFirstChild(Character.Name .. "sumchillaxWarpOk");

            if u64 then
                local u65 = false;
                task.spawn(function() -- Line: 117
                    -- upvalues: u64 (copy), u65 (copy)
                    for _, descendant in u64:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                            descendant.Enabled = u65;
                        end;
                    end;
                end);
            end;

            local v66 = Thrown:FindFirstChild(Character.Name .. "trailtrailtail");

            if v66 then
                emitMeshVFX(v66);
            end;
        end
    },
    {
        Time = 4.167,

        Fn = function(p67: table) -- Line: 727, Name: Fn
            if not p67.IsCutscene then
                return;
            end;

            local kakashicamrig = p67.Character:FindFirstChild("kakashicamrig");

            if kakashicamrig then
                local M2 = kakashicamrig.CamPart.Beams.M2;
                local u68 = false;
                task.spawn(function() -- Line: 117
                    -- upvalues: M2 (copy), u68 (copy)
                    for _, descendant in M2:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                            descendant.Enabled = u68;
                        end;
                    end;
                end);
            end;
        end
    },
    {
        Time = 4.217,

        Fn = function(p69: table) -- Line: 741, Name: Fn
            -- upvalues: script_vfx (copy), Thrown (copy)
            local Character = p69.Character;
            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");
            local Cleanup = p69.Cleanup;

            if p69.IsCutscene then
                local u70 = script_vfx.Map:Clone();
                task.delay(15, function() -- Line: 38
                    -- upvalues: u70 (copy)
                    if u70 and u70.Parent then
                        u70:Destroy();
                    end;
                end);
                u70.Name = "_KamuiMap";
                task.spawn(Cleanup, u70);
                u70:PivotTo(HumanoidRootPart.CFrame * CFrame.new(0, 16.893, 0));
                u70.Name = Character.Name .. " kamuiMapp";
                u70.Parent = Thrown;
            end;

            local u71 = script_vfx.LinesFx:Clone();
            task.delay(15, function() -- Line: 38
                -- upvalues: u71 (copy)
                if u71 and u71.Parent then
                    u71:Destroy();
                end;
            end);
            task.spawn(Cleanup, u71);
            u71.CFrame = HumanoidRootPart.CFrame * CFrame.new(-1.0803566, 57.1100273, 9.02706432, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            u71.Name = Character.Name .. "linesFXlinesFXff";
            u71.Parent = Thrown;
            local u72 = true;
            task.spawn(function() -- Line: 117
                -- upvalues: u71 (copy), u72 (copy)
                for _, descendant in u71:GetDescendants() do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                        descendant.Enabled = u72;
                    end;
                end;
            end);
        end
    },
    {
        Time = 4.983,

        Fn = function(p73: table) -- Line: 769, Name: Fn
            -- upvalues: Thrown (copy)
            local u74 = Thrown:FindFirstChild(p73.Character.Name .. "linesFXlinesFXff");

            if u74 then
                local u75 = false;
                task.spawn(function() -- Line: 117
                    -- upvalues: u74 (copy), u75 (copy)
                    for _, descendant in u74:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                            descendant.Enabled = u75;
                        end;
                    end;
                end);
            end;
        end
    },
    {
        Time = 5.483,

        Fn = function(p76: table) -- Line: 781, Name: Fn
            -- upvalues: script_vfx (copy), Thrown (copy)
            local HumanoidRootPart = p76.Character:FindFirstChild("HumanoidRootPart");
            local Cleanup = p76.Cleanup;
            local u77 = script_vfx.SmokeFx:Clone();
            task.delay(15, function() -- Line: 38
                -- upvalues: u77 (copy)
                if u77 and u77.Parent then
                    u77:Destroy();
                end;
            end);
            task.spawn(Cleanup, u77);
            u77.CFrame = HumanoidRootPart.CFrame * CFrame.new(-0.699073195, -2.92538452, 9.51296711, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            u77.Parent = Thrown;
            task.spawn(function() -- Line: 127
                -- upvalues: u77 (copy)
                for _, descendant in u77:GetDescendants() do
                    if descendant.ClassName == "ParticleEmitter" then
                        local Attribute = descendant:GetAttribute("EmitCount");

                        if Attribute then
                            local Attribute2 = descendant:GetAttribute("EmitDelay");

                            if Attribute2 then
                                task.delay(Attribute2, function() -- Line: 141
                                    -- upvalues: descendant (copy), Attribute (copy)
                                    descendant:Emit(Attribute);
                                end);
                            else
                                descendant:Emit(Attribute);
                            end;
                        end;
                    end;
                end;
            end);
        end
    },
    {
        Time = 6.817,

        Fn = function(p78: table) -- Line: 798, Name: Fn
            -- upvalues: script_vfx (copy), Thrown (copy), meshemit2 (copy), emitMeshVFX (copy)
            local Character = p78.Character;
            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");
            local Cleanup = p78.Cleanup;
            local u79 = script_vfx.Warp2Fx:Clone();
            task.delay(15, function() -- Line: 38
                -- upvalues: u79 (copy)
                if u79 and u79.Parent then
                    u79:Destroy();
                end;
            end);
            task.spawn(Cleanup, u79);
            u79.CFrame = HumanoidRootPart.CFrame * CFrame.new(0.149822712, 7.29647064, 62.0304985, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            u79.Name = Character.Name .. "warp2fxfxxOkHaha";
            u79.Parent = Thrown;
            task.spawn(function() -- Line: 127
                -- upvalues: u79 (copy)
                for _, descendant in u79:GetDescendants() do
                    if descendant.ClassName == "ParticleEmitter" then
                        local Attribute = descendant:GetAttribute("EmitCount");

                        if Attribute then
                            local Attribute2 = descendant:GetAttribute("EmitDelay");

                            if Attribute2 then
                                task.delay(Attribute2, function() -- Line: 141
                                    -- upvalues: descendant (copy), Attribute (copy)
                                    descendant:Emit(Attribute);
                                end);
                            else
                                descendant:Emit(Attribute);
                            end;
                        end;
                    end;
                end;
            end);
            local u80 = true;
            task.spawn(function() -- Line: 117
                -- upvalues: u79 (copy), u80 (copy)
                for _, descendant in u79:GetDescendants() do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                        descendant.Enabled = u80;
                    end;
                end;
            end);
            local u81 = script_vfx.Mesh.warpmeshes2:Clone();
            task.delay(15, function() -- Line: 38
                -- upvalues: u81 (copy)
                if u81 and u81.Parent then
                    u81:Destroy();
                end;
            end);
            task.spawn(Cleanup, u81);
            u81:PivotTo(HumanoidRootPart.CFrame);
            u81.Name = Character.Name .. "warpmeshes2hah hxhxMeshes";
            u81.Parent = Thrown;

            for _, child in u81:GetChildren() do
                if child:IsA("Model") then
                    task.spawn(meshemit2, child);
                end;
            end;

            local u82 = script_vfx.Mesh.Flipbook2.Wave:Clone();
            task.delay(15, function() -- Line: 38
                -- upvalues: u82 (copy)
                if u82 and u82.Parent then
                    u82:Destroy();
                end;
            end);
            task.spawn(Cleanup, u82);
            u82:PivotTo(HumanoidRootPart.CFrame * CFrame.new(-1.50992179, -3.21936464, 54.6563644, 0, 1, 0, 1, 0, 0, 0, 0, -1));
            u82.Parent = Thrown;
            emitMeshVFX(u82);
            local u83 = script_vfx.Trail1:Clone();
            task.delay(15, function() -- Line: 38
                -- upvalues: u83 (copy)
                if u83 and u83.Parent then
                    u83:Destroy();
                end;
            end);
            task.spawn(Cleanup, u83);
            u83.CFrame = HumanoidRootPart.CFrame * CFrame.new(2.22846916e-6, 4.18277025, 50.9814301, 0, 0, 1, 1, 0, 0, 0, 1, 0);
            u83.Name = Character.Name .. "trailfx2 de stuff ok";
            u83.Parent = Thrown;
            emitMeshVFX(u83);
        end
    },
    {
        Time = 6.967,

        Fn = function(p84: table) -- Line: 845, Name: Fn
            -- upvalues: Thrown (copy), meshemit2 (copy), script_vfx (copy), emitMeshVFX (copy)
            local Character = p84.Character;
            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");
            local v85 = Character:FindFirstChild("Left Arm");
            local Cleanup = p84.Cleanup;
            local v86 = Thrown:FindFirstChild(Character.Name .. "warpmeshes2hah hxhxMeshes");

            if v86 then
                for _, child in v86:GetChildren() do
                    if child:IsA("Model") then
                        task.spawn(meshemit2, child);
                    end;
                end;
            end;

            local u87 = script_vfx.ChidoriFx:Clone();
            task.delay(15, function() -- Line: 38
                -- upvalues: u87 (copy)
                if u87 and u87.Parent then
                    u87:Destroy();
                end;
            end);
            task.spawn(Cleanup, u87);
            local Motor6D = Instance.new("Motor6D");
            task.delay(15, function() -- Line: 38
                -- upvalues: Motor6D (copy)
                if Motor6D and Motor6D.Parent then
                    Motor6D:Destroy();
                end;
            end);
            task.spawn(Cleanup, Motor6D);
            Motor6D.Part0 = v85;
            Motor6D.Part1 = u87;
            Motor6D.C0 = CFrame.new(-0.0213961601, -1.43670702, -0.0331273675, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            Motor6D.Name = "ChidoriFx";
            Motor6D.Parent = v85;
            u87.CFrame = HumanoidRootPart.CFrame * CFrame.new(
                -1.88477683,
                -1.01096177,
                -0.430608094,
                0.606090844,
                0.509835899,
                -0.610509157,
                -0.727081656,
                0.666339576,
                -0.165359929,
                0.32249999,
                0.544113159,
                0.77455467
            );
            u87.Name = Character.Name .. "chidoriFX ok";
            u87.Parent = Thrown;
            local E1 = u87.E1;
            local u88 = true;
            task.spawn(function() -- Line: 117
                -- upvalues: E1 (copy), u88 (copy)
                for _, descendant in E1:GetDescendants() do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                        descendant.Enabled = u88;
                    end;
                end;
            end);
            local v89 = Thrown:FindFirstChild(Character.Name .. "trailfx2 de stuff ok");

            if v89 then
                emitMeshVFX(v89);
            end;
        end
    },
    {
        Time = 7.033,

        Fn = function(p90: table) -- Line: 887, Name: Fn
            if not p90.IsCutscene then
                return;
            end;

            local kakashicamrig = p90.Character:FindFirstChild("kakashicamrig");

            if kakashicamrig then
                local TransitionFx = kakashicamrig.TransitionFx;
                local u91 = true;
                task.spawn(function() -- Line: 117
                    -- upvalues: TransitionFx (copy), u91 (copy)
                    for _, descendant in TransitionFx:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                            descendant.Enabled = u91;
                        end;
                    end;
                end);
            end;
        end
    },
    {
        Time = 7.117,

        Fn = function(p92: table) -- Line: 901, Name: Fn
            -- upvalues: Thrown (copy), meshemit2 (copy), emitMeshVFX (copy), TweenService (copy)
            local Character = p92.Character;
            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");
            local Cleanup = p92.Cleanup;
            local u93 = Thrown:FindFirstChild(Character.Name .. "warp2fxfxxOkHaha");

            if u93 then
                local u94 = false;
                task.spawn(function() -- Line: 117
                    -- upvalues: u93 (copy), u94 (copy)
                    for _, descendant in u93:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                            descendant.Enabled = u94;
                        end;
                    end;
                end);
            end;

            local v95 = Thrown:FindFirstChild(Character.Name .. "warpmeshes2hah hxhxMeshes");

            if v95 then
                for _, child in v95:GetChildren() do
                    if child:IsA("Model") then
                        task.spawn(meshemit2, child);
                    end;
                end;
            end;

            local v96 = Thrown:FindFirstChild(Character.Name .. "trailfx2 de stuff ok");

            if v96 then
                emitMeshVFX(v96);
            end;

            local CFrame2 = HumanoidRootPart.CFrame;
            local v97 = CFrame2 * CFrame.new(1.50289488, -2.41647863, 44.8987885, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            local v98 = CFrame2 * CFrame.new(1.50289488, -2.41647863, -17.1711807, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            local CFrameValue = Instance.new("CFrameValue");
            task.delay(15, function() -- Line: 38
                -- upvalues: CFrameValue (copy)
                if CFrameValue and CFrameValue.Parent then
                    CFrameValue:Destroy();
                end;
            end);
            task.spawn(Cleanup, CFrameValue);
            CFrameValue.Value = v97;
            CFrameValue.Name = Character.Name .. "thinggbrooo";
            CFrameValue.Parent = Thrown;
            TweenService:Create(CFrameValue, TweenInfo.new(0.966, Enum.EasingStyle.Linear), {
                Value = v98
            }):Play();
        end
    },
    {
        Time = 7.15,

        Fn = function(p99: table) -- Line: 945, Name: Fn
            if not p99.IsCutscene then
                return;
            end;

            local kakashicamrig = p99.Character:FindFirstChild("kakashicamrig");

            if kakashicamrig then
                local M3 = kakashicamrig.CamPart.Beams.M3;
                local u100 = true;
                task.spawn(function() -- Line: 117
                    -- upvalues: M3 (copy), u100 (copy)
                    for _, descendant in M3:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                            descendant.Enabled = u100;
                        end;
                    end;
                end);
            end;
        end
    },
    {
        Time = 7.183,

        Fn = function(p101: table) -- Line: 959, Name: Fn
            -- upvalues: Thrown (copy), script_Lightning (copy)
            local Character = p101.Character;
            local CFrame2 = Character:FindFirstChild("HumanoidRootPart").CFrame;
            local v102 = CFrame2 * CFrame.new(
                -1.88477683,
                -1.01096177,
                -0.430608094,
                0.606090844,
                0.509835899,
                -0.610509157,
                -0.727081656,
                0.666339576,
                -0.165359929,
                0.32249999,
                0.544113159,
                0.77455467
            );
            local v103 = CFrame2 * CFrame.new(1.50289488, -2.41647863, 44.8987885, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            local v104 = Thrown:FindFirstChild(Character.Name .. "thinggbrooo");
            local Random_new_ret = Random.new(3.141592653589793);

            for _, v in {
                beam = {
                    rate = 2,
                    offset = 5,
                    config = {
                        mode = "beam",
                        segments = 6,
                        offset = 9,
                        dur = 0.15,
                        animate_dur = 0.1,
                        move_dur = 0.1,
                        size = 1.5,
                        outline_transparency = 1,
                        ground_chance = 5,
                        move_offset = 3,
                        material = Enum.Material.Neon,
                        start_color = Color3.fromRGB(73, 128, 255),
                        end_color = Color3.fromRGB(99, 195, 255),
                        outline_color = Color3.fromRGB(0, 0, 0)
                    }
                },
                part = {
                    rate = 2,
                    offset = 20,
                    config = {
                        mode = "part",
                        segments = 4,
                        offset = 1,
                        dur = 0.1,
                        size = 0.4,
                        outline_transparency = 1,
                        ground_chance = 5,
                        move_offset = 4,
                        material = Enum.Material.Neon,
                        start_color = Color3.fromRGB(74, 128, 255),
                        end_color = Color3.fromRGB(97, 179, 255),
                        outline_color = Color3.fromRGB(0, 0, 0)
                    }
                }
            } do
                local v105 = v;

                for i = 1, v.rate do
                    local Position = v102.Position;
                    local v106 = v104 and v104.Value.Position or v103.Position;
                    local v107 = Random_new_ret:NextNumber(-v105.offset, v105.offset);
                    local v108 = Random_new_ret:NextNumber(-v105.offset, v105.offset);
                    local v109 = v106 + Vector3.new(v107, v108, Random_new_ret:NextNumber(-v105.offset, v105.offset));
                    v105.config.start_pos = Position;
                    v105.config.end_pos = v109;
                    task.spawn(script_Lightning, v105.config);
                    local _ = i;
                end;
            end;
        end
    },
    {
        Time = 7.267,

        Fn = function(p110: table) -- Line: 1007, Name: Fn
            -- upvalues: Thrown (copy), script_Lightning (copy)
            local Character = p110.Character;
            local CFrame2 = Character:FindFirstChild("HumanoidRootPart").CFrame;
            local v111 = CFrame2 * CFrame.new(
                -1.88477683,
                -1.01096177,
                -0.430608094,
                0.606090844,
                0.509835899,
                -0.610509157,
                -0.727081656,
                0.666339576,
                -0.165359929,
                0.32249999,
                0.544113159,
                0.77455467
            );
            local v112 = CFrame2 * CFrame.new(1.50289488, -2.41647863, 44.8987885, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            local v113 = Thrown:FindFirstChild(Character.Name .. "thinggbrooo");
            local Random_new_ret = Random.new(3.141592653589793);

            for _, v in {
                beam = {
                    rate = 2,
                    offset = 5,
                    config = {
                        mode = "beam",
                        segments = 6,
                        offset = 9,
                        dur = 0.15,
                        animate_dur = 0.1,
                        move_dur = 0.1,
                        size = 1.5,
                        outline_transparency = 1,
                        ground_chance = 5,
                        move_offset = 3,
                        material = Enum.Material.Neon,
                        start_color = Color3.fromRGB(73, 128, 255),
                        end_color = Color3.fromRGB(99, 195, 255),
                        outline_color = Color3.fromRGB(0, 0, 0)
                    }
                },
                part = {
                    rate = 2,
                    offset = 20,
                    config = {
                        mode = "part",
                        segments = 4,
                        offset = 1,
                        dur = 0.1,
                        size = 0.4,
                        outline_transparency = 1,
                        ground_chance = 5,
                        move_offset = 4,
                        material = Enum.Material.Neon,
                        start_color = Color3.fromRGB(74, 128, 255),
                        end_color = Color3.fromRGB(97, 179, 255),
                        outline_color = Color3.fromRGB(0, 0, 0)
                    }
                }
            } do
                local v114 = v;

                for i = 1, v.rate do
                    local Position = v111.Position;
                    local v115 = v113 and v113.Value.Position or v112.Position;
                    local v116 = Random_new_ret:NextNumber(-v114.offset, v114.offset);
                    local v117 = Random_new_ret:NextNumber(-v114.offset, v114.offset);
                    local v118 = v115 + Vector3.new(v116, v117, Random_new_ret:NextNumber(-v114.offset, v114.offset));
                    v114.config.start_pos = Position;
                    v114.config.end_pos = v118;
                    task.spawn(script_Lightning, v114.config);
                    local _ = i;
                end;
            end;
        end
    },
    {
        Time = 7.417,

        Fn = function(p119: table) -- Line: 1055, Name: Fn
            -- upvalues: Thrown (copy), script_Lightning (copy)
            local Character = p119.Character;
            local CFrame2 = Character:FindFirstChild("HumanoidRootPart").CFrame;
            local v120 = CFrame2 * CFrame.new(
                -1.88477683,
                -1.01096177,
                -0.430608094,
                0.606090844,
                0.509835899,
                -0.610509157,
                -0.727081656,
                0.666339576,
                -0.165359929,
                0.32249999,
                0.544113159,
                0.77455467
            );
            local v121 = CFrame2 * CFrame.new(1.50289488, -2.41647863, 44.8987885, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            local v122 = Thrown:FindFirstChild(Character.Name .. "thinggbrooo");
            local Random_new_ret = Random.new(3.141592653589793);

            for _, v in {
                beam = {
                    rate = 2,
                    offset = 5,
                    config = {
                        mode = "beam",
                        segments = 6,
                        offset = 9,
                        dur = 0.15,
                        animate_dur = 0.1,
                        move_dur = 0.1,
                        size = 1.5,
                        outline_transparency = 1,
                        ground_chance = 5,
                        move_offset = 3,
                        material = Enum.Material.Neon,
                        start_color = Color3.fromRGB(73, 128, 255),
                        end_color = Color3.fromRGB(99, 195, 255),
                        outline_color = Color3.fromRGB(0, 0, 0)
                    }
                },
                part = {
                    rate = 2,
                    offset = 20,
                    config = {
                        mode = "part",
                        segments = 4,
                        offset = 1,
                        dur = 0.1,
                        size = 0.4,
                        outline_transparency = 1,
                        ground_chance = 5,
                        move_offset = 4,
                        material = Enum.Material.Neon,
                        start_color = Color3.fromRGB(74, 128, 255),
                        end_color = Color3.fromRGB(97, 179, 255),
                        outline_color = Color3.fromRGB(0, 0, 0)
                    }
                }
            } do
                local v123 = v;

                for i = 1, v.rate do
                    local Position = v120.Position;
                    local v124 = v122 and v122.Value.Position or v121.Position;
                    local v125 = Random_new_ret:NextNumber(-v123.offset, v123.offset);
                    local v126 = Random_new_ret:NextNumber(-v123.offset, v123.offset);
                    local v127 = v124 + Vector3.new(v125, v126, Random_new_ret:NextNumber(-v123.offset, v123.offset));
                    v123.config.start_pos = Position;
                    v123.config.end_pos = v127;
                    task.spawn(script_Lightning, v123.config);
                    local _ = i;
                end;
            end;
        end
    },
    {
        Time = 7.483,

        Fn = function(p128: table) -- Line: 1103, Name: Fn
            if not p128.IsCutscene then
                return;
            end;

            local kakashicamrig = p128.Character:FindFirstChild("kakashicamrig");

            if kakashicamrig then
                local TransitionFx = kakashicamrig.TransitionFx;
                local u129 = false;
                task.spawn(function() -- Line: 117
                    -- upvalues: TransitionFx (copy), u129 (copy)
                    for _, descendant in TransitionFx:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                            descendant.Enabled = u129;
                        end;
                    end;
                end);
            end;
        end
    },
    {
        Time = 7.6,

        Fn = function(p130: table) -- Line: 1117, Name: Fn
            -- upvalues: Thrown (copy), script_Lightning (copy)
            local Character = p130.Character;
            local CFrame2 = Character:FindFirstChild("HumanoidRootPart").CFrame;
            local v131 = CFrame2 * CFrame.new(
                -1.88477683,
                -1.01096177,
                -0.430608094,
                0.606090844,
                0.509835899,
                -0.610509157,
                -0.727081656,
                0.666339576,
                -0.165359929,
                0.32249999,
                0.544113159,
                0.77455467
            );
            local v132 = CFrame2 * CFrame.new(1.50289488, -2.41647863, 44.8987885, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            local v133 = Thrown:FindFirstChild(Character.Name .. "thinggbrooo");
            local Random_new_ret = Random.new(3.141592653589793);

            for _, v in {
                beam = {
                    rate = 2,
                    offset = 5,
                    config = {
                        mode = "beam",
                        segments = 6,
                        offset = 9,
                        dur = 0.15,
                        animate_dur = 0.1,
                        move_dur = 0.1,
                        size = 1.5,
                        outline_transparency = 1,
                        ground_chance = 5,
                        move_offset = 3,
                        material = Enum.Material.Neon,
                        start_color = Color3.fromRGB(73, 128, 255),
                        end_color = Color3.fromRGB(99, 195, 255),
                        outline_color = Color3.fromRGB(0, 0, 0)
                    }
                },
                part = {
                    rate = 2,
                    offset = 20,
                    config = {
                        mode = "part",
                        segments = 4,
                        offset = 1,
                        dur = 0.1,
                        size = 0.4,
                        outline_transparency = 1,
                        ground_chance = 5,
                        move_offset = 4,
                        material = Enum.Material.Neon,
                        start_color = Color3.fromRGB(74, 128, 255),
                        end_color = Color3.fromRGB(97, 179, 255),
                        outline_color = Color3.fromRGB(0, 0, 0)
                    }
                }
            } do
                local v134 = v;

                for i = 1, v.rate do
                    local Position = v131.Position;
                    local v135 = v133 and v133.Value.Position or v132.Position;
                    local v136 = Random_new_ret:NextNumber(-v134.offset, v134.offset);
                    local v137 = Random_new_ret:NextNumber(-v134.offset, v134.offset);
                    local v138 = v135 + Vector3.new(v136, v137, Random_new_ret:NextNumber(-v134.offset, v134.offset));
                    v134.config.start_pos = Position;
                    v134.config.end_pos = v138;
                    task.spawn(script_Lightning, v134.config);
                    local _ = i;
                end;
            end;
        end
    },
    {
        Time = 7.733,

        Fn = function(p139: table) -- Line: 1165, Name: Fn
            -- upvalues: Thrown (copy), script_Lightning (copy)
            local Character = p139.Character;
            local CFrame2 = Character:FindFirstChild("HumanoidRootPart").CFrame;
            local v140 = CFrame2 * CFrame.new(
                -1.88477683,
                -1.01096177,
                -0.430608094,
                0.606090844,
                0.509835899,
                -0.610509157,
                -0.727081656,
                0.666339576,
                -0.165359929,
                0.32249999,
                0.544113159,
                0.77455467
            );
            local v141 = CFrame2 * CFrame.new(1.50289488, -2.41647863, 44.8987885, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            local v142 = Thrown:FindFirstChild(Character.Name .. "thinggbrooo");
            local Random_new_ret = Random.new(3.141592653589793);

            for _, v in {
                beam = {
                    rate = 2,
                    offset = 5,
                    config = {
                        mode = "beam",
                        segments = 6,
                        offset = 9,
                        dur = 0.15,
                        animate_dur = 0.1,
                        move_dur = 0.1,
                        size = 1.5,
                        outline_transparency = 1,
                        ground_chance = 5,
                        move_offset = 3,
                        material = Enum.Material.Neon,
                        start_color = Color3.fromRGB(73, 128, 255),
                        end_color = Color3.fromRGB(99, 195, 255),
                        outline_color = Color3.fromRGB(0, 0, 0)
                    }
                },
                part = {
                    rate = 2,
                    offset = 20,
                    config = {
                        mode = "part",
                        segments = 4,
                        offset = 1,
                        dur = 0.1,
                        size = 0.4,
                        outline_transparency = 1,
                        ground_chance = 5,
                        move_offset = 4,
                        material = Enum.Material.Neon,
                        start_color = Color3.fromRGB(74, 128, 255),
                        end_color = Color3.fromRGB(97, 179, 255),
                        outline_color = Color3.fromRGB(0, 0, 0)
                    }
                }
            } do
                local v143 = v;

                for i = 1, v.rate do
                    local Position = v140.Position;
                    local v144 = v142 and v142.Value.Position or v141.Position;
                    local v145 = Random_new_ret:NextNumber(-v143.offset, v143.offset);
                    local v146 = Random_new_ret:NextNumber(-v143.offset, v143.offset);
                    local v147 = v144 + Vector3.new(v145, v146, Random_new_ret:NextNumber(-v143.offset, v143.offset));
                    v143.config.start_pos = Position;
                    v143.config.end_pos = v147;
                    task.spawn(script_Lightning, v143.config);
                    local _ = i;
                end;
            end;
        end
    },
    {
        Time = 8.1,

        Fn = function(p148: table) -- Line: 1213, Name: Fn
            -- upvalues: Thrown (copy)
            local v149 = Thrown:FindFirstChild(p148.Character.Name .. "chidoriFX ok");

            if v149 then
                local E1 = v149.E1;
                local u150 = false;
                task.spawn(function() -- Line: 117
                    -- upvalues: E1 (copy), u150 (copy)
                    for _, descendant in E1:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                            descendant.Enabled = u150;
                        end;
                    end;
                end);
                local E2 = v149.E2;
                local u151 = true;
                task.spawn(function() -- Line: 117
                    -- upvalues: E2 (copy), u151 (copy)
                    for _, descendant in E2:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                            descendant.Enabled = u151;
                        end;
                    end;
                end);
            end;
        end
    },
    {
        Time = 8.267,

        Fn = function(p152: table) -- Line: 1226, Name: Fn
            -- upvalues: Thrown (copy), script_vfx (copy), emitMeshVFX (copy), script_Lightning (copy)
            local Character = p152.Character;
            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");
            local Cleanup = p152.Cleanup;
            local CFrame2 = HumanoidRootPart.CFrame;

            if p152.IsCutscene then
                local kakashicamrig = Character:FindFirstChild("kakashicamrig");

                if kakashicamrig then
                    local M1 = kakashicamrig.CamPart.Beams.M1;
                    local u153 = false;
                    task.spawn(function() -- Line: 117
                        -- upvalues: M1 (copy), u153 (copy)
                        for _, descendant in M1:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                                descendant.Enabled = u153;
                            end;
                        end;
                    end);
                    local M3 = kakashicamrig.CamPart.Beams.M3;
                    local u154 = false;
                    task.spawn(function() -- Line: 117
                        -- upvalues: M3 (copy), u154 (copy)
                        for _, descendant in M3:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                                descendant.Enabled = u154;
                            end;
                        end;
                    end);
                end;

                local v155 = Thrown:FindFirstChild(Character.Name .. " kamuiMapp");

                if v155 then
                    v155:Destroy();
                end;
            end;

            local v156 = CFrame2 * CFrame.new(-0.732626677, -0.106523991, 6.56621838, 0, 0, 1, 0, 1, 0, -1, 0, 0);
            local v157 = CFrame2 * CFrame.new(-0.732626677, -1.48713553, 24.2341232, 0, 0, 1, 0, 1, 0, -1, 0, 0);
            local v158 = Thrown:FindFirstChild(Character.Name .. "thinggbrooo");
            local Random_new_ret = Random.new(3.141592653589793);
            local u159 = script_vfx.ChidoriScene:Clone();
            task.delay(15, function() -- Line: 38
                -- upvalues: u159 (copy)
                if u159 and u159.Parent then
                    u159:Destroy();
                end;
            end);
            task.spawn(Cleanup, u159);
            u159:PivotTo(CFrame2 * CFrame.new(-4.18795443, -0.137094021, 9.28022099, -1, 0, 0, 0, 1, 0, 0, 0, -1));
            u159.Scene.Transparency = p152.IsCutscene and 0 or 1;
            u159.Name = Character.Name .. "chidorisceneHahdhh";
            u159.Parent = Thrown;

            if p152.IsCutscene then
                local u160 = true;
                task.spawn(function() -- Line: 117
                    -- upvalues: u159 (copy), u160 (copy)
                    for _, descendant in u159:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                            descendant.Enabled = u160;
                        end;
                    end;
                end);
            end;

            local u161 = script_vfx.HitFx:Clone();
            task.delay(15, function() -- Line: 38
                -- upvalues: u161 (copy)
                if u161 and u161.Parent then
                    u161:Destroy();
                end;
            end);
            task.spawn(Cleanup, u161);
            u161.CFrame = CFrame2 * CFrame.new(-0.340300083, -0.607505322, 8.54798794, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            u161.Parent = Thrown;
            task.spawn(function() -- Line: 127
                -- upvalues: u161 (copy)
                for _, descendant in u161:GetDescendants() do
                    if descendant.ClassName == "ParticleEmitter" then
                        local Attribute = descendant:GetAttribute("EmitCount");

                        if Attribute then
                            local Attribute2 = descendant:GetAttribute("EmitDelay");

                            if Attribute2 then
                                task.delay(Attribute2, function() -- Line: 141
                                    -- upvalues: descendant (copy), Attribute (copy)
                                    descendant:Emit(Attribute);
                                end);
                            else
                                descendant:Emit(Attribute);
                            end;
                        end;
                    end;
                end;
            end);
            emitMeshVFX(u161.Enable);

            for _, v in {
                beam = {
                    rate = 3,
                    offset = 20,
                    config = {
                        mode = "beam",
                        segments = 4,
                        offset = 1,
                        dur = 1,
                        animate_dur = 0.3,
                        move_dur = 0.1,
                        size = 1,
                        outline_transparency = 0,
                        ground_chance = 0,
                        move_offset = 3,
                        material = Enum.Material.Neon,
                        start_color = Color3.fromRGB(0, 0, 0),
                        end_color = Color3.fromRGB(0, 0, 0),
                        outline_color = Color3.fromRGB(0, 0, 0)
                    }
                },
                part = {
                    rate = 6,
                    offset = 20,
                    config = {
                        mode = "part",
                        segments = 4,
                        offset = 1,
                        dur = 0.1,
                        size = 1,
                        outline_transparency = 0,
                        ground_chance = 0,
                        move_offset = 4,
                        material = Enum.Material.Neon,
                        start_color = Color3.fromRGB(0, 0, 0),
                        end_color = Color3.fromRGB(0, 0, 0),
                        outline_color = Color3.fromRGB(0, 0, 0)
                    }
                }
            } do
                local v162 = v;

                for i = 1, v.rate do
                    local Position = v156.Position;
                    local v163 = v158 and v158.Value.Position or v157.Position;
                    local v164 = Random_new_ret:NextNumber(-v162.offset, v162.offset);
                    local v165 = Random_new_ret:NextNumber(-v162.offset, v162.offset);
                    local v166 = v163 + Vector3.new(v164, v165, Random_new_ret:NextNumber(-v162.offset, v162.offset));
                    v162.config.start_pos = Position;
                    v162.config.end_pos = v166;
                    task.spawn(script_Lightning, v162.config);
                    local _ = i;
                end;
            end;
        end
    },
    {
        Time = 8.533,

        Fn = function(p167: table) -- Line: 1309, Name: Fn
            -- upvalues: Thrown (copy)
            local Character = p167.Character;
            local v168 = Thrown:FindFirstChild(Character.Name .. "chidorisceneHahdhh");

            if v168 then
                local E1 = v168.Scene.KanjiEmit.E1;
                task.spawn(function() -- Line: 127
                    -- upvalues: E1 (copy)
                    for _, descendant in E1:GetDescendants() do
                        if descendant.ClassName == "ParticleEmitter" then
                            local Attribute = descendant:GetAttribute("EmitCount");

                            if Attribute then
                                local Attribute2 = descendant:GetAttribute("EmitDelay");

                                if Attribute2 then
                                    task.delay(Attribute2, function() -- Line: 141
                                        -- upvalues: descendant (copy), Attribute (copy)
                                        descendant:Emit(Attribute);
                                    end);
                                else
                                    descendant:Emit(Attribute);
                                end;
                            end;
                        end;
                    end;
                end);
            end;

            local v169 = Thrown:FindFirstChild(Character.Name .. "chidoriFX ok");

            if v169 then
                local E2 = v169.E2;
                local u170 = false;
                task.spawn(function() -- Line: 117
                    -- upvalues: E2 (copy), u170 (copy)
                    for _, descendant in E2:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                            descendant.Enabled = u170;
                        end;
                    end;
                end);
            end;
        end
    },
    {
        Time = 8.883,

        Fn = function(p171: table) -- Line: 1327, Name: Fn
            -- upvalues: Thrown (copy)
            local v172 = Thrown:FindFirstChild(p171.Character.Name .. "chidorisceneHahdhh");

            if v172 then
                local E2 = v172.Scene.KanjiEmit.E2;
                task.spawn(function() -- Line: 127
                    -- upvalues: E2 (copy)
                    for _, descendant in E2:GetDescendants() do
                        if descendant.ClassName == "ParticleEmitter" then
                            local Attribute = descendant:GetAttribute("EmitCount");

                            if Attribute then
                                local Attribute2 = descendant:GetAttribute("EmitDelay");

                                if Attribute2 then
                                    task.delay(Attribute2, function() -- Line: 141
                                        -- upvalues: descendant (copy), Attribute (copy)
                                        descendant:Emit(Attribute);
                                    end);
                                else
                                    descendant:Emit(Attribute);
                                end;
                            end;
                        end;
                    end;
                end);
            end;
        end
    },
    {
        Time = 9.067,

        Fn = function(p173: table) -- Line: 1339, Name: Fn
            -- upvalues: Thrown (copy), TweenService (copy)
            local v174 = Thrown:FindFirstChild(p173.Character.Name .. "chidorisceneHahdhh");

            if v174 then
                v174.Scene.Color = Color3.fromRGB(65, 68, 79);
                TweenService:Create(v174.Scene, TweenInfo.new(0.45, Enum.EasingStyle.Linear), {
                    Color = Color3.fromRGB(79, 61, 61)
                }):Play();
            end;
        end
    },
    {
        Time = 9.333,

        Fn = function(p175: table) -- Line: 1354, Name: Fn
            if not p175.IsCutscene then
                return;
            end;

            local kakashicamrig = p175.Character:FindFirstChild("kakashicamrig");

            if kakashicamrig then
                local M4 = kakashicamrig.CamPart.Fx.M4;
                task.spawn(function() -- Line: 127
                    -- upvalues: M4 (copy)
                    for _, descendant in M4:GetDescendants() do
                        if descendant.ClassName == "ParticleEmitter" then
                            local Attribute = descendant:GetAttribute("EmitCount");

                            if Attribute then
                                local Attribute2 = descendant:GetAttribute("EmitDelay");

                                if Attribute2 then
                                    task.delay(Attribute2, function() -- Line: 141
                                        -- upvalues: descendant (copy), Attribute (copy)
                                        descendant:Emit(Attribute);
                                    end);
                                else
                                    descendant:Emit(Attribute);
                                end;
                            end;
                        end;
                    end;
                end);
            end;
        end
    },
    {
        Time = 9.85,

        Fn = function(p176: table) -- Line: 1368, Name: Fn
            -- upvalues: Thrown (copy)
            local u177 = Thrown:FindFirstChild(p176.Character.Name .. "chidorisceneHahdhh");

            if u177 then
                local u178 = false;
                task.spawn(function() -- Line: 117
                    -- upvalues: u177 (copy), u178 (copy)
                    for _, descendant in u177:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                            descendant.Enabled = u178;
                        end;
                    end;
                end);
            end;
        end
    },
    {
        Time = 9.9,

        Fn = function(p179: table) -- Line: 1380, Name: Fn
            -- upvalues: Thrown (copy)
            local v180 = Thrown:FindFirstChild(p179.Character.Name .. "chidorisceneHahdhh");

            if v180 then
                v180.Scene.Transparency = 1;
            end;
        end
    }
};

function v1.FirstEvent(p182) -- Line: 1390
    -- upvalues: Players (copy), u15 (copy), u17 (copy), u16 (copy), Lighting (copy), CreateTweenLoop (copy), script_Threader (copy), RunService (copy), u181 (copy)
    local Char = p182.Char;
    local targChar = p182.targChar;
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character;
    end;

    local u183 = LocalPlayer == Char and true or LocalPlayer == targChar;
    shared.NerfVfx({
        Script = script,
        Char = Char
    });
    local CleanupTable = p182.CleanupTable;
    local RealAnim = p182.RealAnim;
    local Bind = p182.Bind;
    Char:FindFirstChildOfClass("Humanoid");
    local HumanoidRootPart = Char:FindFirstChild("HumanoidRootPart");
    local u184 = false;

    local function _() -- Line: 1413
        -- upvalues: u184 (ref), RealAnim (copy), Bind (copy)
        if not u184 and (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            return true;
        end;

        u184 = true;

        return false;
    end;

    local u185 = nil;
    local u186 = nil;
    local u187 = false;
    local u188 = {};

    local function cleanup() -- Line: 1428
        -- upvalues: u187 (ref), u185 (ref), u186 (ref), u183 (copy), u15 (ref), u17 (ref), u16 (ref), u188 (copy)
        if not u187 then
            u187 = true;

            if u185 then
                u185:Disconnect();
                u185 = nil;
            end;

            if u186 then
                u186:Disconnect();
                u186 = nil;
            end;

            if u183 then
                for i, v in u15 do
                    if v then
                        v:Disconnect();
                        u15[i] = nil;
                    end;
                end;

                table.clear(u17);
                table.clear(u16);

                for i, v in pairs(u188) do
                    if i and i.Parent then
                        i.Transparency = v;
                    end;
                end;

                table.clear(u188);
                local _ = Color3.fromRGB;
                shared.originallighting({
                    time = 0.5
                });
            end;
        end;
    end;

    u185 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 1479
        -- upvalues: Bind (copy), u184 (ref), cleanup (copy)
        if not (Bind and Bind.Parent) then
            u184 = true;
            cleanup();
        end;
    end);
    task.delay(15, function() -- Line: 1486
        -- upvalues: cleanup (copy), CleanupTable (copy), u183 (copy), u15 (ref), u17 (ref), u16 (ref)
        cleanup();

        if CleanupTable then
            for _, v in CleanupTable do
                if typeof(v) == "Instance" and v.Parent then
                    pcall(function() -- Line: 1493
                        -- upvalues: v (copy)
                        v:Destroy();
                    end);
                end;
            end;
        end;

        if u183 then
            for i, v in u15 do
                if v then
                    pcall(function() -- Line: 1502
                        -- upvalues: v (copy)
                        v:Disconnect();
                    end);
                end;

                u15[i] = nil;
            end;

            table.clear(u17);
            table.clear(u16);
        end;
    end);
    local v189;

    if u184 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
        u184 = true;
        v189 = false;
    else
        v189 = true;
    end;

    if not v189 then
        return;
    end;

    task.spawn(function() -- Line: 1515, Name: FirstEvent
        -- upvalues: CleanupTable (copy), u183 (copy), Lighting (ref), u17 (ref), u15 (ref), u16 (ref), CreateTweenLoop (ref), Char (copy), targChar (copy), script_Threader (ref), u186 (ref), RunService (ref), u181 (ref), u187 (ref), u184 (ref), RealAnim (copy), Bind (copy), u188 (copy), HumanoidRootPart (copy)
        local function v191(p190) -- Line: 1516
            -- upvalues: CleanupTable (ref)
            game.Debris:AddItem(p190, 20);
            table.insert(CleanupTable, p190);
        end;

        if u183 then
            local DepthOfFieldEffect = Instance.new("DepthOfFieldEffect");
            task.delay(15, function() -- Line: 38
                -- upvalues: DepthOfFieldEffect (copy)
                if DepthOfFieldEffect and DepthOfFieldEffect.Parent then
                    DepthOfFieldEffect:Destroy();
                end;
            end);
            task.spawn(v191, DepthOfFieldEffect);
            DepthOfFieldEffect.Parent = Lighting;
            u17.DepthOfField = true;

            if u15.DepthOfField then
                u15.DepthOfField:Disconnect();
                u15.DepthOfField = nil;
            end;

            u17.DepthOfField = true;
            u16.DepthOfField = 1;
            CreateTweenLoop(DepthOfFieldEffect, "DepthOfField", 0);
            local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
            task.delay(15, function() -- Line: 38
                -- upvalues: ColorCorrectionEffect (copy)
                if ColorCorrectionEffect and ColorCorrectionEffect.Parent then
                    ColorCorrectionEffect:Destroy();
                end;
            end);
            task.spawn(v191, ColorCorrectionEffect);
            ColorCorrectionEffect.Parent = Lighting;
            u17.ColorSkill = true;

            if u15.ColorSkill then
                u15.ColorSkill:Disconnect();
                u15.ColorSkill = nil;
            end;

            u17.ColorSkill = true;
            u16.ColorSkill = 1;
            CreateTweenLoop(ColorCorrectionEffect, "ColorSkill", 0);
            local BloomEffect = Instance.new("BloomEffect");
            task.delay(15, function() -- Line: 38
                -- upvalues: BloomEffect (copy)
                if BloomEffect and BloomEffect.Parent then
                    BloomEffect:Destroy();
                end;
            end);
            task.spawn(v191, BloomEffect);
            BloomEffect.Parent = Lighting;
            u17.Bloom = true;

            if u15.Bloom then
                u15.Bloom:Disconnect();
                u15.Bloom = nil;
            end;

            u17.Bloom = true;
            u16.Bloom = 1;
            CreateTweenLoop(BloomEffect, "Bloom", 0);
            local Atmosphere = Instance.new("Atmosphere");
            task.delay(15, function() -- Line: 38
                -- upvalues: Atmosphere (copy)
                if Atmosphere and Atmosphere.Parent then
                    Atmosphere:Destroy();
                end;
            end);
            task.spawn(v191, Atmosphere);
            Atmosphere.Parent = Lighting;
            u17.Atmosphere = true;

            if u15.Atmosphere then
                u15.Atmosphere:Disconnect();
                u15.Atmosphere = nil;
            end;

            u17.Atmosphere = true;
            u16.Atmosphere = 1;
            CreateTweenLoop(Atmosphere, "Atmosphere", 0);
            u17.Lighting = true;

            if u15.Lighting then
                u15.Lighting:Disconnect();
                u15.Lighting = nil;
            end;

            u17.Lighting = true;
            u16.Lighting = 1;
            CreateTweenLoop(Lighting, "Lighting", 0);
            local Highlight = Instance.new("Highlight");
            task.delay(15, function() -- Line: 38
                -- upvalues: Highlight (copy)
                if Highlight and Highlight.Parent then
                    Highlight:Destroy();
                end;
            end);
            task.spawn(v191, Highlight);
            local Color3_fromRGB_ret = Color3.fromRGB(0, 0, 0);
            local Color3_fromRGB_ret2 = Color3.fromRGB(0, 0, 0);
            Highlight.FillColor = Color3_fromRGB_ret;
            Highlight.OutlineColor = Color3_fromRGB_ret2;
            Highlight.FillTransparency = 1;
            Highlight.OutlineTransparency = 1;
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.Parent = Char;
            u17.Highlight = true;

            if u15.Highlight then
                u15.Highlight:Disconnect();
                u15.Highlight = nil;
            end;

            u17.Highlight = true;
            u16.Highlight = 1;
            CreateTweenLoop(Highlight, "Highlight", 0);
            local Highlight2 = Instance.new("Highlight");
            task.delay(15, function() -- Line: 38
                -- upvalues: Highlight2 (copy)
                if Highlight2 and Highlight2.Parent then
                    Highlight2:Destroy();
                end;
            end);
            task.spawn(v191, Highlight2);
            local Color3_fromRGB_ret3 = Color3.fromRGB(0, 0, 0);
            local Color3_fromRGB_ret4 = Color3.fromRGB(0, 0, 0);
            Highlight2.FillColor = Color3_fromRGB_ret3;
            Highlight2.OutlineColor = Color3_fromRGB_ret4;
            Highlight2.FillTransparency = 1;
            Highlight2.OutlineTransparency = 1;
            Highlight2.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight2.Parent = targChar;
            u17.Highlight2 = true;

            if u15.Highlight2 then
                u15.Highlight2:Disconnect();
                u15.Highlight2 = nil;
            end;

            u17.Highlight2 = true;
            u16.Highlight2 = 1;
            CreateTweenLoop(Highlight2, "Highlight2", 0);
        end;

        local u192 = {
            Character = Char,
            Victim = targChar,
            Cleanup = v191,
            IsCutscene = u183
        };
        local u193 = 1;
        local u194 = 0;
        local u195 = script_Threader();
        local u196 = nil;
        u186 = RunService.Heartbeat:Connect(function(p197: number) -- Line: 1586
            -- upvalues: u181 (ref), u193 (ref), u194 (ref), u187 (ref), u184 (ref), RealAnim (ref), Bind (ref), u183 (ref), u196 (ref), CleanupTable (ref), Char (ref), u188 (ref), HumanoidRootPart (ref), u195 (copy), u192 (copy), u186 (ref)
            local v198 = u181[u193];
            u194 = u194 + p197;

            if v198 and not u187 then
                local Fn = v198.Fn;
                local Time = v198.Time;

                if Time and Time < u194 then
                    local v199;

                    if u184 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u184 = true;
                        v199 = false;
                    else
                        v199 = true;
                    end;

                    if not v199 then
                        return;
                    end;

                    if u183 and (Time >= 4 and not u196) then
                        u196 = true;
                        task.spawn(function() -- Line: 1603
                            -- upvalues: CleanupTable (ref), Char (ref), u188 (ref), HumanoidRootPart (ref)
                            local Part = Instance.new("Part");
                            task.delay(15, function() -- Line: 38
                                -- upvalues: Part (copy)
                                if Part and Part.Parent then
                                    Part:Destroy();
                                end;
                            end);
                            table.insert(CleanupTable, Part);
                            Part.Size = Vector3.new(100, 100, 100);
                            Part.Anchored = true;
                            Part.CanQuery = false;
                            Part.CanTouch = false;
                            Part.CanCollide = false;
                            Part.CFrame = Char.Torso.CFrame;
                            Part.Parent = workspace.Thrown;
                            Part.Transparency = 1;
                            Part.CastShadow = false;
                            game.Debris:AddItem(Part, 5);
                            local OverlapParams_new_ret = OverlapParams.new();
                            OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                            OverlapParams_new_ret.FilterDescendantsInstances = { workspace.Live };
                            local PartsInPart = workspace:GetPartsInPart(Part, OverlapParams_new_ret);

                            for _, v in pairs(PartsInPart) do
                                if v:IsA("BasePart") and not u188[v] then
                                    u188[v] = v.Transparency;
                                    v.Transparency = 1;
                                end;
                            end;

                            local Map = workspace:FindFirstChild("Map");
                            local v200 = Map and Map:FindFirstChild("Trees");

                            if v200 then
                                local function v202(p201) -- Line: 1634
                                    -- upvalues: u188 (ref)
                                    for _, descendant in pairs(p201:GetDescendants()) do
                                        if descendant:IsA("BasePart") and not u188[descendant] then
                                            u188[descendant] = descendant.Transparency;
                                            descendant.Transparency = 1;
                                        end;
                                    end;
                                end;

                                for _, child in pairs(workspace.Map.Trash:GetChildren()) do
                                    local Trashcan = child:FindFirstChild("Trashcan");

                                    if Trashcan and (HumanoidRootPart.Position - Trashcan.Position).Magnitude <= 400 then
                                        v202(child);
                                    end;
                                end;

                                for _, child in pairs(v200:GetChildren()) do
                                    local v203 = child:FindFirstChildOfClass("Part") or child:FindFirstChildOfClass("MeshPart");

                                    if v203 and (HumanoidRootPart.Position - v203.Position).Magnitude <= 350 then
                                        v202(child);
                                    end;
                                end;
                            end;
                        end);
                    end;

                    if v198.Threaded then
                        u195.RunFunction(Fn, u192);
                    else
                        pcall(Fn, u192);
                    end;

                    u193 = u193 + 1;
                end;
            elseif u186 then
                u186:Disconnect();
                u186 = nil;
            end;
        end);
    end);
end;

return v1;