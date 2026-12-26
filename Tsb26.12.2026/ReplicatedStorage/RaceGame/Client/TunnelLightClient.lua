-- LocalScript: TunnelLightClient
-- Path: ReplicatedStorage/RaceGame/Client/TunnelLightClient

-- Decompiled with Potassium's decompiler.

local u1 = workspace:FindFirstChild("RaceWorld") or (game:GetService("ReplicatedStorage"):FindFirstChild("RaceWorld") or workspace:WaitForChild("RaceWorld"));
local CollectionService = game:GetService("CollectionService");
local Debris = game:GetService("Debris");
local Lighting = game:GetService("Lighting");
local Players = game:GetService("Players");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local RunService = game:GetService("RunService");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local Course = require(KartShared:WaitForChild("Course"));
local EffectBudget = require(KartShared:WaitForChild("EffectBudget"));
local Targeting = require(KartShared:WaitForChild("Targeting"));
local Color3_new_ret = Color3.new(1, 1, 1);
local ColorSequence_new_ret = ColorSequence.new(Color3.fromRGB(222, 238, 255));
local u2 = { 1.9, 0.11 };
local u3 = {
    Behind = 70,
    Out = 52,
    Reach = { 150, 235 },
    Width = { 5, 30 },
    Up = { 6, 42 }
};
local u4 = { 0.35, 1.1 };
local TunnelGlow = KartConfig.TunnelGlow;
local LocalPlayer = Players.LocalPlayer;
local u5 = {};
local Random_new_ret = Random.new();

local function markers() -- Line: 39
    -- upvalues: u1 (copy)
    local PositionTracker = u1:FindFirstChild("PositionTracker");
    local v6;

    if PositionTracker then
        v6 = PositionTracker:FindFirstChild("LapOut");
    else
        v6 = PositionTracker;
    end;

    if PositionTracker then
        PositionTracker = PositionTracker:FindFirstChild("LapIn");
    end;

    return v6, PositionTracker;
end;

local function drift(p7, p8, p9, p10) -- Line: 44
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = p7;
    ParticleEmitter.Texture = p8;
    ParticleEmitter.Shape = Enum.ParticleEmitterShape.Box;
    ParticleEmitter.EmissionDirection = Enum.NormalId.Front;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Speed = NumberRange.new(p10.Speed[1] * p9, p10.Speed[2] * p9);
    ParticleEmitter.Lifetime = NumberRange.new(p10.Lifetime[1], p10.Lifetime[2]);
    ParticleEmitter.Size = NumberSequence.new(p10.Size[1] * p9, p10.Size[2] * p9);
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, p10.Clear), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.LightEmission = p10.Emission;
    ParticleEmitter.Brightness = p10.Brightness;
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(232, 243, 255));
    ParticleEmitter.SpreadAngle = p10.Spread;
    ParticleEmitter.Rotation = NumberRange.new(0, 360);
    ParticleEmitter.RotSpeed = NumberRange.new(-10, 10);

    return ParticleEmitter;
end;

local function strip(p11, p12, p13, p14, p15, p16) -- Line: 69
    -- upvalues: ColorSequence_new_ret (copy)
    local Attachment = Instance.new("Attachment");
    local Attachment2 = Instance.new("Attachment");
    local v17 = p11.CFrame:PointToObjectSpace(p13);
    local v18 = p11.CFrame:PointToObjectSpace(p14);
    Attachment.Position = v17;
    Attachment2.Position = v18;
    Attachment.Parent = p11;
    Attachment2.Parent = p11;
    local Beam = Instance.new("Beam");
    Beam.Name = p12;
    Beam.Attachment0 = Attachment;
    Beam.Attachment1 = Attachment2;
    Beam.Texture = "rbxassetid://13712004045";
    Beam.TextureMode = Enum.TextureMode.Stretch;
    Beam.TextureLength = 1;
    Beam.TextureSpeed = 0;
    Beam.FaceCamera = true;
    Beam.Segments = 1;
    local v19 = p15[2];
    Beam.Width0 = p15[1];
    Beam.Width1 = v19;
    Beam.Color = ColorSequence_new_ret;
    Beam.LightEmission = 1;
    Beam.LightInfluence = 0;
    Beam.Brightness = p16;
    Beam.Transparency = NumberSequence.new(1);
    Beam.Parent = p11;

    return Beam;
end;

