-- LocalScript: IceFreezeClient
-- Path: ReplicatedStorage/RaceGame/Client/IceFreezeClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local CollectionService = game:GetService("CollectionService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local Debris = game:GetService("Debris");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local CameraShake = require(KartShared:WaitForChild("CameraShake"));
local ScreenFlash = require(KartShared:WaitForChild("ScreenFlash"));
local VfxPlayer = require(KartShared:WaitForChild("VfxPlayer"));
local EffectBudget = require(KartShared:WaitForChild("EffectBudget"));
local MovieeRockDebri = require(KartShared:WaitForChild("MovieeRockDebri"));
local Targeting = require(KartShared:WaitForChild("Targeting"));
local IceFlight = require(KartShared:WaitForChild("IceFlight"));
local IceCube = RaceGame:WaitForChild("IceAssets"):WaitForChild("IceCube");
local CubeTrail = RaceGame:WaitForChild("IceAssets"):WaitForChild("CubeTrail");
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local LocalPlayer = Players.LocalPlayer;
local u1 = {
    fill = 0.1,
    hold = 0.08,
    fade = 0.6,
    color = Color3.fromRGB(225, 245, 255)
};
local u2 = {
    wedges = 0.5,
    color = 0.45,
    transparency = 0.3,
    carry = 0.25,
    gravity = 150,
    bounce = 0.3,
    settleSpeed = 14,
    fadeTime = 0.45,
    longest = 4,
    size = { 1.4, 3.6 },
    width = { 0.35, 0.75 },
    thickness = { 0.1, 0.26 },
    outward = { 14, 34 },
    upward = { 18, 42 },
    spin = { 8, 20 },
    lieFor = { 0.5, 1.2 }
};
local Folder = Instance.new("Folder");
Folder.Name = "IceCubeEffects";
Folder.Parent = workspace;
local Random_new_ret = Random.new();

local function between(p3) -- Line: 52
    -- upvalues: Random_new_ret (copy)
    return Random_new_ret:NextNumber(p3[1], p3[2]);
end;

local v4 = IceCube.PrimaryPart or IceCube:FindFirstChildWhichIsA("BasePart");
local u5 = v4.Color:Lerp(Color3.new(1, 1, 1), u2.color);
local Material = v4.Material;
local ColorSequence_new_ret = ColorSequence.new(v4.Color, v4.Color:Lerp(Color3.new(1, 1, 1), 0.3));

local function groundIgnore() -- Line: 61
    -- upvalues: Folder (copy), Players (copy), CollectionService (copy), Targeting (copy)
    local v6 = { Folder };

    for _, v in { "Karts", "IceCubes", "IceEffects", "IcePools", "InkPools", "SledWreckEffects", "LightningEffects", "InkEffects" } do
        local v7 = workspace:FindFirstChild(v);

        if v7 then
            table.insert(v6, v7);
        end;
    end;

    for _, v in Players:GetPlayers() do
        if v.Character then
            table.insert(v6, v.Character);
        end;
    end;

    for _, v in CollectionService:GetTagged(Targeting.DummyTag) do
        table.insert(v6, v);
    end;

    return v6;
end;

local function flash(p8) -- Line: 80
    -- upvalues: u1 (copy), Folder (copy), TweenService (copy), Debris (copy)
    local Highlight = Instance.new("Highlight");
    Highlight.Name = "IceFreezeFlash";
    Highlight.FillColor = u1.color;
    Highlight.OutlineColor = u1.color;
    Highlight.FillTransparency = u1.fill;
    Highlight.OutlineTransparency = 0;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Adornee = p8;
    Highlight.Parent = Folder;
    TweenService:Create(Highlight, TweenInfo.new(u1.fade, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, u1.hold), {
        FillTransparency = 1,
        OutlineTransparency = 1
    }):Play();
    Debris:AddItem(Highlight, u1.hold + u1.fade + 0.1);
end;

local u9 = {};
local TweenInfo_new_ret = TweenInfo.new(u2.fadeTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

local function lyingFlat(p10, p11, p12) -- Line: 98
    local LookVector = p10.part.CFrame.LookVector;
    local v13 = LookVector - p12 * LookVector:Dot(p12);

    if v13.Magnitude < 0.01 then
        v13 = p12:Cross(Vector3.new(1, 0, 0));

        if v13.Magnitude < 0.01 then
            v13 = p12:Cross(Vector3.new(0, 0, 1));
        end;
    end;

    local Unit = v13.Unit;

    if p10.thin == "X" then
        return CFrame.fromMatrix(p11, p12, Unit);
    end;

    return CFrame.fromMatrix(p11, Unit, p12);
end;

local function melt(u14, p15) -- Line: 114
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), Debris (copy), u2 (copy)
    task.delay(p15, function() -- Line: 115
        -- upvalues: u14 (copy), TweenService (ref), TweenInfo_new_ret (ref), Debris (ref), u2 (ref)
        if not u14.Parent then
            return;
        end;

        TweenService:Create(u14, TweenInfo_new_ret, {
            Transparency = 1,
            Size = u14.Size * 0.3
        }):Play();
        Debris:AddItem(u14, u2.fadeTime + 0.05);
    end);
end;

local function throwChunks(p16, p17, p18, p19) -- Line: 124
    -- upvalues: u2 (copy), KartConfig (copy), Random_new_ret (copy), Material (copy), u5 (copy), Folder (copy), u9 (copy)
    local v20 = Vector3.new(p18.X, 0, p18.Z) * u2.carry;

    for i = 1, KartConfig.IceBreakChunks do
        local size = u2.size;
        local v21 = Random_new_ret:NextNumber(size[1], size[2]);
        local width = u2.width;
        local v22 = v21 * Random_new_ret:NextNumber(width[1], width[2]);
        local thickness = u2.thickness;
        local v23 = Random_new_ret:NextNumber(thickness[1], thickness[2]);
        local v24 = Random_new_ret:NextNumber() < u2.wedges;
        local Instance_new_ret = Instance.new(v24 and "WedgePart" or "Part");
        Instance_new_ret.Name = "IceChunk";
        Instance_new_ret.Anchored = true;
        Instance_new_ret.CanCollide = false;
        Instance_new_ret.CanQuery = false;
        Instance_new_ret.CanTouch = false;
        Instance_new_ret.CastShadow = false;
        Instance_new_ret.Material = Material;
        Instance_new_ret.Color = u5;
        Instance_new_ret.Transparency = u2.transparency;
        local v25;

        if v24 then
            v25 = Vector3.new(v23, v22, v21);
        else
            v25 = Vector3.new(v21, v23, v22);
        end;

        Instance_new_ret.Size = v25;
        local v26 = Random_new_ret:NextNumber(-0.4, 0.4) * p17.X;
        local v27 = Random_new_ret:NextNumber(-0.3, 0.4) * p17.Y;
        local v28 = Random_new_ret:NextNumber(-0.4, 0.4) * p17.Z;
        local v29 = p16:PointToWorldSpace((Vector3.new(v26, v27, v28)));
        Instance_new_ret.CFrame = CFrame.new(v29) * CFrame.fromAxisAngle(Random_new_ret:NextUnitVector(), Random_new_ret:NextNumber(0, 6.283185307179586));
        Instance_new_ret.Parent = Folder;
        local v30 = (v29 - p16.Position) * Vector3.new(1, 0, 1);

        if v30.Magnitude < 0.3 then
            local v31 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local math_cos_ret = math.cos(v31);
            local math_sin_ret = math.sin(v31);
            v30 = Vector3.new(math_cos_ret, 0, math_sin_ret);
        end;

        local v32 = {
            bounced = false,
            part = Instance_new_ret
        };
        local outward = u2.outward;
        local v33 = v30.Unit * Random_new_ret:NextNumber(outward[1], outward[2]);
        local upward = u2.upward;
        local v34 = Random_new_ret:NextNumber(upward[1], upward[2]);
        v32.velocity = v33 + Vector3.new(0, v34, 0) + v20;
        v32.spinAxis = Random_new_ret:NextUnitVector();
        local spin = u2.spin;
        v32.spinSpeed = Random_new_ret:NextNumber(spin[1], spin[2]);
        v32.radius = v23 / 2;
        v32.thin = v24 and "X" or "Y";
        v32.params = p19;
        v32.born = os.clock();
        table.insert(u9, v32);
        local _ = i;
    end;
end;

RunService.Heartbeat:Connect(function(p35) -- Line: 167
    -- upvalues: u2 (copy), u9 (copy), TweenService (copy), TweenInfo_new_ret (copy), Debris (copy), lyingFlat (copy), Random_new_ret (copy)
    local Vector3_new_ret = Vector3.new(0, -u2.gravity * p35, 0);

    for i = #u9, 1, -1 do
        local v36 = u9[i];
        local part = v36.part;
        local v37;

        if part.Parent then
            v36.velocity = v36.velocity + Vector3_new_ret;
            local v38 = v36.velocity * p35;
            local v39;

            if v38.Y < 0 then
                v39 = v38 + Vector3.new(0, -v36.radius, 0);
            else
                v39 = v38;
            end;

            local v40 = workspace:Raycast(part.Position, v39, v36.params);

            if v40 then
                if v36.bounced or v36.velocity.Magnitude < u2.settleSpeed then
                    table.remove(u9, i);
                    part.CFrame = lyingFlat(v36, v40.Position + v40.Normal * v36.radius, v40.Normal);
                    local lieFor = u2.lieFor;
                    local v41 = Random_new_ret:NextNumber(lieFor[1], lieFor[2]);
                    task.delay(v41, function() -- Line: 115
                        -- upvalues: part (copy), TweenService (ref), TweenInfo_new_ret (ref), Debris (ref), u2 (ref)
                        if not part.Parent then
                            return;
                        end;

                        TweenService:Create(part, TweenInfo_new_ret, {
                            Transparency = 1,
                            Size = part.Size * 0.3
                        }):Play();
                        Debris:AddItem(part, u2.fadeTime + 0.05);
                    end);
                    v37 = i;
                else
                    v36.bounced = true;
                    local velocity = v36.velocity;
                    local Normal = v40.Normal;
                    v36.velocity = (velocity - 2 * velocity:Dot(Normal) * Normal) * u2.bounce;
                    v36.spinSpeed = v36.spinSpeed * 0.5;
                    part.Position = v40.Position + Normal * (v36.radius + 0.05);
                    v37 = i;
                end;
            else
                part.CFrame = (part.CFrame + v38) * CFrame.fromAxisAngle(v36.spinAxis, v36.spinSpeed * p35);

                if os.clock() - v36.born > u2.longest then
                    table.remove(u9, i);
                    task.delay(0, function() -- Line: 115
                        -- upvalues: part (copy), TweenService (ref), TweenInfo_new_ret (ref), Debris (ref), u2 (ref)
                        if not part.Parent then
                            return;
                        end;

                        TweenService:Create(part, TweenInfo_new_ret, {
                            Transparency = 1,
                            Size = part.Size * 0.3
                        }):Play();
                        Debris:AddItem(part, u2.fadeTime + 0.05);
                    end);
                    v37 = i;
                else
                    v37 = i;
                end;
            end;
        else
            table.remove(u9, i);
            v37 = i;
        end;
    end;
end);
local u42 = nil;
local u43 = nil;
local u44 = nil;

local function frostLabel() -- Line: 207
    -- upvalues: u42 (ref), KartConfig (copy), LocalPlayer (copy)
    if u42 and u42:IsDescendantOf(game) then
        return u42;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "IceVignette";
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
    ScreenGui.ClipToDeviceSafeArea = false;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 49;
    u42 = Instance.new("ImageLabel");
    u42.Name = "Frost";
    u42.Size = UDim2.fromScale(1, 1);
    u42.BackgroundTransparency = 1;
    u42.Image = KartConfig.IceVignette.Image;
    u42.ImageTransparency = 1;
    u42.ScaleType = Enum.ScaleType.Stretch;
    u42.Parent = ScreenGui;
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");

    return u42;
end;

local function fadeFrost(p45, p46, p47, u48) -- Line: 229
    -- upvalues: frostLabel (copy), u44 (ref), TweenService (copy)
    local v49 = frostLabel();

    if u44 then
        u44:Cancel();
    end;

    local u50 = TweenService:Create(v49, TweenInfo.new(p46, Enum.EasingStyle.Quad, p47), {
        ImageTransparency = 1 - p45
    });
    u44 = u50;

    if u48 then
        u50.Completed:Connect(function(p51) -- Line: 239
            -- upvalues: u44 (ref), u50 (copy), u48 (copy)
            if p51 == Enum.PlaybackState.Completed and u44 == u50 then
                u48();
            end;
        end);
    end;

    u50:Play();
end;

local function startFrost(p52) -- Line: 248
    -- upvalues: KartConfig (copy), u43 (ref), fadeFrost (copy)
    local IceVignette = KartConfig.IceVignette;
    u43 = p52;
    fadeFrost(IceVignette.Flash, IceVignette.FadeIn, Enum.EasingDirection.Out, function() -- Line: 251
        -- upvalues: fadeFrost (ref), IceVignette (copy)
        fadeFrost(IceVignette.Strength, IceVignette.Settle, Enum.EasingDirection.InOut);
    end);
end;

LocalPlayer.CharacterAdded:Connect(function() -- Line: 256, Name: stopFrost
    -- upvalues: u43 (ref), fadeFrost (copy), KartConfig (copy)
    if u43 == nil then
        return;
    end;

    u43 = nil;
    fadeFrost(0, KartConfig.IceVignette.FadeOut, Enum.EasingDirection.Out);
end);

local function onFreeze(p53, p54) -- Line: 266
    -- upvalues: flash (copy), KartSfx (copy), VfxPlayer (copy), LocalPlayer (copy), ScreenFlash (copy), KartConfig (copy), CameraShake (copy), u43 (ref), fadeFrost (copy)
    flash(p53.Parent or p53);

    if p54 then
        flash(p54);
    end;

    local v55 = p53.Position - Vector3.new(0, p53.Size.Y / 2, 0);
    KartSfx.play("IceShardVictim", v55);
    VfxPlayer.playAt("1102", CFrame.new(v55));

    if p54 ~= nil and p54 == LocalPlayer.Character then
        ScreenFlash.flash(KartConfig.IceFreezeFlash);
        CameraShake.add(KartConfig.IceFreezeShake);
        local IceVignette = KartConfig.IceVignette;
        u43 = p54;
        fadeFrost(IceVignette.Flash, IceVignette.FadeIn, Enum.EasingDirection.Out, function() -- Line: 251
            -- upvalues: fadeFrost (ref), IceVignette (copy)
            fadeFrost(IceVignette.Strength, IceVignette.Settle, Enum.EasingDirection.InOut);
        end);
    end;
end;

local function onBreak(p56, p57, p58, p59, p60, p61, p62) -- Line: 281
    -- upvalues: groundIgnore (copy), EffectBudget (copy), KartConfig (copy), throwChunks (copy), MovieeRockDebri (copy), VfxPlayer (copy), KartSfx (copy), CameraShake (copy), LocalPlayer (copy), ScreenFlash (copy), u43 (ref), fadeFrost (copy)
    local v63 = groundIgnore();
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = v63;
    RaycastParams_new_ret.RespectCanCollide = true;
    local v64 = EffectBudget.near(p60, KartConfig.EffectRange);

    if v64 then
        throwChunks(p57, p58, p59, RaycastParams_new_ret);
    end;

    if v64 and KartConfig.IceBreakCraterRadius > 0 then
        local success, result = pcall(MovieeRockDebri.KartCrater, {
            Position = p60,
            Radius = KartConfig.IceBreakCraterRadius,
            ChunkScale = KartConfig.IceBreakCraterChunk,
            IgnoreList = v63
        });

        if not success then
            warn("[IceFreezeClient] the crater didn\'t appear: " .. tostring(result));
        end;
    end;

    VfxPlayer.playAt("1102", CFrame.new(p60));
    KartSfx.play("IceCubeLand", p57.Position);
    local table_clone_ret = table.clone(KartConfig.IceBreakShake);
    table_clone_ret.Position = p60;
    CameraShake.add(table_clone_ret);

    if p56 ~= nil and p56 == LocalPlayer.Character then
        ScreenFlash.flash(KartConfig.IceBreakFlash);
    end;

    if p56 ~= nil and p56 == u43 then
        if u43 == nil then
            return;
        end;

        u43 = nil;
        fadeFrost(0, KartConfig.IceVignette.FadeOut, Enum.EasingDirection.Out);
    end;
end;

local function _() -- Line: 316
    return workspace:GetServerTimeNow();
end;

local u65 = {};

local function makeTrail() -- Line: 322
    -- upvalues: CubeTrail (copy), ColorSequence_new_ret (copy)
    local Part = Instance.new("Part");
    Part.Name = "IceCubeTrail";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = Part;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Parent = Part;
    local v66 = CubeTrail:Clone();
    v66.Color = ColorSequence_new_ret;
    v66.Attachment0 = Attachment;
    v66.Attachment1 = Attachment2;
    v66.Parent = Part;

    return {
        carrier = Part,
        left = Attachment,
        right = Attachment2,
        trail = v66,
        width = CubeTrail:GetAttribute("Width") or 5,
        lead = CubeTrail:GetAttribute("Lead") or 0
    };
end;

local function placeTrail(p67, p68, p69) -- Line: 348
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v70 = p69:Cross(not workspace_CurrentCamera and Vector3.new(0, 0, 1) or workspace_CurrentCamera.CFrame.Position - p68);

    if v70.Magnitude < 0.001 then
        v70 = p67.across or (not workspace_CurrentCamera and Vector3.new(1, 0, 0) or workspace_CurrentCamera.CFrame.RightVector);
    end;

    local Unit = v70.Unit;

    if p67.across and Unit:Dot(p67.across) < 0 then
        Unit = -Unit;
    end;

    p67.across = Unit;
    p67.carrier.CFrame = CFrame.new(p68 + (p69.Magnitude <= 0.001 and Vector3.new(0, 0, 0) or p69.Unit * p67.lead));
    p67.left.Position = -Unit * (p67.width / 2);
    p67.right.Position = Unit * (p67.width / 2);
end;

local function endTrail(p71) -- Line: 367
    -- upvalues: Debris (copy)
    p71.trail.Enabled = false;
    Debris:AddItem(p71.carrier, p71.trail.Lifetime + 0.1);
end;

local function shatterHere(p72, p73) -- Line: 372
    -- upvalues: Debris (copy), IceFlight (copy), groundIgnore (copy), onBreak (copy)
    if p72.done then
        return;
    end;

    p72.done = true;

    if p72.trail then
        local trail = p72.trail;
        trail.trail.Enabled = false;
        Debris:AddItem(trail.carrier, trail.trail.Lifetime + 0.1);
        p72.trail = nil;
    end;

    local v74, v75 = IceFlight.at(p72.startCFrame, p72.velocity, p72.spin, p73);

    for _, v in p72.parts do
        v.LocalTransparencyModifier = 1;
    end;

    local land = p72.land;
    local normal = p72.normal;

    if not land then
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = groundIgnore();
        RaycastParams_new_ret.RespectCanCollide = true;
        local v76 = workspace:Raycast(v74.Position, Vector3.new(0, -40, 0), RaycastParams_new_ret);

        if v76 then
            land = v76.Position;
        else
            land = v74.Position - Vector3.new(0, p72.cube.Size.Y / 2, 0);
        end;

        if v76 then
            normal = v76.Normal;
        else
            normal = Vector3.new(0, 1, 0);
        end;
    end;

    onBreak(p72.rider, v74, p72.cube.Size, v75, land, normal, p72.seed);
end;

local function onCubeAdded(p77) -- Line: 398
    -- upvalues: makeTrail (copy), IceFlight (copy), placeTrail (copy), Folder (copy), u65 (copy), onFreeze (copy)
    local v78 = p77:IsA("Model") and (p77.PrimaryPart or p77:FindFirstChildWhichIsA("BasePart"));
    local Attribute = p77:GetAttribute("Start");
    local Attribute2 = p77:GetAttribute("StartCFrame");
    local Attribute3 = p77:GetAttribute("Velocity");
    local Attribute4 = p77:GetAttribute("Spin");
    local Attribute5 = p77:GetAttribute("FlightTime");

    if not (v78 and (type(Attribute) == "number" and (typeof(Attribute2) == "CFrame" and (typeof(Attribute3) == "Vector3" and (typeof(Attribute4) == "Vector3" and type(Attribute5) == "number"))))) then
        return;
    end;

    local Rider = p77:FindFirstChild("Rider");
    local v79 = Rider and (Rider:IsA("ObjectValue") and Rider.Value) or nil;
    local Attribute6 = p77:GetAttribute("LandPosition");
    local Attribute7 = p77:GetAttribute("LandNormal");
    local v80 = {};

    for _, descendant in p77:GetDescendants() do
        if descendant:IsA("BasePart") then
            table.insert(v80, descendant);
        end;
    end;

    local v81 = {
        done = false,
        cube = v78,
        parts = v80,
        rider = v79,
        start = Attribute,
        startCFrame = Attribute2,
        velocity = Attribute3,
        spin = Attribute4,
        flightTime = Attribute5
    };

    if typeof(Attribute6) ~= "Vector3" then
        Attribute6 = nil;
    end;

    v81.land = Attribute6;
    v81.normal = (typeof(Attribute7) ~= "Vector3" or Attribute7.Magnitude <= 0.01) and Vector3.new(0, 1, 0) or Attribute7.Unit;
    v81.seed = p77:GetAttribute("Seed");
    local v82 = workspace:GetServerTimeNow() - Attribute;
    local math_clamp_ret = math.clamp(v82, 0, Attribute5);

    if math_clamp_ret < Attribute5 then
        v81.trail = makeTrail();
        local v83, v84 = IceFlight.at(Attribute2, Attribute3, Attribute4, math_clamp_ret);
        placeTrail(v81.trail, v83.Position, v84);
        v81.trail.carrier.Parent = Folder;
    end;

    u65[p77] = v81;

    if workspace:GetServerTimeNow() - Attribute < 1 then
        onFreeze(v78, v79);
    end;
end;

local IceCubes = workspace:WaitForChild("IceCubes");
IceCubes.ChildAdded:Connect(onCubeAdded);
IceCubes.ChildRemoved:Connect(function(p85) -- Line: 443
    -- upvalues: u65 (copy), shatterHere (copy)
    local v86 = u65[p85];
    u65[p85] = nil;

    if v86 and not v86.done then
        local v87 = workspace:GetServerTimeNow() - v86.start;
        shatterHere(v86, (math.clamp(v87, 0, v86.flightTime)));
    end;
end);

for _, child in IceCubes:GetChildren() do
    onCubeAdded(child);
end;

RunService.RenderStepped:Connect(function() -- Line: 454
    -- upvalues: u65 (copy), IceFlight (copy), placeTrail (copy), shatterHere (copy)
    local ServerTimeNow = workspace:GetServerTimeNow();

    for _, v in u65 do
        if not v.done and v.cube.Parent then
            local math_max_ret = math.max(ServerTimeNow - v.start, 0);
            local math_min_ret = math.min(math_max_ret, v.flightTime);
            local v88, v89 = IceFlight.at(v.startCFrame, v.velocity, v.spin, math_min_ret);
            v.cube.CFrame = v88;

            if v.trail then
                placeTrail(v.trail, v88.Position, v89);
            end;

            if v.flightTime <= math_min_ret then
                shatterHere(v, v.flightTime);
            end;
        end;
    end;
end);