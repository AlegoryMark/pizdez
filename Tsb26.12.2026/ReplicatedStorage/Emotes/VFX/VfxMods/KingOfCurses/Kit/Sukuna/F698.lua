-- ModuleScript: F698
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/KingOfCurses/Kit/Sukuna/F698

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

require(script.Parent.Utils.CleaveModule);

return function(p3) -- Line: 17
    -- upvalues: Debris (copy), RunService (copy)
    local cam = p3.cam;
    local root = p3.root;
    local v4 = script.FX:Clone();
    v4.Parent = p3.effects;
    v4:PivotTo(root.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0));
    Debris:AddItem(v4, 5);
    p3.Particles:Emit(v4.Powered);
    p3.shake(0.9, 0.25);
    p3.Particles:Emit(p3.find("Head", "EyesFX", "F90"));

    if cam then
        p3.Particles:Emit(cam.F698);
    end;

    p3.GroupEmit(script.Meshes.Powered:GetChildren(), v4.Powered.CFrame);
    p3.Lighting.PointLight({
        Duration = 0.51,
        EndRange = 1,
        InitialRange = 35,
        InitialBrightness = 3,
        Parent = root.Parent.Torso,
        Color = Color3.fromRGB(255, 17, 88)
    });
    p3.CCFlash({
        Duration = 2,
        Brightness = -0.1,
        Saturation = 2,
        Contrast = 3,
        Color = Color3.fromRGB(255, 185, 185)
    });
    p3.Lighting.Highlight({
        Duration = 0.6,
        FadeDirection = "Out",
        InitalFillTransparency = -0,
        Model = root.Parent,
        FillColor = Color3.fromRGB(241, 37, 37),
        OutlineColor = Color3.fromRGB(0, 0, 0),
        DepthMode = Enum.HighlightDepthMode.Occluded
    });
    local v5 = 0;

    while v5 < 1.5 do
        v5 = v5 + RunService.Heartbeat:Wait();
    end;

    p3.clearSlashes();
    p3.EnableLimbFx("trail", 2);
end;