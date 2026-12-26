-- LocalScript: InkPotionClient
-- Path: ReplicatedStorage/RaceGame/Client/InkPotionClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local CollectionService = game:GetService("CollectionService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local ContentProvider = game:GetService("ContentProvider");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local Controls = require(KartShared:WaitForChild("Controls"));
local InkPotion = require(KartShared:WaitForChild("InkPotion"));
local InkSplat = require(KartShared:WaitForChild("InkSplat"));
local CameraShake = require(KartShared:WaitForChild("CameraShake"));
local VfxPlayer = require(KartShared:WaitForChild("VfxPlayer"));
local EffectBudget = require(KartShared:WaitForChild("EffectBudget"));
local PotionPuddle = require(KartShared:WaitForChild("PotionPuddle"));
local PotionAim = require(KartShared:WaitForChild("PotionAim"));
local IceSmash = require(KartShared:WaitForChild("IceSmash"));
local RiderAnims = require(KartShared:WaitForChild("RiderAnims"));
local ItemUse = require(KartShared:WaitForChild("ItemUse"));
local Targeting = require(KartShared:WaitForChild("Targeting"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local InkThrowEvent = KartShared:WaitForChild("InkThrowEvent");
local ShieldEvent = KartShared:WaitForChild("ShieldEvent");
local InkAssets = RaceGame:WaitForChild("InkAssets");
local IceAssets = RaceGame:WaitForChild("IceAssets");
local Sounds = InkAssets:WaitForChild("Sounds");
local LocalPlayer = Players.LocalPlayer;
local Karts = workspace:WaitForChild("Karts");
local ButtonX = Enum.KeyCode.ButtonX;
local u1 = {
    Amplitude = 0.8,
    Frequency = 0.06,
    FadeIn = 0.01,
    FadeOut = 0.3
};
local u2 = {
    Ink = {
        thrown = InkAssets:WaitForChild("ThrownPotion"),
        trail = InkAssets:WaitForChild("ThrowTrail"),
        landEffects = { "1116", "1286" },
        landScale = KartConfig.InkLandScale,
        reach = KartConfig.InkPoolHitRadius,
        breakSounds = { "InkPotionLand" },
        bits = {
            count = 8,
            transparency = 0.3,
            scale = 1,
            color = Color3.fromRGB(205, 220, 235),
            material = Enum.Material.Glass
        }
    },
    Ice = {
        thrown = IceAssets:WaitForChild("ThrownPotion"),
        trail = IceAssets:WaitForChild("ThrowTrail"),
        landEffects = { "2142" },
        landScale = KartConfig.IceSpikeHeight / 70,
        reach = KartConfig.IceHitRadius,
        breakSounds = {},
        bits = {
            count = 16,
            transparency = 0.1,
            scale = 1.8,
            color = Color3.fromRGB(190, 235, 255),
            material = Enum.Material.SmoothPlastic
        }
    }
};
local Folder = Instance.new("Folder");
Folder.Name = "InkEffects";
Folder.Parent = workspace;
local u3 = PotionAim.new(Folder);

local function random(p4, p5) -- Line: 68
    return p4 + math.random() * (p5 - p4);
end;

local function randomUnit() -- Line: 72
    local v6;

    repeat
        local v7 = -1 + math.random() * 2;
        local v8 = -1 + math.random() * 2;
        local v9 = -1 + math.random() * 2;
        v6 = Vector3.new(v7, v8, v9);
    until v6.Magnitude > 0.05 and v6.Magnitude <= 1;

    return v6.Unit;
end;

local function kartOf(p10) -- Line: 80
    -- upvalues: Karts (copy)
    for _, child in Karts:GetChildren() do
        if child:GetAttribute("OwnerUserId") == p10 then
            return child;
        end;
    end;

    return nil;
end;

local u11 = nil;

local function myKart() -- Line: 90
    -- upvalues: u11 (ref), Karts (copy), kartOf (copy), LocalPlayer (copy)
    if not u11 or u11.Parent ~= Karts then
        u11 = kartOf(LocalPlayer.UserId);
    end;

    return u11;
end;

task.spawn(function() -- Line: 97
    -- upvalues: ContentProvider (copy), Sounds (copy)
    ContentProvider:PreloadAsync(Sounds:GetChildren());
end);

local function effectPart() -- Line: 101
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;

    return Part;
end;

local function fadeAway(u12, p13, u14) -- Line: 111
    -- upvalues: TweenService (copy)
    task.delay(p13, function() -- Line: 112
        -- upvalues: u12 (copy), u14 (copy), TweenService (ref)
        if not u12.Parent then
            return;
        end;

        TweenService:Create(u12, TweenInfo.new(u14, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Transparency = 1,
            Size = u12.Size * 0.3
        }):Play();
        task.delay(u14 + 0.05, function() -- Line: 118
            -- upvalues: u12 (ref)
            u12:Destroy();
        end);
    end);
end;

local u15 = {};

local function addBit(p16, p17, p18) -- Line: 127
    -- upvalues: u15 (copy), randomUnit (copy)
    local v19 = {
        bounces = 0,
        part = p16,
        velocity = p17,
        spinAxis = randomUnit(),
        spinSpeed = 6 + math.random() * 10,
        params = p18,
        born = os.clock()
    };
    table.insert(u15, v19);
end;

local function stepBits(p20) -- Line: 139
    -- upvalues: KartConfig (copy), u15 (copy), InkPotion (copy), TweenService (copy)
    local Vector3_new_ret = Vector3.new(0, -KartConfig.InkPotionGravity, 0);

    for i = #u15, 1, -1 do
        local v21 = u15[i];
        local part = v21.part;
        local v22;

        if part.Parent then
            if os.clock() - v21.born > 6 then
                table.remove(u15, i);
                part:Destroy();
                v22 = i;
            else
                v21.velocity = v21.velocity + Vector3_new_ret * p20;
                local v23 = v21.velocity * p20;
                local v24 = workspace:Raycast(part.Position, v23, v21.params);

                if v24 then
                    v21.bounces = v21.bounces + 1;
                    local Normal = v24.Normal;

                    if v21.bounces >= 2 or v21.velocity.Magnitude < 12 then
                        table.remove(u15, i);
                        part.CFrame = InkPotion.surfaceCFrame(v24.Position + Normal * part.Size.X / 2, Normal) * CFrame.Angles(0, 0 + math.random() * 6.283185307179586, 1.5707963267948966);
                        local v25 = 0.4 + math.random() * 0.5;
                        local u26 = 0.5;
                        task.delay(v25, function() -- Line: 112
                            -- upvalues: part (copy), u26 (copy), TweenService (ref)
                            if not part.Parent then
                                return;
                            end;

                            TweenService:Create(part, TweenInfo.new(u26, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                Transparency = 1,
                                Size = part.Size * 0.3
                            }):Play();
                            task.delay(u26 + 0.05, function() -- Line: 118
                                -- upvalues: part (ref)
                                part:Destroy();
                            end);
                        end);
                        v22 = i;
                    else
                        local velocity = v21.velocity;
                        v21.velocity = (velocity - 2 * velocity:Dot(Normal) * Normal) * 0.35;
                        v21.spinSpeed = v21.spinSpeed * 0.5;
                        part.Position = v24.Position + Normal * 0.1;
                        v22 = i;
                    end;
                else
                    part.CFrame = (part.CFrame + v23) * CFrame.fromAxisAngle(v21.spinAxis, v21.spinSpeed * p20);
                    v22 = i;
                end;
            end;
        else
            table.remove(u15, i);
            v22 = i;
        end;
    end;
end;

local function smash(p27, p28, p29, p30, p31) -- Line: 177
    -- upvalues: IceSmash (copy), InkPotion (copy), VfxPlayer (copy), KartSfx (copy), KartConfig (copy), u1 (copy), CameraShake (copy), EffectBudget (copy), randomUnit (copy), Folder (copy), addBit (copy)
    local position = p27.position;
    local normal = p27.normal;

    if p29 == "Ice" and (p27.poolCFrame and p30) then
        IceSmash:Fire(p27.poolCFrame, p30, p31);
    end;

    local u32 = InkPotion.surfaceCFrame(position, normal);

    for _, v in p28.landEffects do
        VfxPlayer.playAt(v, u32, p28.landScale);
    end;

    for _, v in p28.breakSounds do
        KartSfx.play(v, position);
    end;

    local v33;

    if p29 == "Ink" then
        v33 = KartConfig.InkLandShake;
    else
        v33 = u1;
    end;

    local table_clone_ret = table.clone(v33);
    table_clone_ret.Position = position;
    CameraShake.add(table_clone_ret);

    if not EffectBudget.near(position, KartConfig.EffectRange) then
        return;
    end;

    local v34 = InkPotion.solidParams();
    local CFrame_new_ret = CFrame.new(position + normal * 0.4);
    local bits = p28.bits;

    local function outward(p35, p36, p37, p38) -- Line: 199
        -- upvalues: u32 (copy), normal (copy)
        local v39 = 0 + math.random() * 6.283185307179586;
        local math_cos_ret = math.cos(v39);
        local math_sin_ret = math.sin(v39);

        return u32:VectorToWorldSpace((Vector3.new(math_cos_ret, 0, math_sin_ret))) * (p35 + math.random() * (p36 - p35)) + normal * (p37 + math.random() * (p38 - p37));
    end;

    for i = 1, bits.count do
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Name = "Bit";
        local v40 = 0.06 * bits.scale;
        local v41 = (0.2 + math.random() * 0.2) * bits.scale;
        local v42 = (0.12 + math.random() * 0.16000000000000003) * bits.scale;
        Part.Size = Vector3.new(v40, v41, v42);
        Part.Color = bits.color;
        Part.Material = bits.material;
        Part.Transparency = bits.transparency;
        Part.CFrame = CFrame_new_ret * CFrame.fromAxisAngle(randomUnit(), 0 + math.random() * 6.283185307179586);
        Part.Parent = Folder;
        addBit(Part, outward(10, 26, 10, 22), v34);
        local _ = i;
    end;
end;

local function launch(u43, u44, u45, p46, u47, u48) -- Line: 219
    -- upvalues: u2 (copy), InkPotion (copy), smash (copy), randomUnit (copy), KartConfig (copy), Folder (copy), kartOf (copy), KartSfx (copy), RunService (copy)
    local u49 = u2[u47] or u2.Ink;
    local u50 = InkPotion.findLanding(u43, u44);
    local u51;

    if u50 then
        u51 = u50.time;
    else
        u51 = InkPotion.MAX_FLIGHT_TIME;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();

    if u51 <= ServerTimeNow - u45 then
        if u50 then
            smash(u50, u49, u47, u48, u45 + u51);
        end;

        return;
    end;

    local u52 = u49.thrown:Clone();
    local PrimaryPart = u52.PrimaryPart;
    local u53 = randomUnit();
    local math_rad_ret = math.rad(KartConfig.InkPotionSpin);
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Name = "TrailCarrier";
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    Part.Parent = u52;
    local v54 = u49.trail:GetAttribute("Width") or 0.5;
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, v54 / 2, 0);
    Attachment.Parent = Part;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, -v54 / 2, 0);
    Attachment2.Parent = Part;
    local u55 = u49.trail:Clone();
    u55.Attachment0 = Attachment;
    u55.Attachment1 = Attachment2;
    u55.Parent = Part;
    local Vector3_new_ret = Vector3.new(u44.X, 0, u44.Z);
    local u56;

    if Vector3_new_ret.Magnitude > 0.01 then
        u56 = CFrame.lookAt(Vector3.new(0, 0, 0), Vector3_new_ret);
    else
        u56 = CFrame.identity;
    end;

    local function place(p57) -- Line: 255
        -- upvalues: InkPotion (ref), u43 (copy), u44 (copy), PrimaryPart (copy), u53 (copy), math_rad_ret (copy), Part (copy), u56 (copy)
        local v58 = InkPotion.positionAt(u43, u44, p57);
        PrimaryPart.CFrame = CFrame.new(v58) * CFrame.fromAxisAngle(u53, p57 * math_rad_ret);
        Part.CFrame = CFrame.new(v58) * u56;
    end;

    place((math.max(ServerTimeNow - u45, 0)));
    u52.Parent = Folder;

    if ServerTimeNow - u45 < 0.5 then
        local v59 = kartOf(p46);
        local v60 = v59 and v59:FindFirstChild("Root");
        KartSfx.play("PotionRelease", v60 or u43);
    end;

    local u61 = nil;
    u61 = RunService.RenderStepped:Connect(function() -- Line: 270
        -- upvalues: u45 (copy), u51 (copy), place (copy), u61 (ref), Part (copy), Folder (ref), u55 (copy), u52 (copy), u50 (copy), smash (ref), u49 (copy), u47 (copy), u48 (copy)
        local v62 = workspace:GetServerTimeNow() - u45;

        if v62 < u51 then
            place((math.max(v62, 0)));

            return;
        end;

        u61:Disconnect();
        Part.Parent = Folder;
        task.delay(u55.Lifetime + 0.1, function() -- Line: 279
            -- upvalues: Part (ref)
            Part:Destroy();
        end);
        u52:Destroy();

        if u50 then
            smash(u50, u49, u47, u48, u45 + u51);
        end;
    end);
end;

InkThrowEvent.OnClientEvent:Connect(function(p63, p64, p65, p66, p67, p68) -- Line: 289
    -- upvalues: LocalPlayer (copy), launch (copy)
    if p63 ~= LocalPlayer.UserId then
        launch(p64, p65, p66, p63, p67, p68);
    end;
end);
local u69 = {};
local u70 = {};
local u71 = nil;
local u72 = nil;

local function lookDirection(p73) -- Line: 304
    local v74 = workspace.CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1);

    if v74.Magnitude < 0.01 then
        v74 = p73.CFrame.LookVector * Vector3.new(1, 0, 1);
    end;

    return v74.Magnitude <= 0.01 and Vector3.new(0, 0, -1) or v74.Unit;