local function build(p20) -- Line: 90
    -- upvalues: u1 (copy), TunnelGlow (copy), strip (copy), u2 (copy), EffectBudget (copy), u3 (copy), Random_new_ret (copy), drift (copy)
    local PositionTracker = u1:FindFirstChild("PositionTracker");
    local v21;

    if PositionTracker then
        v21 = PositionTracker:FindFirstChild("LapOut");
    else
        v21 = PositionTracker;
    end;

    if PositionTracker then
        PositionTracker = PositionTracker:FindFirstChild("LapIn");
    end;

    if p20.coming then
        v21 = PositionTracker;
    end;

    if not v21 then
        return;
    end;

    local part = p20.part;
    local v22 = v21.CFrame.LookVector * (p20.coming and 1 or -1);
    local CFrame2 = part.CFrame;
    local Size = part.Size;
    local v23 = v22:Dot(CFrame2.RightVector);
    local v24 = math.abs(v23) * Size.X / 2;
    local v25 = v22:Dot(CFrame2.LookVector);
    local v26 = v24 + math.abs(v25) * Size.Z / 2;
    local v27 = Size.Y / 114;
    local v28 = part.Position + v22 * v26;
    local Part = Instance.new("Part");
    Part.Name = "TunnelLight";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(Size.Z * 0.7, Size.Y * 0.7, 1);
    local v29 = Vector3.new(v28.X, v21.Position.Y + 32 * v27, v28.Z) + v22 * 10 * v27;
    Part.CFrame = CFrame.lookAt(v29, v29 + v22);
    local v30 = TunnelGlow.Size * (not p20.coming and 1 or TunnelGlow.ShareIn);
    local Vector3_new_ret = Vector3.new(0, v30 / 2, 0);
    local v31 = v22:Cross(Vector3.new(0, 1, 0)) * v30 / 2;
    p20.halo = strip(Part, "Halo", v29 - Vector3_new_ret, v29 + Vector3_new_ret, { v30, v30 }, 1);
    p20.shafts = {};

    if not p20.coming then
        p20.streak = strip(Part, "Streak", v29 - v31 * u2[1], v29 + v31 * u2[1], { v30 * u2[2], v30 * u2[2] }, 2);
        local v32 = TunnelGlow.ShaftCount * EffectBudget.share() + 0.5;
        local math_floor_ret = math.floor(v32);
        local math_max_ret = math.max(3, math_floor_ret);

        for i = 1, math_max_ret do
            local v33 = ((i - 0.5) / math_max_ret * 2 - 1) * u3.Out + Random_new_ret:NextNumber(-3, 3);
            local v34 = Random_new_ret:NextNumber(u3.Up[1], u3.Up[2]);
            local LookVector = (CFrame.lookAlong(Vector3.new(0, 0, 0), v22) * CFrame.Angles(0, math.rad(-v33), 0) * CFrame.Angles(math.rad(v34), 0, 0)).LookVector;
            local v35 = v29 + v31 * (v33 / u3.Out) * 0.12;
            local v36 = Random_new_ret:NextNumber(-16, 34);
            local v37 = v35 + Vector3.new(0, v36, 0);
            local v38 = Random_new_ret:NextNumber(u3.Reach[1], u3.Reach[2]);
            local shafts = p20.shafts;
            local v39 = {
                beam = strip(Part, "Shaft", v37 - LookVector * u3.Behind, v37 + LookVector * v38, u3.Width, 2),
                strong = Random_new_ret:NextNumber(0.55, 1),
                at = Random_new_ret:NextNumber(0, 6.283185307179586),
                pace = Random_new_ret:NextNumber(0.7, 1.3)
            };
            table.insert(shafts, v39);
            local _ = i;
        end;
    end;

    p20.mist = drift("Mist", "rbxasset://textures/particles/smoke_main.dds", v27, {
        Clear = 0.84,
        Emission = 0.8,
        Brightness = 1.6,
        Speed = { 10, 24 },
        Lifetime = { 2.2, 4 },
        Size = { 14, 38 },
        Spread = Vector2.new(22, 12)
    });
    p20.mist.Parent = Part;
    p20.snow = drift("Snow", "rbxassetid://16879789169", v27, {
        Clear = 0.1,
        Emission = 1,
        Brightness = 3,
        Speed = { 16, 40 },
        Lifetime = { 1.6, 3 },
        Size = { 0.45, 0.25 },
        Spread = Vector2.new(28, 28)
    });
    p20.snow.Parent = Part;
    local SurfaceLight = Instance.new("SurfaceLight");
    SurfaceLight.Face = Enum.NormalId.Front;
    SurfaceLight.Angle = 140;
    SurfaceLight.Range = 60;
    SurfaceLight.Brightness = 0;
    SurfaceLight.Color = Color3.fromRGB(230, 246, 255);
    SurfaceLight.Parent = Part;
    p20.lamp = SurfaceLight;
    p20.holder = Part;
    Part.Parent = workspace;
