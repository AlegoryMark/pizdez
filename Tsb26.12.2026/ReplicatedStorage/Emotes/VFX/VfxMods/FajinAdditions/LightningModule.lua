-- ModuleScript: LightningModule
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/FajinAdditions/LightningModule

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local u1 = {};
u1.__index = u1;
local u2 = {
    Duration = 3,
    Width = 1.5,
    ThicknessJitter = 0.5,
    SegmentCount = 10,
    JitterIntensity = 2.5,
    ArcSway = 12,
    TextureSpeed = 15,
    WanderRadius = 0,
    WanderSpeed = 4,
    CylinderSize = 6,
    CylinderTransparency = 0,
    RaycastDistance = 50,
    Color = Color3.fromRGB(120, 200, 255),
    SecondaryColor = Color3.fromRGB(255, 255, 255),
    IgnoreList = {}
};

function u1.new(p3, p4, p5) -- Line: 43
    -- upvalues: u1 (copy), u2 (copy), RunService (copy)
    local u6 = setmetatable({}, u1);
    u6.Config = setmetatable(p5 or {}, {
        __index = u2
    });
    u6.Source = p3;
    u6.Target = p4;
    u6._IsAlive = true;
    u6._StartTime = tick();
    local v7 = {
        Wander = Vector2.new(math.random(1000), math.random(1000))
    };
    local math_random_ret = math.random(1000);
    local math_random_ret2 = math.random(1000);
    v7.Arc = Vector3.new(math_random_ret, math_random_ret2, math.random(1000));
    u6._Seeds = v7;
    u6.Folder = Instance.new("Folder");
    u6.Folder.Name = "LightningBolt";
    game.Debris:AddItem(u6.Folder, 4);
    u6.Folder.Parent = workspace.Thrown;
    u6.rayp = RaycastParams.new();
    u6.rayp.FilterType = Enum.RaycastFilterType.Exclude;
    u6.rayp.FilterDescendantsInstances = { u6.Folder, unpack(u6.Config.IgnoreList) };
    u6.Attachments = {};
    u6.Beams = {};

    for i = 1, math.max(3, u6.Config.SegmentCount + 1) do
        local Part = Instance.new("Part");
        Part.Name = "Seg_" .. i;
        Part.Transparency = 1;
        Part.CanCollide = false;
        Part.Anchored = true;
        Part.CanQuery = false;
        Part.CanCollide = false;
        Part.Size = Vector3.new(0.1, 0.1, 0.1);
        Part.Parent = u6.Folder;
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = Part;
        table.insert(u6.Attachments, Attachment);
        local v8;

        if i > 1 then
            local v9 = u6.Attachments[i - 1];
            local Beam = Instance.new("Beam");
            Beam.Texture = "rbxassetid://448344541";
            Beam.TextureMode = Enum.TextureMode.Wrap;
            Beam.TextureLength = 2;
            Beam.TextureSpeed = u6.Config.TextureSpeed;
            Beam.LightEmission = 0;
            Beam.LightInfluence = 0;
            Beam.Transparency = NumberSequence.new(0);
            Beam.Brightness = 11;
            Beam.Color = ColorSequence.new(u6.Config.Color, u6.Config.SecondaryColor);
            Beam.Width0 = u6.Config.Width;
            Beam.Width1 = u6.Config.Width;
            Beam.FaceCamera = true;
            Beam.Attachment0 = v9;
            Beam.Attachment1 = Attachment;
            Beam.Parent = u6.Folder;
            table.insert(u6.Beams, Beam);
            v8 = i;
        else
            v8 = i;
        end;
    end;

    u6.Cylinder = Instance.new("Part");
    u6.Cylinder.CanQuery = false;
    u6.Cylinder.Name = "ImpactRing";
    u6.Cylinder.CastShadow = false;
    u6.Cylinder.Material = Enum.Material.Neon;
    u6.Cylinder.Color = u6.Config.Color;
    u6.Cylinder.Transparency = u6.Config.CylinderTransparency;
    u6.Cylinder.Anchored = true;
    u6.Cylinder.CanCollide = false;
    u6.Cylinder.Shape = Enum.PartType.Cylinder;
    u6.Cylinder.Size = Vector3.new(0.2, u6.Config.CylinderSize, u6.Config.CylinderSize);
    u6.Cylinder.Parent = u6.Folder;
    u6.Connection = RunService.Heartbeat:Connect(function(p10) -- Line: 128
        -- upvalues: u6 (copy)
        u6:_Update(p10);
    end);

    if u6.Config.Duration > 0 then
        task.delay(u6.Config.Duration, function() -- Line: 134
            -- upvalues: u6 (copy)
            if u6._IsAlive then
                u6:Destroy();
            end;
        end);
    end;

    return u6;
end;

local function getPosition(p11) -- Line: 145
    if typeof(p11) == "Vector3" then
        return p11;
    end;

    if typeof(p11) == "Instance" then
        if p11:IsA("Attachment") then
            return p11.WorldPosition;
        end;

        if p11:IsA("BasePart") then
            return p11.Position;
        end;
    end;

    return Vector3.new(0, 0, 0);
end;