end;

local function lookReach() -- Line: 312
    -- upvalues: KartConfig (copy), RiderAnims (copy)
    local PotionLook = KartConfig.PotionLook;
    local PotionReach = KartConfig.PotionReach;

    return PotionReach.Near + (PotionReach.Far - PotionReach.Near) * math.clamp((PotionLook.Down - RiderAnims.lookPitch) / (PotionLook.Down - PotionLook.Up), 0, 1);
end;

local function throwFrom(p75, p76) -- Line: 319
    -- upvalues: InkPotion (copy), KartConfig (copy), RiderAnims (copy)
    local v77 = p75:FindFirstChild("PotionHandle") or p75:FindFirstChild("Handle");
    local v78 = p76.Position + Vector3.new(0, 4, 0);
    local v79;

    if v77 and v77:IsA("BasePart") then
        v79 = v77.Position;
    else
        v79 = v78;
    end;

    local v80 = workspace.CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1);

    if v80.Magnitude < 0.01 then
        v80 = p76.CFrame.LookVector * Vector3.new(1, 0, 1);
    end;

    local PotionLook = KartConfig.PotionLook;
    local PotionReach = KartConfig.PotionReach;
    local v81, v82 = InkPotion.throwVelocity(v78, v80.Magnitude <= 0.01 and Vector3.new(0, 0, -1) or v80.Unit, PotionReach.Near + (PotionReach.Far - PotionReach.Near) * math.clamp((PotionLook.Down - RiderAnims.lookPitch) / (PotionLook.Down - PotionLook.Up), 0, 1));
    local v83 = v81 + (v78 - v79) / math.max(not v82 and 1 or v82.time, 0.4);

    return v79, v83, InkPotion.findLanding(v79, v83);