end;

local function putOut(p40) -- Line: 155
    -- upvalues: Debris (copy)
    if p40.holder then
        local snow = p40.snow;
        p40.mist.Rate = 0;
        snow.Rate = 0;
        p40.lamp.Brightness = 0;
        p40.halo.Enabled = false;

        if p40.streak then
            p40.streak.Enabled = false;
            p40.streak = nil;
        end;

        for _, v in p40.shafts do
            v.beam.Enabled = false;
        end;

        Debris:AddItem(p40.holder, 4);
        p40.holder = nil;
    end;

    p40.level = 0;
    p40.part.Color = p40.base;
end;

local function add(p41) -- Line: 197
    -- upvalues: u5 (copy), u1 (copy)
    if not p41:IsA("BasePart") or u5[p41] then
        return;
    end;

    local PositionTracker = u1:FindFirstChild("PositionTracker");
    local v42;

    if PositionTracker then
        v42 = PositionTracker:FindFirstChild("LapOut");
    else
        v42 = PositionTracker;
    end;

    if PositionTracker then
        PositionTracker = PositionTracker:FindFirstChild("LapIn");
    end;

    if v42 and PositionTracker then
        u5[p41] = {
            level = 0,
            goal = 0,
            part = p41,
            coming = (p41.Position - PositionTracker.Position).Magnitude < (p41.Position - v42.Position).Magnitude,
            base = p41.Color
        };
    end;
end;

u1:WaitForChild("PositionTracker");
CollectionService:GetInstanceAddedSignal("TunnelLight"):Connect(add);
CollectionService:GetInstanceRemovedSignal("TunnelLight"):Connect(function(p43) -- Line: 207, Name: remove
    -- upvalues: u5 (copy), putOut (copy)
    local v44 = u5[p43];

    if v44 then
        putOut(v44);
        u5[p43] = nil;
    end;
end);
local u45 = 0;
local u46 = 0;

local function show(p47) -- Line: 174
    -- upvalues: build (copy), Color3_new_ret (copy), TunnelGlow (copy), u4 (copy), EffectBudget (copy)
    if not p47.holder then
        build(p47);

        if not p47.holder then
            return;
        end;
    end;

    local level = p47.level;
    p47.part.Color = p47.base:Lerp(Color3_new_ret, (math.min(level * 1.7, 1)));
    p47.halo.Transparency = NumberSequence.new(1 - TunnelGlow.Halo * level);

    if p47.streak then
        p47.streak.Transparency = NumberSequence.new(1 - TunnelGlow.Streak * level * level);
    end;

    local v48 = os.clock() * u4[2];

    for _, v in p47.shafts do
        local v49 = v.strong * (1 - u4[1] * (math.sin(v48 * v.pace + v.at) * 0.5 + 0.5));
        v.beam.Transparency = NumberSequence.new(1 - TunnelGlow.Shafts * level * v49);
    end;

    p47.lamp.Brightness = TunnelGlow.Light * level;
    local v50 = math.min(level * 2.5, 1) * EffectBudget.share();
    local snow = p47.snow;
    local v51 = TunnelGlow.Snow * v50;
    p47.mist.Rate = TunnelGlow.Mist * v50;
    snow.Rate = v51;
end;

local u52 = nil;

for _, v in CollectionService:GetTagged("TunnelLight") do
    add(v);
end;

local u53 = {};

local function whiten(p54, p55) -- Line: 223
    -- upvalues: u53 (copy), Targeting (copy), Color3_new_ret (copy)
    local v56 = u53[p54];

    if p55 <= 0 then
        if v56 then
            for _, v in v56 do
                v:Destroy();
            end;

            u53[p54] = nil;
        end;

        return;
    end;

    if not v56 then
        v56 = {};
        local v57 = Targeting.riderOf(p54);
        local v58 = {};

        if not v57 or v57:IsDescendantOf(p54) then
            v57 = nil;
        end;

        v58[1], v58[2] = p54, v57;

        for _, v in v58 do
            local Highlight = Instance.new("Highlight");
            Highlight.Name = "TunnelWhite";
            Highlight.FillColor = Color3_new_ret;
            Highlight.OutlineTransparency = 1;
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.Adornee = v;
            Highlight.Parent = p54;
            table.insert(v56, Highlight);
        end;

        u53[p54] = v56;
    end;

    for _, v in v56 do
        v.FillTransparency = 1 - p55;
    end;
end;

