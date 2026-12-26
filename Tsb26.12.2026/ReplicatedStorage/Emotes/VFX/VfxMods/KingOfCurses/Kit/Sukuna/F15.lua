-- ModuleScript: F15
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/KingOfCurses/Kit/Sukuna/F15

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
game:GetService("TweenService");
local Debris = game:GetService("Debris");
local RunService = game:GetService("RunService");
require(script.Parent.Parent.Utils.ZLib);

local function Wait(p1) -- Line: 8
    -- upvalues: RunService (copy)
    local v2 = 0;

    while v2 < p1 do
        v2 = v2 + RunService.Heartbeat:Wait();
    end;
end;

local CleaveModule = require(script.Parent.Utils.CleaveModule);

return function(p3) -- Line: 17
    -- upvalues: Debris (copy), CleaveModule (copy), RunService (copy)
    local cam = p3.cam;
    local root = p3.root;
    local v4 = script.FX:Clone();
    v4.Parent = p3.effects;
    v4:PivotTo(root.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0));
    Debris:AddItem(v4, 5);
    p3.Particles:Emit(v4.Charge);
    p3.Particles:Emit(p3.find("Head", "EyesFX", "F15"));

    if cam then
        p3.Particles:Emit(cam.F15);
    end;

    p3.GroupEmit(script.Meshes.Charge:GetChildren(), root.CFrame);
    local u5 = CleaveModule.new({
        EmissionRate = 35,
        Lifetime = 0.06,
        SpreadRadius = 6,
        RandomRotation = true,
        RotationSpeedMin = 1000,
        RotationSpeedMax = 2000,
        StartTransparency = 0,
        EndTransparency = 0,
        MaxCleaves = 50,
        StartSizeMin = Vector3.new(5, 15, 5),
        StartSizeMax = Vector3.new(5, 45, 5),
        EndSizeMin = Vector3.new(0.01, 0.01, 0.01),
        EndSizeMax = Vector3.new(0.01, 0.01, 0.01),
        Parent = p3.slashes(),
        Color = Color3.fromRGB(185, 44, 44),
        Material = Enum.Material.Neon
    });
    u5:StartEmission(v4.Charge);
    local v6 = 0;
    local u7 = true;
    task.delay(0.25, function() -- Line: 60
        -- upvalues: u7 (ref), u5 (copy)
        u7 = false;
        u5:StopEmission();
    end);

    while u7 do
        v6 = v6 + 1;

        if v6 % 1 == 0 then
            p3.Lighting.PointLight({
                Duration = 0.15,
                EndRange = 1,
                InitialRange = 25,
                InitialBrightness = 2,
                Parent = root.Parent.Torso,
                Color = Color3.fromRGB(255, 145, 67)
            });
            p3.Lighting.Highlight({
                Duration = 0.08,
                FadeDirection = "Out",
                InitalFillTransparency = -5,
                Model = root.Parent,
                FillColor = Color3.fromRGB(136, 49, 49),
                OutlineColor = Color3.fromRGB(0, 0, 0),
                DepthMode = Enum.HighlightDepthMode.Occluded
            });
        end;

        if v6 % 2 == 0 then
            p3.CCFlash({
                Duration = 0.1,
                Brightness = 0.1,
                Saturation = 0.3,
                Contrast = 0.5,
                Color = Color3.fromRGB(255, 130, 130)
            });
        end;

        local v8;

        if v6 % 3 == 0 then
            p3.Lighting.PointLight({
                Duration = 0.1,
                EndRange = 1,
                InitialRange = 25,
                InitialBrightness = 5,
                Parent = root.Parent.Torso,
                Color = Color3.fromRGB(255, 115, 115)
            });
            v8 = 0;
        else
            v8 = 0;
        end;

        while v8 < 0.08 do
            v8 = v8 + RunService.Heartbeat:Wait();
        end;
    end;

    local Parent = root.Parent;
    local _ = {
        Parent:WaitForChild("Left Arm"),
        Parent:WaitForChild("Right Arm"),
        Parent:WaitForChild("Left Leg"),
        Parent:WaitForChild("Right Leg")
    };
    p3.EnableLimbFx("aura", 1);
    p3.Particles:Emit(v4.Powered);
    p3.shake(0.5, 0.2);
    p3.CCFlash({
        Duration = 1,
        Brightness = -0.1,
        Saturation = 1,
        Contrast = 3,
        Color = Color3.fromRGB(255, 185, 185)
    });
    p3.Lighting.PointLight({
        Duration = 0.1,
        EndRange = 25,
        InitialRange = 5,
        InitialBrightness = 5,
        Parent = root.Parent.Torso,
        Color = Color3.fromRGB(255, 57, 57)
    });
    local v9 = 0;

    while v9 < 0.06 do
        v9 = v9 + RunService.Heartbeat:Wait();
    end;

    p3.Lighting.PointLight({
        Duration = 0.1,
        EndRange = 1,
        InitialRange = 35,
        InitialBrightness = 1,
        Parent = root.Parent.Torso,
        Color = Color3.fromRGB(171, 103, 255)
    });
    p3.Lighting.Highlight({
        Duration = 0.5,
        FadeDirection = "Out",
        InitalFillTransparency = -0,
        Model = root.Parent,
        FillColor = Color3.fromRGB(241, 37, 37),
        OutlineColor = Color3.fromRGB(0, 0, 0),
        DepthMode = Enum.HighlightDepthMode.Occluded
    });
    local v10 = 0;

    while v10 < 0.09 do
        v10 = v10 + RunService.Heartbeat:Wait();
    end;

    p3.Lighting.PointLight({
        Duration = 0.6,
        EndRange = 11,
        InitialRange = 5,
        InitialBrightness = 3,
        Parent = root.Parent.Torso,
        Color = Color3.fromRGB(255, 57, 57)
    });
end;