end;

local function canThrow(p84) -- Line: 328
    -- upvalues: u69 (copy), LocalPlayer (copy), u11 (ref), Karts (copy), kartOf (copy), CollectionService (copy)
    if u69[p84] or (p84.Parent == nil or p84.Parent ~= LocalPlayer.Character) then
        return nil;
    end;

    if not u11 or u11.Parent ~= Karts then
        u11 = kartOf(LocalPlayer.UserId);
    end;

    local v85 = u11;
    local v86;

    if v85 then
        v86 = v85:FindFirstChild("Root");
    else
        v86 = v85;
    end;

    local Parent = p84.Parent;
    local v87 = Parent:FindFirstChildOfClass("Humanoid");

    if v86 and not (v85:GetAttribute("Boulder") or (CollectionService:HasTag(v85, "SledWrecked") or (Parent:GetAttribute("IceFrozen") or (Parent:FindFirstChild("Ragdoll") or not (v87 and (v87.Health > 0 and (v87.SeatPart and v87.SeatPart.Parent == v85))))))) then
        return v86;
    end;

    return nil;
end;

local u88 = nil;

local function unthrow(p89) -- Line: 346
    -- upvalues: u69 (copy)
    if not u69[p89] then
        return;
    end;

    u69[p89] = nil;

    for _, descendant in p89:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = 0;
        end;
    end;