local function darken(p59) -- Line: 254
    -- upvalues: Lighting (copy), u52 (ref), TunnelGlow (copy)
    local v60 = Lighting:FindFirstChildOfClass("BloomEffect");

    if p59 <= 0 then
        if u52 then
            Lighting.ExposureCompensation = u52.exposure;

            if v60 then
                v60.Intensity = u52.bloom;
            end;

            u52 = nil;
        end;

        return;
    end;

    u52 = u52 or {
        exposure = Lighting.ExposureCompensation,
        bloom = not v60 and 0 or v60.Intensity
    };
    Lighting.ExposureCompensation = u52.exposure - TunnelGlow.Dim * p59;

    if v60 then
        v60.Intensity = u52.bloom + TunnelGlow.Bloom * p59;
    end;
end;

local function wanted() -- Line: 273
    -- upvalues: LocalPlayer (copy), u53 (copy), Course (copy), TunnelGlow (copy), Targeting (copy), whiten (copy)
    if workspace:GetAttribute("RaceState") ~= "Racing" or not LocalPlayer:GetAttribute("InRace") then
        for i in table.clone(u53) do
            local v61 = u53[i];

            if v61 then
                for _, v in v61 do
                    v:Destroy();
                end;

                u53[i] = nil;
            end;
        end;

        return 0, 0, 0;
    end;

    local v62 = Course.length();
    local v63 = Course.laps();
    local v64 = Course.lapEnds();
    local v65 = v62 - TunnelGlow.From;
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v66 = 0;
    local v67 = 0;
    local v68 = 0;

    for _, v in Targeting.racers() do
        local v69 = Targeting.rootOf(v);
        local v70 = v69 and not v:GetAttribute("Finished") and Course.progressOf(v, v69.Position);

        if v70 then
            local v71 = v:GetAttribute("OwnerUserId") == LocalPlayer.UserId;
            local v72 = v71 and 1 or TunnelGlow.Pass;
            local v73;

            if v65 < v70 then
                local v74;

                if v64 and (v:GetAttribute("Lap") or 1) < v63 then
                    v74 = v64;
                else
                    v74 = v62;
                end;

                v73 = math.clamp((v70 - v65) / (v74 - v65), 0, 1);
                v67 = math.max(v67, v72 * v73);

                if not v71 then
                    v73 = v68;
                end;
            else
                v73 = v68;
            end;

            local Attribute = v:GetAttribute("LapAt");

            if Attribute and ServerTimeNow - Attribute < TunnelGlow.Out then
                v66 = math.max(v66, v72 * (1 - (ServerTimeNow - Attribute) / TunnelGlow.Out) ^ 1.5);
            end;

            if v71 then
                v68 = v73;
            else
                local v75 = 0;

                if v64 and (v:GetAttribute("Lap") or 1) < v63 then
                    v75 = 1 - (v64 - v70 - 14) / (TunnelGlow.Dissolve - 14);
                elseif Attribute then
                    v75 = 1 - (ServerTimeNow - Attribute) / TunnelGlow.DissolveBack;
                end;

                whiten(v, (math.clamp(v75, 0, 1)));
                v68 = v73;
            end;
        else
            local v76 = u53[v];

            if v76 then
                for _, v2 in v76 do
                    v2:Destroy();
                end;

                u53[v] = nil;
            end;
        end;
    end;

    return v67, math.min(v66, 1), v68;
end;

local u77 = 0;
RunService.Heartbeat:Connect(function(p78) -- Line: 319
    -- upvalues: u77 (ref), u5 (copy), wanted (copy), u45 (ref), u46 (ref), darken (copy), putOut (copy), show (copy)
    u77 = u77 + p78;

    if u77 >= 0.05 then
        u77 = 0;

        if next(u5) then
            local v79, v80, v81 = wanted();
            u45 = v81 * v81;

            for _, v in u5 do
                local v82;

                if v.coming then
                    v82 = v80;
                else
                    v82 = v79;
                end;

                v.goal = v82;
            end;
        end;
    end;

    if u46 > 0 or u45 > 0 then
        u46 = u46 + (u45 - u46) * (1 - math.exp(-7 * p78));

        if u45 == 0 and u46 < 0.01 then
            u46 = 0;
        end;

        darken(u46);
    end;

    for _, v in u5 do
        local level = v.level;
        local goal = v.goal;

        if level ~= 0 or goal ~= 0 then
            local v83;

            if v.coming and level < goal then
                v83 = goal;
            else
                v83 = level + (goal - level) * (1 - math.exp(-(level < goal and 9 or 2.5) * p78));
            end;

            v.level = v83;

            if goal == 0 and v83 < 0.01 then
                putOut(v);
            else
                show(v);
            end;
        end;
    end;
end);