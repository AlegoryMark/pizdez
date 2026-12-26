-- ModuleScript: F840
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/KingOfCurses/Kit/Sukuna/F840

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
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
    -- upvalues: Debris (copy), TweenService (copy), RunService (copy)
    local cam = p3.cam;
    local root = p3.root;
    local v4 = script.FX:Clone();
    v4.Parent = p3.effects;
    v4:PivotTo(root.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0));
    Debris:AddItem(v4, 15);

    if cam then
        p3.Particles:Emit(cam.Parent.sppeed);
    end;

    p3.shake(0.3, 0.2);
    local Part = Instance.new("Part");
    Part.Size = Vector3.new(4, 4, 4);
    Part.CFrame = v4.root.CFrame * CFrame.new(0, -35, 0);
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Parent = v4.root;
    TweenService:Create(Part, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
        Position = root.Position + Vector3.new(0, -53, 0)
    }):Play();
    p3.GroupEmit(script.Meshes.Fall:GetChildren(), Part);
    p3.CCFlash({
        Duration = 1,
        Brightness = -0.1,
        Saturation = 0,
        Contrast = 1,
        Color = Color3.fromRGB(255, 255, 255)
    });
    p3.Lighting.Highlight({
        Duration = 0.85,
        FadeDirection = "In",
        InitalFillTransparency = 0.5,
        Model = root.Parent,
        FillColor = Color3.fromRGB(255, 255, 255),
        OutlineColor = Color3.fromRGB(0, 0, 0),
        DepthMode = Enum.HighlightDepthMode.Occluded
    });
    local v5 = 0;

    while v5 < 0.85 do
        v5 = v5 + RunService.Heartbeat:Wait();
    end;

    p3.GroupEmit(script.Meshes.Landed:GetChildren(), root);
    p3.Particles:Emit(v4.Landed);
    p3.shake(0.8, 0.25);
    p3.CCFlash({
        Duration = 1,
        Brightness = 0.1,
        Saturation = 0,
        Contrast = 4,
        Color = Color3.fromRGB(255, 255, 255)
    });
    p3.Lighting.PointLight({
        Duration = 1.51,
        EndRange = 1,
        InitialRange = 65,
        InitialBrightness = 5,
        Parent = root.Parent.Torso,
        Color = Color3.fromRGB(255, 24, 24)
    });
    p3.Lighting.Highlight({
        Duration = 0.2,
        FadeDirection = "In",
        InitalFillTransparency = -5,
        Model = root.Parent,
        FillColor = Color3.fromRGB(255, 41, 41),
        OutlineColor = Color3.fromRGB(0, 0, 0),
        DepthMode = Enum.HighlightDepthMode.Occluded
    });
end;