end;

local function throw(u90) -- Line: 358
    -- upvalues: canThrow (copy), throwFrom (copy), u69 (copy), CameraShake (copy), KartConfig (copy), InkThrowEvent (copy), launch (copy), LocalPlayer (copy), unthrow (copy), u88 (ref)
    local v91 = canThrow(u90);

    if not v91 then
        return;
    end;

    local v92, v93 = throwFrom(u90, v91);
    local Attribute = u90:GetAttribute("Potion");
    local ServerTimeNow = workspace:GetServerTimeNow();
    u69[u90] = true;

    for _, descendant in u90:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = 1;
        end;
    end;

    local math_random_ret = math.random(1, 1073741824);
    CameraShake.add(KartConfig.PotionThrowShake);
    InkThrowEvent:FireServer(v92, v93, ServerTimeNow, math_random_ret);
    launch(v92, v93, ServerTimeNow, LocalPlayer.UserId, Attribute, math_random_ret);
    task.delay(1.5, function() -- Line: 378
        -- upvalues: u69 (ref), u90 (copy), unthrow (ref), LocalPlayer (ref), u88 (ref)
        if u69[u90] and u90:IsDescendantOf(game) then
            unthrow(u90);

            if u90.Parent == LocalPlayer.Character and u90:GetAttribute("FromPresent") then
                u88(u90, "held");
            end;
        end;
    end);