local function getBezierPoint(p12, p13, p14, p15) -- Line: 156
    return p13:Lerp(p14, p12):Lerp(p14:Lerp(p15, p12), p12);
end;

function u1._Update(p16, p17) -- Line: 162
    if not p16._IsAlive then
        return;
    end;

    local Source = p16.Source;

    if typeof(Source) ~= "Vector3" then
        if typeof(Source) == "Instance" then
            if Source:IsA("Attachment") then
                Source = Source.WorldPosition;
            else
                Source = not Source:IsA("BasePart") and Vector3.new(0, 0, 0) or Source.Position;
            end;
        else
            Source = Vector3.new(0, 0, 0);
        end;
    end;

    local Target = p16.Target;

    if typeof(Target) ~= "Vector3" then
        if typeof(Target) == "Instance" then
            if Target:IsA("Attachment") then
                Target = Target.WorldPosition;
            else
                Target = not Target:IsA("BasePart") and Vector3.new(0, 0, 0) or Target.Position;
            end;
        else
            Target = Vector3.new(0, 0, 0);
        end;
    end;

    local v18 = tick() - p16._StartTime;
    local v19 = v18 * p16.Config.WanderSpeed;

    if not Source then
        return;
    end;

    if p16.Config.WanderRadius > 0 then
        local v20 = v18 * p16.Config.WanderSpeed % 1;
        local math_floor_ret = math.floor(v18 * p16.Config.WanderSpeed);
        local v21 = math.noise(math_floor_ret, p16._Seeds.Wander.X) * 3.141592653589793 * 4;
        local math_cos_ret = math.cos(v21);
        local math_sin_ret = math.sin(v21);
        local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
        local v22 = v18 * (p16.Config.WanderSpeed * 8);
        local math_noise_ret = math.noise(v22, p16._Seeds.Wander.Y);
        local math_noise_ret2 = math.noise(p16._Seeds.Wander.Y, v22);
        local v23 = Vector3.new(math_noise_ret, 0, math_noise_ret2) * (p16.Config.WanderRadius * 0.4);
        Target = Target + Vector3_new_ret * (v20 * p16.Config.WanderRadius) + v23;
    end;

    local Vector3_new_ret = Vector3.new(0, -(p16.Config.RaycastDistance + 5), 0);
    local v24 = workspace:Raycast(Target + Vector3.new(0, 5, 0), Vector3_new_ret, p16.rayp);
    local v25 = v24 and v24.Position or Target - Vector3.new(0, p16.Config.RaycastDistance / 2, 0);

    if v24 then
        p16.Cylinder.CFrame = CFrame.new(v25) * CFrame.Angles(0, 0, 1.5707963267948966);
        p16.Cylinder.Transparency = p16.Config.CylinderTransparency;
    else
        p16.Cylinder.Transparency = 1;
    end;

    local math_noise_ret = math.noise(p16._Seeds.Arc.X, v19, 0);
    local math_noise_ret2 = math.noise(p16._Seeds.Arc.Y, v19, 0);
    local v26 = (Source + v25) / 2 + Vector3.new(math_noise_ret, math_noise_ret2, math.noise(p16._Seeds.Arc.Z, v19, 0)) * p16.Config.ArcSway;
    local v27 = #p16.Attachments;

    for i, v in ipairs(p16.Attachments) do
        local v28 = (i - 1) / (v27 - 1);

        if v then
            local v29 = Source:Lerp(v26, v28):Lerp(v26:Lerp(v25, v28), v28);

            if i == 1 then
                v.Parent.Position = Source;
            elseif i == v27 then
                v.Parent.Position = v25;
            else
                local JitterIntensity = p16.Config.JitterIntensity;
                local v30 = math.random() - 0.5;
                local v31 = math.random() - 0.5;
                local v32 = math.random() - 0.5;
                local v33 = Vector3.new(v30, v31, v32) * JitterIntensity;
                v.Parent.Position = v29 + v33;
            end;
        end;
    end;

    if p16.Config.ThicknessJitter > 0 then
        for _, v in ipairs(p16.Beams) do
            local v34 = (math.random() - 0.5) * p16.Config.ThicknessJitter;
            local math_max_ret = math.max(0.1, p16.Config.Width * (1 + v34));
            v.Width0 = math_max_ret;
            v.Width1 = math_max_ret;
        end;
    end;
end;

function u1.Destroy(p35) -- Line: 275
    -- upvalues: TweenService (copy)
    if not p35._IsAlive then
        return;
    end;

    p35._IsAlive = false;

    if p35.Connection then
        p35.Connection:Disconnect();
    end;

    local TweenInfo_new_ret = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

    for _, v in ipairs(p35.Beams) do
        TweenService:Create(v, TweenInfo_new_ret, {
            Width0 = 0,
            Width1 = 0
        }):Play();
    end;

    local v36 = TweenService:Create(p35.Cylinder, TweenInfo_new_ret, {
        Size = Vector3.new(0, 0, 0),
        Transparency = 1
    });
    v36:Play();
    v36.Completed:Wait();
    p35.Folder:Destroy();
end;

function u1.UpdateTarget(p37, p38) -- Line: 294
    p37.Target = p38;
end;

return u1;