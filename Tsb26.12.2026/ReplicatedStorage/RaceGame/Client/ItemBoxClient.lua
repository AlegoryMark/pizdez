-- LocalScript: ItemBoxClient
-- Path: ReplicatedStorage/RaceGame/Client/ItemBoxClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
game:GetService("StarterGui");
local CollectionService = game:GetService("CollectionService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local ItemCatalog = require(KartShared:WaitForChild("ItemCatalog"));
local ItemUse = require(KartShared:WaitForChild("ItemUse"));
local CameraShake = require(KartShared:WaitForChild("CameraShake"));
local ScreenFlash = require(KartShared:WaitForChild("ScreenFlash"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local ConfettiBurst = RaceGame:WaitForChild("ConfettiBurst");
local Effects = require(ConfettiBurst:WaitForChild("Effects"));
local confetti = ConfettiBurst:WaitForChild("Assets"):WaitForChild("confetti");
local LocalPlayer = Players.LocalPlayer;
local u1 = { 18, 160 };
local Color3_new_ret = Color3.new(1, 1, 1);
local NumberRange_new_ret = NumberRange.new(24, 40);
Effects.init();

local function setTransparency(p2, p3) -- Line: 69
    for _, v in p2 do
        v.LocalTransparencyModifier = p3;
    end;
end;

local function backOut(p4) -- Line: 75
    local v5 = p4 - 1;

    return v5 * v5 * (2.9 * v5 + 1.9) + 1;
end;

local function burstSeed(p6) -- Line: 81
    local Attribute = p6:GetAttribute("PoppedAt");

    if type(Attribute) == "number" then
        return math.floor(Attribute * 1000) % 1073741823 + 1;
    end;

    return nil;
end;

local function refreshAura(p7) -- Line: 202
    local v8 = p7.auraOn and p7.near;

    if p7.auraShown == v8 then
        return;
    end;

    p7.auraShown = v8;

    for _, v in p7.emitters do
        v.Enabled = v8;

        if not p7.auraOn then
            v:Clear();
        end;
    end;

    for _, v in p7.lights do
        v.Enabled = v8;
    end;
end;

local function setGlow(p9, p10) -- Line: 219
    if p9.glow and p9.glowing ~= p10 then
        p9.glowing = p10;
        local v11;

        if p10 then
            v11 = p9.model;
        else
            v11 = nil;
        end;

        p9.glow.Parent = v11;
    end;
end;

local function setAura(p12, p13) -- Line: 226
    -- upvalues: refreshAura (copy)
    p12.auraOn = p13;
    refreshAura(p12);

    if not (p13 or (not p12.glow or p12.glowing == false)) then
        p12.glowing = false;
        p12.glow.Parent = nil;
    end;
end;

local table_create_ret = table.create(60);

local function confettiAtCamera(p14, p15) -- Line: 89
    -- upvalues: KartConfig (copy), confetti (copy), NumberRange_new_ret (copy)
    local PresentConfettiAtCamera = KartConfig.PresentConfettiAtCamera;

    if PresentConfettiAtCamera <= 0 then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "ConfettiAtCamera";
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CFrame = CFrame.lookAt(p14, p15.CFrame.Position);
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = Part;
    local v16 = {};
    local v17 = 0;

    for _, descendant in confetti:GetDescendants() do
        if descendant:IsA("ParticleEmitter") and descendant.Parent.Name == "red" then
            local v18 = descendant:Clone();
            v18.EmissionDirection = Enum.NormalId.Front;
            v18.SpreadAngle = Vector2.new(30, 30);
            v18.Speed = NumberRange_new_ret;
            v18.Parent = Attachment;
            table.insert(v16, v18);
            v17 = math.max(v17, v18.Lifetime.Max);
        end;
    end;

    Part.Parent = workspace:FindFirstChild("ConfettiFX") or workspace;

    for i = 1, PresentConfettiAtCamera do
        v16[(i - 1) % #v16 + 1]:Emit(1);
        local _ = i;
    end;

    task.delay(v17 + 0.5, function() -- Line: 121
        -- upvalues: Part (copy)
        Part:Destroy();
    end);
end;

local function fly(p19, p20, p21) -- Line: 171
    if not (p20 and p19.Part0) then
        return;
    end;

    local v22 = p20.velocity * p21 - Vector3.new(0, 20 * p21 * p21, 0);
    local v23 = p20.start.Position + v22;

    if p20.floor and v23.Y < p20.floor then
        v23 = Vector3.new(v23.X, p20.floor, v23.Z);
    end;

    local v24 = CFrame.fromAxisAngle(p20.axis, p20.flip * p21) * CFrame.fromAxisAngle(Vector3.new(0, 1, 0), p20.turn * p21);
    p19.Transform = (p19.Part0.CFrame * p19.C0):Inverse() * CFrame.new(v23) * v24 * p20.start.Rotation * p19.C1;
end;

local function knockOf(p25) -- Line: 138
    if p25 then
        local AssemblyLinearVelocity = p25.AssemblyLinearVelocity;
        local Vector3_new_ret = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z);

        if Vector3_new_ret.Magnitude > 2 then
            return Vector3_new_ret.Unit, Vector3_new_ret.Magnitude;
        end;

        local v26 = p25.CFrame.LookVector * Vector3.new(1, 0, 1);

        if v26.Magnitude > 0.1 then
            return v26.Unit, Vector3_new_ret.Magnitude;
        end;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v27 = not workspace_CurrentCamera and Vector3.new(0, 0, 0) or workspace_CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1);

    return v27.Magnitude <= 0.1 and Vector3.new(-0, -0, -1) or v27.Unit, 0;
end;

local function knockOff(p28, p29, p30, p31, p32, p33) -- Line: 155
    -- upvalues: u1 (copy)
    if not (p28 and (p28.Part0 and p28.Part1)) then
        return nil;
    end;

    local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
    local v34 = (math.random() * 2 - 1) * 12;
    local v35 = CFrame_fromAxisAngle(Vector3.new(0, 1, 0), (math.rad(v34))):VectorToWorldSpace(p29);

    return {
        start = p28.Part0.CFrame * p28.C0 * p28.Transform * p28.C1:Inverse(),
        velocity = v35 * math.clamp(p30, u1[1], u1[2]) + Vector3.new(0, p31, 0),
        axis = (Vector3.new(0, 1, 0)):Cross(v35).Unit,
        flip = p32 * (0.85 + math.random() * 0.3),
        turn = (math.random() * 2 - 1) * 1.5,
        floor = p33
    };
end;

local function hitFlash(p36) -- Line: 184
    -- upvalues: KartConfig (copy), Color3_new_ret (copy), TweenService (copy)
    local PresentHitFlash = KartConfig.PresentHitFlash;
    local Highlight = Instance.new("Highlight");
    Highlight.Name = "HitFlash";
    Highlight.FillColor = Color3_new_ret;
    Highlight.OutlineColor = Color3_new_ret;
    Highlight.FillTransparency = 0;
    Highlight.OutlineTransparency = 0;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Adornee = p36;
    Highlight.Parent = p36;
    TweenService:Create(Highlight, TweenInfo.new(PresentHitFlash.FadeOut, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, PresentHitFlash.Hold), {
        FillTransparency = 1,
        OutlineTransparency = 1
    }):Play();
    task.delay(PresentHitFlash.Hold + PresentHitFlash.FadeOut + 0.05, function() -- Line: 197
        -- upvalues: Highlight (copy)
        Highlight:Destroy();
    end);
end;

local function motorNamed(p37, p38) -- Line: 60
    for _, child in p37:GetChildren() do
        if child:IsA("Motor6D") and child.Name == p38 then
            return child;
        end;
    end;

    return nil;
end;

local u39 = 0;

local function kartRootOf(p40) -- Line: 126
    local Karts = workspace:FindFirstChild("Karts");

    if Karts and p40 then
        for _, child in Karts:GetChildren() do
            if child:GetAttribute("OwnerUserId") == p40 then
                return child:FindFirstChild("Root");
            end;
        end;
    end;

    return nil;
end;

local u41 = { 0.15, 0.6 };
local u42 = { 0.05, 0.5 };
local u43 = {};

for i = 1, 60 do
    local function at(p44, p45) -- Line: 236
        -- upvalues: i (copy)
        return Color3.fromHSV(((i - 1) / 60 + p44) % 1, p45, 1);
    end;

    local PresentAuraSpread = KartConfig.PresentAuraSpread;
    local PresentAuraSaturation = KartConfig.PresentAuraSaturation;
    table_create_ret[i] = {
        aura = ColorSequence.new({ ColorSequenceKeypoint.new(0, at(0, PresentAuraSaturation)), ColorSequenceKeypoint.new(0.5, at(PresentAuraSpread / 2, PresentAuraSaturation)), ColorSequenceKeypoint.new(1, at(PresentAuraSpread, PresentAuraSaturation)) }),
        light = Color3.fromHSV(((i - 1) / 60 + 0) % 1, KartConfig.PresentLightSaturation, 1),
        outline = Color3.fromHSV(((i - 1) / 60 + 0) % 1, KartConfig.PresentOutlineSaturation, 1)
    };
    local _ = i;
end;

local function popPresent(p46, p47, p48) -- Line: 269
    -- upvalues: refreshAura (copy), KartConfig (copy), knockOf (copy), knockOff (copy), hitFlash (copy), KartSfx (copy), Effects (copy), confettiAtCamera (copy), CameraShake (copy), ScreenFlash (copy)
    if not p46.drawn then
        p46.phase = "gone";
        p46.auraOn = false;
        refreshAura(p46);

        if p46.glow and p46.glowing ~= false then
            p46.glowing = false;
            p46.glow.Parent = nil;
        end;

        return;
    end;

    p46.phase = "popping";
    p46.started = os.clock();
    p46.flashEnd = KartConfig.PresentHitFlash.Hold + KartConfig.PresentHitFlash.FadeOut;
    local v49, v50 = knockOf(p47);
    p46.lidFlight = knockOff(p46.lid, v49, v50 * KartConfig.PresentKnockLid, KartConfig.PresentLidPop, 7);
    p46.boxFlight = knockOff(p46.box, v49, v50 * KartConfig.PresentKnockBox, 9, 4.5, p46.box and p46.box.Part1 and p46.groundY + p46.box.Part1.Size.Y / 2);
    p46.auraOn = false;
    refreshAura(p46);

    if p46.glow and p46.glowing ~= false then
        p46.glowing = false;
        p46.glow.Parent = nil;
    end;

    hitFlash(p46.model);
    KartSfx.play("PresentBurst", p46.center);
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v51 = not workspace_CurrentCamera and (1 / 0) or (workspace_CurrentCamera.CFrame.Position - p46.center).Magnitude;

    if v51 < 420 then
        local v52 = p46.center + Vector3.new(0, p46.lift + p46.height * 0.45, 0);
        local play = Effects.play;
        local groundY = p46.groundY;
        local Attribute = p46.model:GetAttribute("PoppedAt");
        local v53;

        if type(Attribute) == "number" then
            v53 = math.floor(Attribute * 1000) % 1073741823 + 1;
        else
            v53 = nil;
        end;

        play(v52, groundY, v53);

        if v51 < 70 then
            confettiAtCamera(v52, workspace_CurrentCamera);
        end;
    end;

    if p48 then
        CameraShake.add(KartConfig.PresentPopShake);
        ScreenFlash.flash(KartConfig.PresentPopFlash);
    end;
end;

local function returnPresent(p54) -- Line: 300
    -- upvalues: refreshAura (copy)
    p54.phase = p54.drawn and "returning" or "idle";
    p54.started = os.clock();
    p54.predictedAt = nil;

    for _, v in { p54.lid, p54.box } do
        v.Transform = CFrame.identity;
    end;

    p54.auraOn = true;
    refreshAura(p54);
end;

local function setDrawn(p55, p56) -- Line: 310
    p55.drawn = p56;

    if p56 then
        p55.fadeStart = os.clock();

        return;
    end;

    p55.fadeStart = nil;

    if p55.phase == "popping" then
        p55.phase = "gone";
    elseif p55.phase == "returning" then
        p55.phase = "idle";
    end;

    for _, v in p55.parts do
        v.LocalTransparencyModifier = 1;
    end;
end;

local function drivingThrough(p57, p58) -- Line: 325
    local Position = p58.Position;

    if Position.Y <= p57.hitBottom or Position.Y >= p57.hitTop then
        return false;
    end;

    return Vector3.new(Position.X - p57.center.X, 0, Position.Z - p57.center.Z).Magnitude <= p57.hitRadius;
end;

local math_rad_ret = math.rad(KartConfig.PresentWobble);

local function setup(u59) -- Line: 385
    -- upvalues: u43 (copy), motorNamed (copy), KartConfig (copy), u39 (ref), refreshAura (copy), popPresent (copy), kartRootOf (copy), LocalPlayer (copy), returnPresent (copy)
    if u43[u59] or not (u59:IsA("Model") and u59:IsDescendantOf(workspace)) then
        return;
    end;

    local v60 = u59:FindFirstChild("Master") or u59.PrimaryPart;

    if not (v60 and v60:IsA("BasePart")) then
        return;
    end;

    local BoundingBox, v61 = u59:GetBoundingBox();
    local u62 = {
        model = u59,
        master = v60,
        lid = motorNamed(v60, "Top"),
        box = motorNamed(v60, "Bottom"),
        center = BoundingBox.Position,
        fromCenter = CFrame.new(-BoundingBox.Position) * v60.CFrame,
        height = v61.Y,
        groundY = BoundingBox.Position.Y - v61.Y / 2,
        hitRadius = math.min(v61.X, v61.Z) / 2 * KartConfig.PresentHitSize,
        hitBottom = BoundingBox.Position.Y - v61.Y / 2 - 3,
        hitTop = BoundingBox.Position.Y + v61.Y / 2 + 3,
        predictedAt = nil,
        lift = 0,
        parts = {},
        lidParts = {},
        boxParts = {},
        phase = "idle",
        started = 0,
        spinOffset = math.random() * 360,
        timeOffset = math.random() * 100,
        hue = (BoundingBox.Position.X + BoundingBox.Position.Z) * KartConfig.PresentRainbowRipple % 1,
        emitters = {},
        lights = {},
        glow = nil,
        auraOn = true,
        auraShown = nil,
        glowing = nil,
        painted = nil,
        drawn = true,
        near = false,
        close = false,
        fadeStart = nil,
        due = 0
    };
    local v63 = {};

    if u62.lid and u62.lid.Part1 then
        v63[u62.lid.Part1] = true;

        for _, descendant in u62.lid.Part1:GetDescendants() do
            v63[descendant] = true;
        end;
    end;

    for _, descendant in u59:GetDescendants() do
        if descendant.Parent and (descendant.Parent.Name == "fx" and descendant.Parent:IsA("Attachment")) then
            if descendant:IsA("ParticleEmitter") then
                table.insert(u62.emitters, descendant);
            elseif descendant:IsA("Light") then
                table.insert(u62.lights, descendant);
            end;
        elseif descendant:IsA("Highlight") and descendant.Name == "Glow" then
            u62.glow = descendant;
        end;

        if descendant:IsA("BasePart") then
            table.insert(u62.parts, descendant);

            if v63[descendant] then
                table.insert(u62.lidParts, descendant);
            elseif descendant ~= v60 then
                table.insert(u62.boxParts, descendant);
            end;
        end;
    end;

    if not u62.glow then
        local Highlight = Instance.new("Highlight");
        Highlight.Name = "Glow";
        Highlight.FillTransparency = 1;
        Highlight.OutlineTransparency = 0;
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
        u62.glow = Highlight;
    end;

    u43[u59] = u62;
    u39 = 0;

    if u62.glow and u62.glowing ~= false then
        u62.glowing = false;
        u62.glow.Parent = nil;
    end;

    if u59:GetAttribute("PoppedAt") then
        u62.phase = "gone";

        for _, v in u62.parts do
            v.LocalTransparencyModifier = 1;
        end;

        u62.auraOn = false;
        refreshAura(u62);

        if u62.glow and u62.glowing ~= false then
            u62.glowing = false;
            u62.glow.Parent = nil;
        end;
    else
        refreshAura(u62);
    end;

    u59:GetAttributeChangedSignal("PoppedAt"):Connect(function() -- Line: 473
        -- upvalues: u43 (ref), u59 (copy), u62 (copy), popPresent (ref), kartRootOf (ref), LocalPlayer (ref), returnPresent (ref)
        if u43[u59] ~= u62 then
            return;
        end;

        if u59:GetAttribute("PoppedAt") then
            u62.predictedAt = nil;

            if u62.phase ~= "popping" and u62.phase ~= "gone" then
                local Attribute = u59:GetAttribute("PoppedBy");
                popPresent(u62, kartRootOf(Attribute), Attribute == LocalPlayer.UserId);
            end;
        else
            returnPresent(u62);
        end;
    end);
end;

CollectionService:GetInstanceAddedSignal("RaceItemPresent"):Connect(function(p64) -- Line: 489
    -- upvalues: setup (copy)
    task.defer(setup, p64);
end);
CollectionService:GetInstanceRemovedSignal("RaceItemPresent"):Connect(function(p65) -- Line: 492
    -- upvalues: u43 (copy)
    u43[p65] = nil;
end);

local function update(p66, p67) -- Line: 335
    -- upvalues: KartConfig (copy), u41 (copy), u42 (copy), math_rad_ret (copy), fly (copy)
    local v68 = p67 + p66.timeOffset;
    local v69 = KartConfig.PresentFloatHeight + KartConfig.PresentBobHeight * math.sin(v68 * 6.283185307179586 / KartConfig.PresentBobTime);
    local math_rad_ret2 = math.rad(p67 * KartConfig.PresentSpinSpeed + p66.spinOffset);
    local v70 = nil;

    if p66.phase == "popping" then
        local v71 = p67 - p66.started;
        local v72 = v71 - p66.flashEnd;
        local lidParts = p66.lidParts;
        local math_clamp_ret = math.clamp((v72 - u41[1]) / (u41[2] - u41[1]), 0, 1);

        for _, v in lidParts do
            v.LocalTransparencyModifier = math_clamp_ret;
        end;

        local boxParts = p66.boxParts;
        local math_clamp_ret2 = math.clamp((v72 - u42[1]) / (u42[2] - u42[1]), 0, 1);

        for _, v in boxParts do
            v.LocalTransparencyModifier = math_clamp_ret2;
        end;

        if math.max(u41[2], u42[2]) <= v72 then
            p66.phase = "gone";

            for _, v in p66.parts do
                v.LocalTransparencyModifier = 1;
            end;
        else
            v70 = v71;
        end;
    elseif p66.phase == "returning" then
        local math_clamp_ret = math.clamp((p67 - p66.started) / 0.55, 0, 1);
        local v73 = math_clamp_ret - 1;
        local v74 = v73 * v73 * (2.9 * v73 + 1.9) + 1;
        v69 = v69 + (v74 - 1) * 3.5;
        math_rad_ret2 = math_rad_ret2 + (1 - v74) * 3.141592653589793;
        local parts = p66.parts;
        local v75 = 1 - math.clamp(math_clamp_ret * 2.5, 0, 1);

        for _, v in parts do
            v.LocalTransparencyModifier = v75;
        end;

        if math_clamp_ret >= 1 then
            p66.phase = "idle";
            p66.fadeStart = nil;

            for _, v in p66.parts do
                v.LocalTransparencyModifier = 0;
            end;
        end;
    elseif p66.fadeStart then
        local math_min_ret = math.min((p67 - p66.fadeStart) / 0.3, 1);
        local v76 = 1 - math_min_ret;

        for _, v in p66.parts do
            v.LocalTransparencyModifier = v76;
        end;

        if math_min_ret >= 1 then
            p66.fadeStart = nil;
        end;
    end;

    p66.lift = v69;
    local center = p66.center;
    local v77 = CFrame.new(center.X, center.Y + v69, center.Z) * CFrame.Angles(0, math_rad_ret2, 0) * CFrame.Angles(math_rad_ret * math.sin(v68 * 0.83), 0, math_rad_ret * 0.8 * math.sin(v68 * 0.61 + 1.7)) * p66.fromCenter;

    if not v70 then
        return v77;
    end;

    p66.master.CFrame = v77;
    fly(p66.lid, p66.lidFlight, v70);
    fly(p66.box, p66.boxFlight, v70);

    return nil;
end;

local function paint(p78, p79) -- Line: 251
    -- upvalues: KartConfig (copy), table_create_ret (copy)
    local v80 = math.floor((p79 / KartConfig.PresentRainbowTime + p78.hue) * 60) % 60 + 1;

    if p78.painted == v80 then
        return;
    end;

    p78.painted = v80;
    local v81 = table_create_ret[v80];

    for _, v in p78.emitters do
        v.Color = v81.aura;
    end;

    for _, v in p78.lights do
        v.Color = v81.light;
    end;

    if p78.glow then
        p78.glow.OutlineColor = v81.outline;
    end;
end;

for _, v in CollectionService:GetTagged("RaceItemPresent") do
    task.defer(setup, v);
end;

local u82 = nil;
local u83 = nil;

local function myKartRoot() -- Line: 500
    -- upvalues: u82 (ref), u83 (ref), LocalPlayer (copy)
    if not (u82 and (u82.Parent == u83 and u83.Parent == workspace)) then
        local Karts = workspace:FindFirstChild("Karts");
        u82 = nil;
        u83 = Karts;

        if u83 then
            for _, child in u83:GetChildren() do
                if child:GetAttribute("OwnerUserId") == LocalPlayer.UserId then
                    u82 = child;
                    break;
                end;
            end;
        end;
    end;

    local v84 = u82 and u82:FindFirstChild("Root");

    return v84;
end;

local function lookRound(p85) -- Line: 515
    -- upvalues: u43 (copy), refreshAura (copy)
    for i, v in u43 do
        if i.Parent and v.master.Parent then
            local Magnitude = (v.center - p85).Magnitude;
            local v86 = Magnitude < (v.drawn and 400 or 380);
            local v87;

            if v86 == v.drawn then
                v87 = v;
            else
                v.drawn = v86;

                if v86 then
                    v.fadeStart = os.clock();
                    v87 = v;
                else
                    v.fadeStart = nil;

                    if v.phase == "popping" then
                        v.phase = "gone";
                    elseif v.phase == "returning" then
                        v.phase = "idle";
                    end;

                    v87 = v;

                    for _, v2 in v.parts do
                        v2.LocalTransparencyModifier = 1;
                    end;
                end;
            end;

            v87.near = Magnitude < 240;
            v87.close = Magnitude < 110;
            refreshAura(v87);

            if not (v87.near or (not v87.glow or v87.glowing == false)) then
                v87.glowing = false;
                v87.glow.Parent = nil;
            end;
        else
            u43[i] = nil;
        end;
    end;
end;

local u88 = {};
local u89 = {};
RunService.RenderStepped:Connect(function() -- Line: 536
    -- upvalues: u39 (ref), lookRound (copy), myKartRoot (copy), CollectionService (copy), u43 (copy), returnPresent (copy), popPresent (copy), update (copy), u88 (copy), u89 (copy), paint (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    local os_clock_ret = os.clock();
    local CFrame2 = workspace_CurrentCamera.CFrame;
    local Position = CFrame2.Position;
    local LookVector = CFrame2.LookVector;

    if u39 <= os_clock_ret then
        u39 = os_clock_ret + 0.15;
        lookRound(Position);
    end;

    local v90 = myKartRoot();

    if v90 and CollectionService:HasTag(v90.Parent, "SledWrecked") then
        v90 = nil;
    end;

    for _, v in u43 do
        if v.predictedAt and os_clock_ret - v.predictedAt > 1.5 then
            returnPresent(v);
        end;

        if v.drawn and v.phase ~= "gone" then
            if v.close and (v.phase == "idle" and v90) then
                local Position2 = v90.Position;
                local v91;

                if Position2.Y <= v.hitBottom or Position2.Y >= v.hitTop then
                    v91 = false;
                else
                    v91 = Vector3.new(Position2.X - v.center.X, 0, Position2.Z - v.center.Z).Magnitude <= v.hitRadius;
                end;

                if v91 then
                    v.predictedAt = os_clock_ret;
                    popPresent(v, v90, true);
                end;
            end;

            local v92 = v.center - Position;
            local v93 = v92:Dot(LookVector) > v92.Magnitude * 0.35 - 14;

            if v.phase ~= "idle" or v93 and (v.close or v.due <= os_clock_ret) then
                v.due = os_clock_ret + 0.05;
                local v94 = update(v, os_clock_ret);

                if v94 then
                    table.insert(u88, v.master);
                    table.insert(u89, v94);
                end;
            end;

            if v.near then
                if v93 and v.auraOn then
                    paint(v, os_clock_ret);
                end;

                if v93 then
                    v93 = v.auraOn;
                end;

                if v.glow and v.glowing ~= v93 then
                    v.glowing = v93;
                    local v95;

                    if v93 then
                        v95 = v.model;
                    else
                        v95 = nil;
                    end;

                    v.glow.Parent = v95;
                end;
            end;
        end;
    end;

    if #u88 > 0 then
        workspace:BulkMoveTo(u88, u89, Enum.BulkMoveMode.FireCFrameChanged);
        table.clear(u88);
        table.clear(u89);
    end;
end);
local u96 = {};

local function useWhenReady(p97) -- Line: 589
    -- upvalues: LocalPlayer (copy), ItemUse (copy)
    local v98 = os.clock() + 1;

    while os.clock() < v98 do
        if p97.Parent ~= LocalPlayer.Character then
            return;
        end;

        if ItemUse.use(p97) ~= false then
            return;
        end;

        task.wait();
    end;
end;

local function onCharacterChild(u99) -- Line: 602
    -- upvalues: u96 (copy), useWhenReady (copy), ItemCatalog (copy)
    if not (u99:IsA("Tool") and u99:GetAttribute("FromPresent")) then
        return;
    end;

    if u96[u99] then
        local v100 = ItemCatalog.byId[u99:GetAttribute("ItemId")];

        if v100 and v100.throw then
            task.defer(useWhenReady, u99);
        end;

        return;
    end;

    u96[u99] = true;
    u99.AncestryChanged:Connect(function() -- Line: 608
        -- upvalues: u99 (copy), u96 (ref)
        if not u99:IsDescendantOf(game) then
            u96[u99] = nil;
        end;
    end);
    task.defer(useWhenReady, u99);
end;

LocalPlayer.CharacterAdded:Connect(function(p101) -- Line: 622, Name: watchCharacter
    -- upvalues: onCharacterChild (copy)
    p101.ChildAdded:Connect(onCharacterChild);

    for _, child in p101:GetChildren() do
        onCharacterChild(child);
    end;
end);

if LocalPlayer.Character then
    local Character = LocalPlayer.Character;
    Character.ChildAdded:Connect(onCharacterChild);

    for _, child in Character:GetChildren() do
        onCharacterChild(child);
    end;
end;