end;

local u94 = false;
local u95 = false;
local u96 = nil;
local u97 = false;
local u98 = 0;
local u99 = nil;

local function lookWithMouse(p100) -- Line: 397
    -- upvalues: u97 (ref), u98 (ref), RiderAnims (copy), UserInputService (copy)
    if p100 then
        if not u97 then
            u98 = os.clock() + 0.1;
            RiderAnims.potionDrag = Vector2.zero;
        end;

        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
        UserInputService.MouseIconEnabled = false;
    elseif u97 then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
        UserInputService.MouseIconEnabled = true;
    end;

    u97 = p100;
end;

local function isSteering(p101) -- Line: 413
    -- upvalues: LocalPlayer (copy)
    local TouchGui = LocalPlayer.PlayerGui:FindFirstChild("TouchGui");

    if TouchGui then
        TouchGui = TouchGui:FindFirstChild("TouchControlFrame");
    end;

    if TouchGui then
        TouchGui = TouchGui:FindFirstChild("DynamicThumbstickFrame");
    end;

    if not (TouchGui and TouchGui.Visible) then
        return false;
    end;

    local AbsolutePosition = TouchGui.AbsolutePosition;
    local v102 = TouchGui.AbsolutePosition + TouchGui.AbsoluteSize;
    local v103;

    if p101.X >= AbsolutePosition.X and (p101.Y >= AbsolutePosition.Y and p101.X <= v102.X) then
        v103 = p101.Y <= v102.Y;
    else
        v103 = false;
    end;

    return v103;
end;

UserInputService.InputBegan:Connect(function(p104, p105) -- Line: 424
    -- upvalues: u95 (ref), u96 (ref), isSteering (copy)
    if p104.UserInputType == Enum.UserInputType.Touch and (u95 and not (p105 or (u96 or isSteering(p104.Position)))) then
        u96 = p104;
    end;
end);
UserInputService.InputEnded:Connect(function(p106) -- Line: 429
    -- upvalues: u96 (ref)
    if p106 == u96 then
        u96 = nil;
    end;
end);
UserInputService.InputChanged:Connect(function(p107) -- Line: 435
    -- upvalues: u96 (ref), RiderAnims (copy), u99 (ref), u97 (ref), u98 (ref)
    if p107 == u96 then
        local v108 = RiderAnims;
        v108.potionDrag = v108.potionDrag + Vector2.new(p107.Delta.X, p107.Delta.Y) * 2;

        return;
    end;

    if p107.UserInputType ~= Enum.UserInputType.MouseMovement then
        return;
    end;

    local Vector2_new_ret = Vector2.new(p107.Position.X, p107.Position.Y);
    local v109 = u99;
    u99 = Vector2_new_ret;

    if not u97 or os.clock() < u98 then
        return;
    end;

    local Vector2_new_ret2 = Vector2.new(p107.Delta.X, p107.Delta.Y);

    if Vector2_new_ret2.Magnitude < 0.01 and v109 then
        Vector2_new_ret2 = Vector2_new_ret - v109;
    end;

    local v110 = RiderAnims;
    v110.potionDrag = v110.potionDrag + Vector2_new_ret2;
end);

