-- ModuleScript: F90
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/KingOfCurses/Kit/Sukuna/F90

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
game:GetService("TweenService");
local Debris = game:GetService("Debris");
local RunService = game:GetService("RunService");
require(script.Parent.Parent.Utils.ZLib);

local function Wait(p1) -- Line: 7
    -- upvalues: RunService (copy)
    local v2 = 0;

    while v2 < p1 do
        v2 = v2 + RunService.Heartbeat:Wait();
    end;
end;

local CleaveModule = require(script.Parent.Utils.CleaveModule);

return function(u3) -- Line: 16
    -- upvalues: Debris (copy), CleaveModule (copy), RunService (copy)
    local _ = u3.cam;
    local root = u3.root;
    local v4 = script.FX:Clone();
    v4.Parent = u3.effects;
    v4:PivotTo(root.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0));
    Debris:AddItem(v4, 10);
    u3.Particles:Emit(v4);
    u3.shake(0.35, 0.3);
    u3.GroupEmit(script.Meshes.Cleave1:GetChildren(), root.CFrame);
    local u5 = CleaveModule.new({
        EmissionRate = 65,
        Lifetime = 0.06,
        SpreadRadius = 8,
        RandomRotation = true,
        RotationSpeedMin = 1000,
        RotationSpeedMax = 2000,
        StartTransparency = 0,
        EndTransparency = 0,
        MaxCleaves = 50,
        StartSizeMin = Vector3.new(15, 25, 15),
        StartSizeMax = Vector3.new(20, 45, 20),
        EndSizeMin = Vector3.new(0.01, 0.01, 0.01),
        EndSizeMax = Vector3.new(0.01, 0.01, 0.01),
        Parent = u3.slashes(),
        Color = Color3.fromRGB(185, 44, 44),
        Material = Enum.Material.Neon
    });
    u5:StartEmission(v4.Cleave.p2);
    u3.CCFlash({
        Duration = 0.3,
        Brightness = 0.1,
        Saturation = 0.3,
        Contrast = 0.8,
        Color = Color3.fromRGB(185, 149, 149)
    });
    u3.Lighting.PointLight({
        Duration = 0.15,
        EndRange = 25,
        InitialRange = 17,
        InitialBrightness = 11,
        Parent = root.Parent.Torso,
        Color = Color3.fromRGB(255, 32, 32)
    });
    task.delay(0.3, function() -- Line: 70
        -- upvalues: u5 (copy)
        u5:StopEmission();
    end);
    local v6 = 0;

    while v6 < 0.3 do
        v6 = v6 + RunService.Heartbeat:Wait();
    end;

    u3.GroupEmit(script.Meshes.Cleave2:GetChildren(), root.CFrame);
    local u7 = CleaveModule.new({
        EmissionRate = 78,
        Lifetime = 0.055,
        SpreadRadius = 17,
        RandomRotation = true,
        RotationSpeedMin = 0,
        RotationSpeedMax = 0,
        StartTransparency = 0,
        EndTransparency = 0,
        MaxCleaves = 50,
        StartSizeMin = Vector3.new(5, 25, 5),
        StartSizeMax = Vector3.new(8, 155, 8),
        EndSizeMin = Vector3.new(0.01, 0.01, 0.01),
        EndSizeMax = Vector3.new(0.01, 0.01, 0.01),
        Parent = u3.slashes(),
        Color = Color3.fromRGB(185, 44, 44),
        Material = Enum.Material.Neon
    });
    u7:StartEmission(v4.Cleave2.p2);
    u3.CCFlash({
        Duration = 0.3,
        Brightness = 0.35,
        Saturation = 0.3,
        Contrast = 0.9,
        Color = Color3.fromRGB(185, 149, 149)
    });
    u3.Lighting.PointLight({
        Duration = 0.15,
        EndRange = 35,
        InitialRange = 25,
        InitialBrightness = 11,
        Parent = root.Parent.Torso,
        Color = Color3.fromRGB(255, 32, 32)
    });
    task.delay(0.3, function() -- Line: 115
        -- upvalues: u7 (copy)
        u7:StopEmission();
    end);
    local v8 = 0;

    while v8 < 0.3 do
        v8 = v8 + RunService.Heartbeat:Wait();
    end;

    u3.GroupEmit(script.Meshes.Cleave3:GetChildren(), root.CFrame);
    local u9 = CleaveModule.new({
        EmissionRate = 155,
        Lifetime = 0.055,
        SpreadRadius = 25,
        RandomRotation = true,
        RotationSpeedMin = 0,
        RotationSpeedMax = 0,
        StartTransparency = 0,
        EndTransparency = 0,
        MaxCleaves = 50,
        StartSizeMin = Vector3.new(5, 25, 5),
        StartSizeMax = Vector3.new(8, 155, 8),
        EndSizeMin = Vector3.new(0.01, 0.01, 0.01),
        EndSizeMax = Vector3.new(0.01, 0.01, 0.01),
        Parent = u3.slashes(),
        Color = Color3.fromRGB(185, 44, 44),
        Material = Enum.Material.Neon
    });
    u9:StartEmission(v4.Cleave3.p2);
    u3.CCFlash({
        Duration = 0.3,
        Brightness = 0.5,
        Saturation = 0.3,
        Contrast = 1,
        Color = Color3.fromRGB(185, 149, 149)
    });
    u3.Lighting.PointLight({
        Duration = 0.15,
        EndRange = 45,
        InitialRange = 35,
        InitialBrightness = 4,
        Parent = root.Parent.Torso,
        Color = Color3.fromRGB(255, 32, 32)
    });
    task.delay(0.3, function() -- Line: 160
        -- upvalues: u9 (copy), u3 (copy), root (copy)
        u9:StopEmission();
        u3.GroupEmit(script.Meshes.End:GetChildren(), root.CFrame);
        u3.CCFlash({
            Duration = 0.9,
            Brightness = 0.2,
            Saturation = 0.13,
            Contrast = 2.65,
            Color = Color3.fromRGB(185, 149, 149)
        });
        u3.Lighting.PointLight({
            Duration = 0.2,
            EndRange = 65,
            InitialRange = 48,
            InitialBrightness = 4,
            Parent = root.Parent.Torso,
            Color = Color3.fromRGB(255, 43, 43)
        });
        u3.Lighting.PointLight({
            Duration = 3.2,
            EndRange = 7,
            InitialRange = 4,
            InitialBrightness = 6,
            Parent = root.Parent.Torso,
            Color = Color3.fromRGB(255, 43, 43)
        });
        u3.Particles:Emit(u3.find("Head", "EyesFX", "F90"));
    end);
end;