u88 = function(p111, p112) -- Line: 455, Name: startAim
    -- upvalues: u71 (ref), RiderAnims (copy), canThrow (copy), u94 (ref), UserInputService (copy), Controls (copy), u95 (ref), u11 (ref), Karts (copy), kartOf (copy), LocalPlayer (copy), KartSfx (copy)
    if u71 or (RiderAnims.throwPending() or not canThrow(p111)) then
        return;
    end;

    if not RiderAnims.throwBegin() then
        return;
    end;

    u71 = {
        tool = p111,
        source = p112,
        kind = p111:GetAttribute("Potion")
    };
    local v113;

    if p112 == "tool" and string.find(UserInputService:GetLastInputType().Name, "Mouse") ~= nil then
        v113 = true;
    elseif p112 == "held" then
        v113 = Controls.scheme() == "Keyboard";
    else
        v113 = false;
    end;

    u94 = v113;
    local v114;

    if p112 == "held" then
        v114 = Controls.scheme() == "Touch";
    else
        v114 = false;
    end;

    u95 = v114;

    if not u11 or u11.Parent ~= Karts then
        u11 = kartOf(LocalPlayer.UserId);
    end;

    local v115 = u11;

    if v115 then
        v115 = v115:FindFirstChild("Root");
    end;

    if v115 then
        KartSfx.play("PotionHoldStart", v115);
    end;
end;

local function releaseAim(p116) -- Line: 473
    -- upvalues: u71 (ref), u72 (ref), RiderAnims (copy), throw (copy)
    if not u71 or u71.source ~= p116 then
        return;
    end;

    local tool = u71.tool;
    u71 = nil;
    u72 = tool;
    RiderAnims.throwRelease(function() -- Line: 479
        -- upvalues: throw (ref), tool (copy)
        throw(tool);
    end);
end;

local function throwHeld() -- Line: 484
    -- upvalues: u71 (ref), u72 (ref), RiderAnims (copy), throw (copy)
    if u71 then
        if u71.source ~= "held" then
            return;
        end;

        local tool = u71.tool;
        u71 = nil;
        u72 = tool;
        RiderAnims.throwRelease(function() -- Line: 479
            -- upvalues: throw (ref), tool (copy)
            throw(tool);
        end);
    end;
end;

local function hookTool(u117) -- Line: 488
    -- upvalues: u2 (copy), u70 (copy), unthrow (copy), u71 (ref), LocalPlayer (copy), u88 (ref), Controls (copy), u72 (ref), RiderAnims (copy), throw (copy), u11 (ref), Karts (copy), kartOf (copy), u69 (copy)
    if not (u117:IsA("Tool") and (u2[u117:GetAttribute("Potion")] and not u70[u117])) then
        return;
    end;

    u70[u117] = true;

    local function resume() -- Line: 494
        -- upvalues: u117 (copy), unthrow (ref), u71 (ref), LocalPlayer (ref), u88 (ref)
        local Attribute = u117:GetAttribute("PotionRecovery");

        if not Attribute then
            return;
        end;

        unthrow(u117);
        local v118 = os.clock() + 3;

        while not (u71 or (not u117:IsDescendantOf(game) or u117:GetAttribute("PotionRecovery") ~= Attribute)) do
            if u117.Parent == LocalPlayer.Character then
                u88(u117, "held");

                if u71 then
                    return;
                end;
            end;

            task.wait();

            if v118 < os.clock() then
                return;
            end;
        end;
    end;

    u117:GetAttributeChangedSignal("PotionRecovery"):Connect(resume);

    if u117:GetAttribute("PotionRecovery") then
        task.defer(resume);
    end;

    u117.Activated:Connect(function() -- Line: 518
        -- upvalues: Controls (ref), u71 (ref), u117 (copy), u72 (ref), RiderAnims (ref), throw (ref), u88 (ref)
        if Controls.onPad() then
            return;
        end;

        if u71 and (u71.tool == u117 and u71.source == "held") then
            if Controls.scheme() ~= "Touch" and u71 then
                if u71.source ~= "held" then
                    return;
                end;

                local tool = u71.tool;
                u71 = nil;
                u72 = tool;
                RiderAnims.throwRelease(function() -- Line: 479
                    -- upvalues: throw (ref), tool (copy)
                    throw(tool);
                end);
            end;

            return;
        end;

        u88(u117, "tool");
    end);
    u117.Deactivated:Connect(function() -- Line: 531
        -- upvalues: u71 (ref), u72 (ref), RiderAnims (ref), throw (ref)
        if u71 then
            if u71.source ~= "tool" then
                return;
            end;

            local tool = u71.tool;
            u71 = nil;
            u72 = tool;
            RiderAnims.throwRelease(function() -- Line: 479
                -- upvalues: throw (ref), tool (copy)
                throw(tool);
            end);
        end;
    end);
    u117.Unequipped:Connect(function() -- Line: 534
        -- upvalues: u71 (ref), u117 (copy), RiderAnims (ref)
        if u71 and u71.tool == u117 then
            u71 = nil;
            RiderAnims.throwCancel();
        end;
    end);
    u117.Equipped:Connect(function() -- Line: 540
        -- upvalues: u11 (ref), Karts (ref), kartOf (ref), LocalPlayer (ref)
        if not u11 or u11.Parent ~= Karts then
            u11 = kartOf(LocalPlayer.UserId);
        end;

        local v119 = u11;

        if v119 and v119:GetAttribute("Boulder") then
            task.defer(function() -- Line: 543
                -- upvalues: LocalPlayer (ref)
                local v120 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");

                if v120 then
                    v120:UnequipTools();
                end;
            end);
        end;
    end);
    u117.AncestryChanged:Connect(function() -- Line: 551
        -- upvalues: u117 (copy), u70 (ref), u69 (ref)
        if not u117:IsDescendantOf(game) then
            u70[u117] = nil;
            u69[u117] = nil;
        end;
    end);
end;

UserInputService.InputBegan:Connect(function(p121) -- Line: 559
    -- upvalues: ButtonX (copy), UserInputService (copy), LocalPlayer (copy), u2 (copy), u88 (ref)
    if p121.KeyCode ~= ButtonX or UserInputService:GetFocusedTextBox() then
        return;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Tool");
    end;

    if Character and u2[Character:GetAttribute("Potion")] then
        u88(Character, "gamepad");
    end;
end);
UserInputService.InputEnded:Connect(function(p122) -- Line: 569
    -- upvalues: ButtonX (copy), u71 (ref), u72 (ref), RiderAnims (copy), throw (copy)
    if p122.KeyCode == ButtonX and u71 then
        if u71.source ~= "gamepad" then
            return;
        end;

        local tool = u71.tool;
        u71 = nil;
        u72 = tool;
        RiderAnims.throwRelease(function() -- Line: 479
            -- upvalues: throw (ref), tool (copy)
            throw(tool);
        end);
    end;
end);
LocalPlayer.DescendantAdded:Connect(hookTool);

for _, descendant in LocalPlayer:GetDescendants() do
    hookTool(descendant);
end;

LocalPlayer.CharacterAdded:Connect(function(p123) -- Line: 579, Name: watchCharacter
    -- upvalues: hookTool (copy)
    p123.ChildAdded:Connect(hookTool);

    for _, child in p123:GetChildren() do
        hookTool(child);
    end;
end);

if LocalPlayer.Character then
    local Character = LocalPlayer.Character;
    Character.ChildAdded:Connect(hookTool);

    for _, child in Character:GetChildren() do
        hookTool(child);
    end;
end;

function ItemUse.handlers.Potion(p124) -- Line: 590
    -- upvalues: u71 (ref), u88 (ref)
    if u71 and u71.tool == p124 then
        return true;
    end;

    u88(p124, "held");
    local v125;

    if u71 == nil then
        v125 = false;
    else
        v125 = u71.tool == p124;
    end;

    return v125;
end;

RunService:BindToRenderStep("PotionHold", Enum.RenderPriority.Camera.Value + 2, function(p126) -- Line: 598
    -- upvalues: u71 (ref), RiderAnims (copy), u11 (ref), Karts (copy), kartOf (copy), LocalPlayer (copy), canThrow (copy), CollectionService (copy), u72 (ref), throwFrom (copy), u3 (copy), u2 (copy), u94 (ref), u95 (ref), u96 (ref), u97 (ref), u98 (ref), UserInputService (copy), Controls (copy), throwHeld (copy)
    if u71 or RiderAnims.throwPending() then
        if not u11 or u11.Parent ~= Karts then
            u11 = kartOf(LocalPlayer.UserId);
        end;

        local v127 = u11;
        local v128 = u71 and canThrow(u71.tool);

        if v127 and CollectionService:HasTag(v127, "SledWrecked") then
            u71 = nil;
            RiderAnims.throwCancel();
        elseif v128 then
            local v129 = workspace.CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1);

            if v129.Magnitude < 0.01 then
                v129 = v128.CFrame.LookVector * Vector3.new(1, 0, 1);
            end;

            RiderAnims.face(v128, v129.Magnitude <= 0.01 and Vector3.new(0, 0, -1) or v129.Unit);
        elseif u71 then
            u71 = nil;
            RiderAnims.throwCancel();
        end;
    end;

    local v130 = RiderAnims.throwPending();
    local v131;

    if v130 then
        v131 = u72;
    else
        v131 = nil;
    end;

    u72 = v131;
    local v132;

    if u71 then
        v132 = u71.tool;
    else
        v132 = u72;
    end;

    local v133;

    if v132 then
        v133 = canThrow(v132);
    else
        v133 = v132;
    end;

    if v133 then
        local v134, v135, v136 = throwFrom(v132, v133);
        u3.step(p126, v134, v135, v136, u2[v132:GetAttribute("Potion")].reach);
    else
        u3.step(p126);
    end;

    u94 = u94 and (u71 ~= nil and true or v130);
    u95 = u95 and (u71 ~= nil and true or v130);

    if not u95 then
        u96 = nil;
    end;

    local v137 = u94;

    if v137 then
        if not u97 then
            u98 = os.clock() + 0.1;
            RiderAnims.potionDrag = Vector2.zero;
        end;

        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
        UserInputService.MouseIconEnabled = false;
    elseif u97 then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
        UserInputService.MouseIconEnabled = true;
    end;

    u97 = v137;
    RiderAnims.potionLook = u94 or u95;
    local v138;

    if u71 and u71.source == "held" then
        v138 = throwHeld;
    else
        v138 = nil;
    end;

    Controls.offer("Throw", v138);
end);
local u139 = {};
local u140 = {};
local u141 = {
    name = "InkPuddle",
    part = "Ink",
    color = Color3.new(0, 0, 0),
    material = Enum.Material.Neon,
    growTime = KartConfig.InkPoolGrowTime,
    fadeTime = KartConfig.InkPoolFadeTime,
    duration = KartConfig.InkPoolDuration
};

local function onPoolAdded(p142) -- Line: 647
    -- upvalues: u139 (copy), PotionPuddle (copy), u141 (copy), Folder (copy)
    if not p142:IsA("BasePart") or u139[p142] then
        return;
    end;

    u139[p142] = PotionPuddle.create(p142, u141, Folder).model;
end;

CollectionService:GetInstanceAddedSignal("InkPool"):Connect(function(p143) -- Line: 654
    -- upvalues: onPoolAdded (copy)
    task.spawn(onPoolAdded, p143);
end);
CollectionService:GetInstanceRemovedSignal("InkPool"):Connect(function(p144) -- Line: 657
    -- upvalues: u139 (copy), u140 (copy)
    if u139[p144] then
        u139[p144]:Destroy();
    end;

    u139[p144] = nil;
    u140[p144] = nil;
end);

for _, v in CollectionService:GetTagged("InkPool") do
    task.spawn(onPoolAdded, v);
end;

RunService.Heartbeat:Connect(function(p145) -- Line: 668
    -- upvalues: stepBits (copy), u139 (copy), u11 (ref), Karts (copy), kartOf (copy), LocalPlayer (copy), InkPotion (copy), u140 (copy), Targeting (copy), ShieldEvent (copy), InkSplat (copy), CameraShake (copy), KartConfig (copy)
    stepBits(p145);
    local v146 = next(u139);

    if v146 then
        if not u11 or u11.Parent ~= Karts then
            u11 = kartOf(LocalPlayer.UserId);
        end;

        v146 = u11;
    end;

    local v147;

    if v146 then
        v147 = v146:FindFirstChild("Root");
    else
        v147 = v146;
    end;

    if not v147 then
        return;
    end;

    local v148 = nil;
    local v149 = nil;

    for i in u139 do
        if InkPotion.inPuddle(i, v147.Position) then
            if not u140[i] then
                if v148 == nil then
                    v148 = InkPotion.groundHit(v146) ~= nil;
                end;

                if v148 then
                    u140[i] = true;
                    v149 = true;
                end;
            end;
        else
            u140[i] = nil;
        end;
    end;

    if v149 and not (Targeting.isProtected(v146) or (v146:GetAttribute("Boulder") or Targeting.hasFinished(v146))) then
        if Targeting.hasShields(v146) then
            ShieldEvent:FireServer("Ink");

            return;
        end;

        InkSplat.splat();
        CameraShake.add(KartConfig.InkSplatShake);
    end;
end);