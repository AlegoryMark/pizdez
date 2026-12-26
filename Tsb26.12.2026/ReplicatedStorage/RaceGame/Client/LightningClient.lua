-- LocalScript: LightningClient
-- Path: ReplicatedStorage/RaceGame/Client/LightningClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local CollectionService = game:GetService("CollectionService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local Targeting = require(KartShared:WaitForChild("Targeting"));
local CameraShake = require(KartShared:WaitForChild("CameraShake"));
local ScreenFlash = require(KartShared:WaitForChild("ScreenFlash"));
local MovieeRockDebri = require(KartShared:WaitForChild("MovieeRockDebri"));
local VfxPlayer = require(KartShared:WaitForChild("VfxPlayer"));
local EffectBudget = require(KartShared:WaitForChild("EffectBudget"));
local TargetWarning = require(KartShared:WaitForChild("TargetWarning"));
local InkPotion = require(KartShared:WaitForChild("InkPotion"));
local RiderAnims = require(KartShared:WaitForChild("RiderAnims"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local LightningCrushEvent = KartShared:WaitForChild("LightningCrushEvent");
local LightningStrikeEvent = KartShared:WaitForChild("LightningStrikeEvent");
local LightningStrike = RaceGame:WaitForChild("LightningAssets"):WaitForChild("LightningStrike");
local Part_Icles = require(game:GetService("ReplicatedStorage"):WaitForChild("RaceGame"):WaitForChild("Part_Icles"));
Part_Icles:Activate();
local LocalPlayer = Players.LocalPlayer;
local Karts = workspace:WaitForChild("Karts");
local ButtonX = Enum.KeyCode.ButtonX;
local Color3_fromRGB_ret = Color3.fromRGB(83, 94, 255);
local u1 = Color3_fromRGB_ret:Lerp(Color3.new(1, 1, 1), 0.8);
local u2 = {
    transparency = 0.3,
    gravity = 120,
    fadeTime = 0.4,
    color = Color3.fromRGB(205, 220, 235),
    material = Enum.Material.Glass,
    size = { 0.18, 0.42 },
    outward = { 6, 16 },
    upward = { 6, 16 },
    lieFor = { 0.4, 0.9 }
};
local u3 = {
    gravity = 60,
    size = { 0.1, 0.2 },
    outward = { 4, 12 },
    upward = { 8, 18 },
    life = { 0.3, 0.55 }
};
local ImpactLightning = LightningStrike:FindFirstChild("ImpactLightning");

if ImpactLightning then
    ImpactLightning = ImpactLightning:GetAttribute("EmitDelay");
end;

local u4 = tonumber(ImpactLightning) or 0.15;
local Folder = Instance.new("Folder");
Folder.Name = "LightningEffects";
Folder.Parent = workspace;

local function serverNow() -- Line: 76
    return workspace:GetServerTimeNow();
end;

local function kartOf(p5) -- Line: 80
    -- upvalues: Karts (copy)
    for _, child in Karts:GetChildren() do
        if child:GetAttribute("OwnerUserId") == p5 then
            return child;
        end;
    end;

    return nil;
end;

local function ownerOf(p6) -- Line: 89
    -- upvalues: Players (copy)
    local Parent = p6.Parent;

    if Parent then
        Parent = Players:GetPlayerFromCharacter(Parent);
    end;

    return Parent;
end;

local function fxAnchor(p7, p8) -- Line: 94
    -- upvalues: kartOf (copy)
    if p7 then
        p7 = kartOf(p7.UserId);
    end;

    if p7 then
        p8 = p7:FindFirstChild("Root") or p8;
    end;

    return p8;
end;

local function onAnchor(p9, p10) -- Line: 99
    return CFrame.new(p9.CFrame:PointToObjectSpace(p10));
end;

local u11 = {};

local function crackle(p12, p13) -- Line: 105
    local math_noise_ret = math.noise(p12 * 14, p13);
    local v14 = math.noise(p12 * 31, p13 + 7.3) > 0.32 and 0.8 or 0;

    return math.max(1 + (math_noise_ret + v14) * 0.55 * 2, 0.15);
end;

local function hideBottle(p15) -- Line: 111
    for _, v in p15.parts do
        v.LocalTransparencyModifier = 1;
    end;

    for _, descendant in p15.tool:GetDescendants() do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Light")) then
            descendant.Enabled = false;
        end;
    end;
end;

local function partScale(p16, u17) -- Line: 122
    local function along(p18) -- Line: 123
        -- upvalues: u17 (copy)
        return math.abs(p18.X) * u17.X + math.abs(p18.Y) * u17.Y + math.abs(p18.Z) * u17.Z;
    end;

    local RightVector = p16.RightVector;
    local v19 = math.abs(RightVector.X) * u17.X + math.abs(RightVector.Y) * u17.Y + math.abs(RightVector.Z) * u17.Z;
    local UpVector = p16.UpVector;
    local v20 = math.abs(UpVector.X) * u17.X + math.abs(UpVector.Y) * u17.Y + math.abs(UpVector.Z) * u17.Z;
    local v21 = -p16.LookVector;
    local v22 = math.abs(v21.X) * u17.X + math.abs(v21.Y) * u17.Y + math.abs(v21.Z) * u17.Z;

    return Vector3.new(v19, v20, v22);
end;

local Random_new_ret = Random.new();

local function between(p23) -- Line: 130
    -- upvalues: Random_new_ret (copy)
    return Random_new_ret:NextNumber(p23[1], p23[2]);
end;

local function effectPart(p24) -- Line: 134
    local Part = Instance.new("Part");
    Part.Name = p24;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;

    return Part;
end;

local function fadeAway(u25, p26, u27) -- Line: 145
    -- upvalues: TweenService (copy)
    task.delay(p26, function() -- Line: 146
        -- upvalues: u25 (copy), u27 (copy), TweenService (ref)
        if not u25.Parent then
            return;
        end;

        TweenService:Create(u25, TweenInfo.new(u27, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Transparency = 1,
            Size = u25.Size * 0.3
        }):Play();
        task.delay(u27 + 0.05, function() -- Line: 152
            -- upvalues: u25 (ref)
            u25:Destroy();
        end);
    end);
end;

local u28 = {};

local function fling(p29, p30, p31, p32) -- Line: 163
    -- upvalues: u28 (copy), Random_new_ret (copy)
    local v33 = {
        bounced = false,
        part = p29,
        velocity = p30,
        gravity = p31,
        spinAxis = Random_new_ret:NextUnitVector(),
        spinSpeed = Random_new_ret:NextNumber(8, 20),
        params = p32,
        born = os.clock()
    };
    table.insert(u28, v33);
end;

local function outward(p34, p35, p36) -- Line: 176
    -- upvalues: Random_new_ret (copy)
    local v37 = Random_new_ret:NextNumber(0, 6.283185307179586);
    local math_cos_ret = math.cos(v37);
    local math_sin_ret = math.sin(v37);
    local v38 = p34 + Vector3.new(math_cos_ret, 0, math_sin_ret) * Random_new_ret:NextNumber(p35[1], p35[2]);
    local v39 = Random_new_ret:NextNumber(p36[1], p36[2]);

    return v38 + Vector3.new(0, v39, 0);
end;

local function shatter(p40, p41) -- Line: 181
    -- upvalues: kartOf (copy), InkPotion (copy), KartConfig (copy), u2 (copy), Random_new_ret (copy), Folder (copy), fling (copy), u3 (copy), Color3_fromRGB_ret (copy), u1 (copy), TweenService (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera and (p40 - workspace_CurrentCamera.CFrame.Position).Magnitude > 300 then
        return;
    end;

    if p41 then
        p41 = kartOf(p41.UserId);
    end;

    if p41 then
        p41 = p41:FindFirstChild("Root");
    end;

    local v42 = not p41 and Vector3.new(0, 0, 0) or p41.AssemblyLinearVelocity;
    local v43 = InkPotion.solidParams();

    for i = 1, KartConfig.LightningGlassBits do
        local size = u2.size;
        local v44 = Random_new_ret:NextNumber(size[1], size[2]);
        local Part = Instance.new("Part");
        Part.Name = "Glass";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        local v45 = v44 * Random_new_ret:NextNumber(0.5, 0.8);
        Part.Size = Vector3.new(0.05, v44, v45);
        Part.Color = u2.color;
        Part.Material = u2.material;
        Part.Transparency = u2.transparency;
        Part.CFrame = CFrame.new(p40 + Random_new_ret:NextUnitVector() * 0.15) * CFrame.fromAxisAngle(Random_new_ret:NextUnitVector(), Random_new_ret:NextNumber(0, 6.283185307179586));
        Part.Parent = Folder;
        local outward2 = u2.outward;
        local upward = u2.upward;
        local v46 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local math_cos_ret = math.cos(v46);
        local math_sin_ret = math.sin(v46);
        local v47 = v42 + Vector3.new(math_cos_ret, 0, math_sin_ret) * Random_new_ret:NextNumber(outward2[1], outward2[2]);
        local v48 = Random_new_ret:NextNumber(upward[1], upward[2]);
        fling(Part, v47 + Vector3.new(0, v48, 0), u2.gravity, v43);
        local _ = i;
    end;

    for i = 1, KartConfig.LightningLiquidBits do
        local Part = Instance.new("Part");
        Part.Name = "Spark";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        local size = u3.size;
        Part.Size = Vector3.new(1, 1, 1) * Random_new_ret:NextNumber(size[1], size[2]);
        Part.Color = Color3_fromRGB_ret:Lerp(u1, Random_new_ret:NextNumber(0, 0.6));
        Part.Material = Enum.Material.Neon;
        Part.CFrame = CFrame.new(p40) * CFrame.fromAxisAngle(Random_new_ret:NextUnitVector(), Random_new_ret:NextNumber(0, 6.283185307179586));
        Part.Parent = Folder;
        local outward2 = u3.outward;
        local upward = u3.upward;
        local v49 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local math_cos_ret = math.cos(v49);
        local math_sin_ret = math.sin(v49);
        local v50 = v42 + Vector3.new(math_cos_ret, 0, math_sin_ret) * Random_new_ret:NextNumber(outward2[1], outward2[2]);
        local v51 = Random_new_ret:NextNumber(upward[1], upward[2]);
        fling(Part, v50 + Vector3.new(0, v51, 0), u3.gravity, nil);
        local life = u3.life;
        local v52 = Random_new_ret:NextNumber(life[1], life[2]);
        TweenService:Create(Part, TweenInfo.new(v52, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = Vector3.new(0.02, 0.02, 0.02),
            Transparency = 1
        }):Play();
        task.delay(v52, function() -- Line: 215
            -- upvalues: Part (copy)
            Part:Destroy();
        end);
        local _ = i;
    end;
end;

local u53 = {};
local u54 = {};
RunService.Heartbeat:Connect(function(p55) -- Line: 223
    -- upvalues: u28 (copy), u53 (copy), u54 (copy), InkPotion (copy), Random_new_ret (copy), u2 (copy), TweenService (copy)
    if #u28 == 0 then
        return;
    end;

    table.clear(u53);
    table.clear(u54);
    local os_clock_ret = os.clock();

    for i = #u28, 1, -1 do
        local v56 = u28[i];
        local part = v56.part;
        local v57;

        if part.Parent then
            if os_clock_ret - v56.born > 6 then
                table.remove(u28, i);
                part:Destroy();
                v57 = i;
            else
                local v58 = v56.at or part.CFrame;
                v56.velocity = v56.velocity + Vector3.new(0, -v56.gravity * p55, 0);
                local v59 = v56.velocity * p55;
                local v60 = v56.params and workspace:Raycast(v58.Position, v59, v56.params);

                if v60 then
                    local Normal = v60.Normal;

                    if v56.bounced or v56.velocity.Magnitude < 10 then
                        table.remove(u28, i);
                        part.CFrame = InkPotion.surfaceCFrame(v60.Position + Normal * part.Size.X / 2, Normal) * CFrame.Angles(0, Random_new_ret:NextNumber(0, 6.283185307179586), 1.5707963267948966);
                        local lieFor = u2.lieFor;
                        local v61 = Random_new_ret:NextNumber(lieFor[1], lieFor[2]);
                        local fadeTime = u2.fadeTime;
                        task.delay(v61, function() -- Line: 146
                            -- upvalues: part (copy), fadeTime (copy), TweenService (ref)
                            if not part.Parent then
                                return;
                            end;

                            TweenService:Create(part, TweenInfo.new(fadeTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                Transparency = 1,
                                Size = part.Size * 0.3
                            }):Play();
                            task.delay(fadeTime + 0.05, function() -- Line: 152
                                -- upvalues: part (ref)
                                part:Destroy();
                            end);
                        end);
                        v57 = i;
                    else
                        v56.bounced = true;
                        local velocity = v56.velocity;
                        v56.velocity = (velocity - 2 * velocity:Dot(Normal) * Normal) * 0.35;
                        v56.spinSpeed = v56.spinSpeed * 0.5;
                        v56.at = v58.Rotation + (v60.Position + Normal * 0.1);
                        part.CFrame = v56.at;
                        v57 = i;
                    end;
                else
                    local v62 = (v58 + v59) * CFrame.fromAxisAngle(v56.spinAxis, v56.spinSpeed * p55);
                    v56.at = v62;
                    table.insert(u53, part);
                    table.insert(u54, v62);
                    v57 = i;
                end;
            end;
        else
            table.remove(u28, i);
            v57 = i;
        end;
    end;

    if #u53 > 0 then
        workspace:BulkMoveTo(u53, u54, Enum.BulkMoveMode.FireCFrameChanged);
    end;
end);

local function burst(p63, p64, p65) -- Line: 274
    -- upvalues: shatter (copy), kartOf (copy), KartConfig (copy), VfxPlayer (copy), Color3_fromRGB_ret (copy), Folder (copy), TweenService (copy), ScreenFlash (copy), CameraShake (copy)
    shatter(p63, p65);

    if p65 then
        p65 = kartOf(p65.UserId);
    end;

    local v66 = p65 and p65:FindFirstChild("Root") or nil;
    local v67 = KartConfig.LightningBurstScale or 1;

    if v66 then
        VfxPlayer.play("2317", v66, CFrame.new(v66.CFrame:PointToObjectSpace(p63)), v67);
    else
        VfxPlayer.playAt("2317", CFrame.new(p63), v67);
    end;

    local Part = Instance.new("Part");
    Part.Name = "BurstLight";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(p63);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Brightness = 9;
    PointLight.Range = 18 * v67;
    PointLight.Parent = Part;
    Part.Parent = Folder;
    TweenService:Create(PointLight, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0
    }):Play();
    task.delay(0.4, function() -- Line: 301
        -- upvalues: Part (copy)
        Part:Destroy();
    end);

    if p64 then
        ScreenFlash.flash(KartConfig.LightningBurstFlash);
        CameraShake.add(KartConfig.LightningBurstShake);
    end;
end;

local function crush(p68, p69) -- Line: 310
    -- upvalues: u11 (copy), Players (copy), LocalPlayer (copy), hideBottle (copy), KartConfig (copy), Folder (copy), kartOf (copy), VfxPlayer (copy), onAnchor (copy), KartSfx (copy), CameraShake (copy), RunService (copy), burst (copy), u1 (copy)
    local u70 = u11[p68];

    if not u70 or u70.crushing then
        return;
    end;

    u70.crushing = true;
    local handle = u70.handle;
    local Parent = p68.Parent;

    if Parent then
        Parent = Players:GetPlayerFromCharacter(Parent);
    end;

    local u71 = Parent == LocalPlayer;
    local v72 = workspace:GetServerTimeNow() - p69;
    local math_max_ret = math.max(v72, 0);
    hideBottle(u70);

    if KartConfig.LightningCrushTime < math_max_ret or not p68:IsDescendantOf(workspace) then
        return;
    end;

    local u73 = nil;
    local u74 = nil;
    local u75 = {};
    local u76 = nil;

    for _, v in u70.parts do
        local v77 = v:Clone();
        local v78 = v;

        for _, descendant in v77:GetDescendants() do
            if descendant:IsA("JointInstance") or descendant:IsA("WeldConstraint") then
                descendant:Destroy();
            elseif descendant:IsA("Light") then
                descendant.Enabled = true;
                u73 = u73 or descendant;
            elseif descendant:IsA("ParticleEmitter") and (descendant.Parent and descendant.Parent.Name == "LiquidGlow") then
                descendant.Enabled = true;
                u74 = u74 or descendant;
            end;
        end;

        v77.Anchored = true;
        v77.CanCollide = false;
        v77.CanQuery = false;
        v77.CanTouch = false;
        v77.LocalTransparencyModifier = 0;
        v77.CFrame = v78.CFrame;
        v77.Parent = Folder;

        if v78 == u70.liquid then
            u76 = v77;
        end;

        local v79 = {
            part = v77,
            offset = handle.CFrame:ToObjectSpace(v78.CFrame),
            size = v78.Size
        };
        table.insert(u75, v79);
    end;

    if u74 then
        u74:Emit(2);
    end;

    local u80 = os.clock() - math_max_ret;
    local v81;

    if Parent then
        v81 = kartOf(Parent.UserId);
    else
        v81 = Parent;
    end;

    local v82;

    if v81 then
        v82 = v81:FindFirstChild("Root") or handle;
    else
        v82 = handle;
    end;

    local u83 = VfxPlayer.attach("2341", v82, onAnchor(v82, handle.Position));
    KartSfx.play("LightningPotion", v82, {
        skip = math_max_ret
    });

    if u71 then
        local table_clone_ret = table.clone(KartConfig.LightningSqueezeShake);
        table_clone_ret.FadeIn = math.max(KartConfig.LightningCrushTime - math_max_ret, 0.01);
        CameraShake.add(table_clone_ret);
    end;

    local u84 = nil;
    u84 = RunService.RenderStepped:Connect(function() -- Line: 368
        -- upvalues: u80 (copy), KartConfig (ref), u70 (copy), handle (copy), u84 (ref), u76 (ref), u75 (copy), VfxPlayer (ref), u83 (copy), burst (ref), u71 (copy), Parent (copy), u1 (ref), u73 (ref), u74 (ref)
        local v85 = (os.clock() - u80) / KartConfig.LightningCrushTime;

        if v85 >= 1 or (u70.used or not handle.Parent) then
            u84:Disconnect();
            local Position = (u76 or u75[1] and u75[1].part or handle).Position;

            for _, v in u75 do
                v.part:Destroy();
            end;

            VfxPlayer.stop(u83);
            burst(Position, u71, Parent);

            return;
        end;

        local v86 = v85 * v85;
        local v87 = KartConfig.LightningCrushSqueeze * v86;
        local Vector3_new_ret = Vector3.new(1 + v87 * 0.5, 1 - v87, 1 + v87 * 0.5);
        local v88 = KartConfig.LightningCrushJitter * v86;
        local v89 = math.random() - 0.5;
        local v90 = math.random() - 0.5;
        local v91 = math.random() - 0.5;
        local v92 = Vector3.new(v89, v90, v91) * 2 * v88;
        local v93 = 0.3 * v86;
        local v94 = handle.CFrame * CFrame.new(v92) * CFrame.Angles((math.random() - 0.5) * v93, (math.random() - 0.5) * v93, (math.random() - 0.5) * v93);

        for _, v in u75 do
            local part = v.part;
            local size = v.size;
            local offset = v.offset;

            local function _(p95) -- Line: 123
                -- upvalues: Vector3_new_ret (copy)
                return math.abs(p95.X) * Vector3_new_ret.X + math.abs(p95.Y) * Vector3_new_ret.Y + math.abs(p95.Z) * Vector3_new_ret.Z;
            end;

            local RightVector = offset.RightVector;
            local v96 = math.abs(RightVector.X) * Vector3_new_ret.X + math.abs(RightVector.Y) * Vector3_new_ret.Y + math.abs(RightVector.Z) * Vector3_new_ret.Z;
            local UpVector = offset.UpVector;
            local v97 = math.abs(UpVector.X) * Vector3_new_ret.X + math.abs(UpVector.Y) * Vector3_new_ret.Y + math.abs(UpVector.Z) * Vector3_new_ret.Z;
            local v98 = -offset.LookVector;
            local v99 = math.abs(v98.X) * Vector3_new_ret.X + math.abs(v98.Y) * Vector3_new_ret.Y + math.abs(v98.Z) * Vector3_new_ret.Z;
            part.Size = size * Vector3.new(v96, v97, v99);
            v.part.CFrame = v94 * CFrame.new(v.offset.Position * Vector3_new_ret) * v.offset.Rotation;
        end;

        if u83 and u83.Parent then
            u83.WorldPosition = (u76 or handle).Position;
        end;

        local math_random_ret = math.random();

        if u76 then
            local math_clamp_ret = math.clamp(v86 * 0.6 + (math_random_ret > 0.65 and 0.4 or 0), 0, 1);
            u76.Color = u70.liquidColor:Lerp(u1, math_clamp_ret);
        end;

        if u73 then
            u73.Brightness = u70.lightBrightness * (1 + 5 * v86) * (0.55 + 0.9 * math_random_ret);
        end;

        if u74 then
            u74.Brightness = u70.glowBrightness * (1 + 2 * v86) * (0.8 + 0.4 * math_random_ret);

            if u76 then
                u74.Color = ColorSequence.new(u76.Color);
            end;
        end;
    end);
end;

local function tryCrush(p100) -- Line: 414
    -- upvalues: u11 (copy), LocalPlayer (copy), kartOf (copy), LightningCrushEvent (copy), RiderAnims (copy), crush (copy), serverNow (copy)
    local u101 = u11[p100];

    if not (u101 and (not u101.crushing and p100.Parent == LocalPlayer.Character)) then
        return;
    end;

    local v102 = kartOf(LocalPlayer.UserId);

    if not v102 or v102:GetAttribute("Boulder") then
        return;
    end;

    LightningCrushEvent:FireServer();
    RiderAnims.crush(function() -- Line: 424
        -- upvalues: u101 (copy)
        u101.used = true;
    end);
    crush(p100, serverNow());
end;

local function trackBottle(u103) -- Line: 430
    -- upvalues: u11 (copy), VfxPlayer (copy), Color3_fromRGB_ret (copy), crush (copy), UserInputService (copy), tryCrush (copy), kartOf (copy), LocalPlayer (copy)
    if not u103:IsA("Tool") or u11[u103] then
        return;
    end;

    local Handle = u103:WaitForChild("Handle", 10);

    if not (Handle and (not u11[u103] and u103:IsDescendantOf(game))) then
        return;
    end;

    local v104 = {};

    for _, descendant in u103:GetDescendants() do
        if descendant:IsA("BasePart") and descendant ~= Handle then
            table.insert(v104, descendant);
        end;
    end;

    local v105 = u103:FindFirstChild("Sphere.001", true);
    local v106;

    if v105 then
        v106 = v105:FindFirstChildWhichIsA("Light");
    else
        v106 = v105;
    end;

    local v107;

    if v105 then
        v107 = v105:FindFirstChild("LiquidGlow");
    else
        v107 = v105;
    end;

    if v107 then
        v107 = v107:FindFirstChildWhichIsA("ParticleEmitter");
    end;

    VfxPlayer.attach("2318", v105 or Handle);
    u11[u103] = {
        crushing = false,
        tool = u103,
        handle = Handle,
        parts = v104,
        liquid = v105,
        liquidColor = v105 and v105.Color or Color3_fromRGB_ret,
        light = v106,
        lightBrightness = v106 and v106.Brightness or 1,
        glow = v107,
        glowBrightness = v107 and v107.Brightness or 1,
        seed = math.random() * 100
    };
    u103:GetAttributeChangedSignal("CrushStart"):Connect(function() -- Line: 463
        -- upvalues: u103 (copy), crush (ref)
        local Attribute = u103:GetAttribute("CrushStart");

        if Attribute then
            crush(u103, Attribute);
        end;
    end);

    if u103:GetAttribute("CrushStart") then
        crush(u103, u103:GetAttribute("CrushStart"));
    end;

    u103.AncestryChanged:Connect(function() -- Line: 472
        -- upvalues: u103 (copy), u11 (ref)
        if not u103:IsDescendantOf(game) then
            u11[u103] = nil;
        end;
    end);
    u103.Activated:Connect(function() -- Line: 478
        -- upvalues: UserInputService (ref), tryCrush (ref), u103 (copy)
        if string.find(UserInputService:GetLastInputType().Name, "Gamepad") then
            return;
        end;

        tryCrush(u103);
    end);
    u103.Equipped:Connect(function() -- Line: 485
        -- upvalues: kartOf (ref), LocalPlayer (ref), u103 (copy)
        local v108 = kartOf(LocalPlayer.UserId);

        if v108 and (v108:GetAttribute("Boulder") and u103.Parent == LocalPlayer.Character) then
            task.defer(function() -- Line: 488
                -- upvalues: LocalPlayer (ref)
                local v109 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");

                if v109 then
                    v109:UnequipTools();
                end;
            end);
        end;
    end);
end;

CollectionService:GetInstanceAddedSignal("LightningPotion"):Connect(function(p110) -- Line: 498
    -- upvalues: trackBottle (copy)
    task.spawn(trackBottle, p110);
end);

for _, v in CollectionService:GetTagged("LightningPotion") do
    task.spawn(trackBottle, v);
end;

UserInputService.InputBegan:Connect(function(p111) -- Line: 505
    -- upvalues: ButtonX (copy), UserInputService (copy), LocalPlayer (copy), tryCrush (copy)
    if p111.KeyCode ~= ButtonX or UserInputService:GetFocusedTextBox() then
        return;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Tool");
    end;

    if Character and Character:GetAttribute("LightningPotion") then
        tryCrush(Character);
    end;
end);

require(KartShared:WaitForChild("ItemUse")).handlers.LightningPotion = function(p112) -- Line: 516
    -- upvalues: u11 (copy), tryCrush (copy)
    if not u11[p112] then
        return false;
    end;

    tryCrush(p112);

    return true;
end;

local u113 = { "TargetWarnings", "SledWreckEffects", "IceEffects", "IceCubeEffects", "IceCubes", "InkEffects", "GemEffects", "IcePools", "InkPools", "ShieldEffects" };

local function groundOnly(p114) -- Line: 526
    -- upvalues: Karts (copy), Folder (copy), u113 (copy), Players (copy), CollectionService (copy), Targeting (copy)
    local v115 = { Karts, Folder };

    for _, v in u113 do
        local v116 = workspace:FindFirstChild(v);

        if v116 then
            table.insert(v115, v116);
        end;
    end;

    for _, v in Players:GetPlayers() do
        if v.Character then
            table.insert(v115, v.Character);
        end;
    end;

    for _, v in CollectionService:GetTagged(Targeting.DummyTag) do
        table.insert(v115, v);
    end;

    for _, descendant in p114:GetDescendants() do
        local v117 = descendant:IsA("BasePart") and descendant:GetAttribute("IsRocks") and descendant:FindFirstChild("PartIcleProperties");

        if v117 then
            local v118 = v117:FindFirstChild("HitFilterExclude") or Instance.new("Folder");
            v118.Name = "HitFilterExclude";

            for _, v in v115 do
                local ObjectValue = Instance.new("ObjectValue");
                ObjectValue.Name = "Exclude";
                ObjectValue.Value = v;
                ObjectValue.Parent = v118;
            end;

            v118.Parent = v117;
        end;
    end;
end;

local function strike(u119, u120) -- Line: 559
    -- upvalues: Targeting (copy), LightningStrike (copy), groundOnly (copy), Folder (copy), Part_Icles (copy), RunService (copy), KartConfig (copy), LocalPlayer (copy), u4 (copy), KartSfx (copy), EffectBudget (copy), Karts (copy), CollectionService (copy), MovieeRockDebri (copy), ScreenFlash (copy)
    local v121 = u119:IsDescendantOf(workspace) and Targeting.groundCFrame(u119);

    if not v121 then
        if u120 then
            u120:Stop();
        end;

        return;
    end;

    local u122 = LightningStrike:Clone();
    groundOnly(u122);
    u122:PivotTo(v121);
    u122.Parent = Folder;
    local v123 = Part_Icles:AbsoluteEmit(u122);
    local os_clock_ret = os.clock();
    local u124 = nil;
    u124 = RunService.RenderStepped:Connect(function() -- Line: 575
        -- upvalues: os_clock_ret (copy), KartConfig (ref), u122 (copy), u119 (copy), u124 (ref), Targeting (ref)
        if os.clock() - os_clock_ret > KartConfig.LightningFollowTime or not (u122.Parent and u119.Parent) then
            u124:Disconnect();

            return;
        end;

        local v125 = Targeting.groundCFrame(u119);

        if v125 then
            u122:PivotTo(v125);
        end;
    end);
    local task_delay = task.delay;
    local v126 = tonumber(v123) or 0;
    task_delay(math.max(v126, 2) + 1, function() -- Line: 585
        -- upvalues: u122 (copy)
        u122:Destroy();
    end);
    local u127 = Targeting.userIdOf(u119) == LocalPlayer.UserId;
    task.delay(u4, function() -- Line: 590
        -- upvalues: u120 (copy), u119 (copy), Targeting (ref), u122 (copy), KartSfx (ref), KartConfig (ref), EffectBudget (ref), Folder (ref), Karts (ref), CollectionService (ref), MovieeRockDebri (ref), u127 (copy), ScreenFlash (ref)
        if u120 then
            u120:Stop();
        end;

        local v128 = u119.Parent and Targeting.groundCFrame(u119) or u122.Parent and u122:GetPivot();

        if v128 then
            KartSfx.play("LightningStrike", v128.Position);
        end;

        if v128 and (KartConfig.LightningCraterRadius > 0 and EffectBudget.near(v128.Position, KartConfig.EffectRange)) then
            local v129 = {
                Folder,
                Karts,
                u119,
                workspace:FindFirstChild("IceEffects")
            };

            for _, v in CollectionService:GetTagged(Targeting.DummyTag) do
                table.insert(v129, v);
            end;

            local success, result = pcall(MovieeRockDebri.KartCrater, {
                Position = v128.Position,
                Radius = KartConfig.LightningCraterRadius,
                ChunkScale = KartConfig.LightningCraterChunk,
                IgnoreList = v129,
                LifeTime = KartConfig.LightningCraterLifetime
            });

            if not success then
                warn("[LightningClient] the crater didn\'t appear: " .. tostring(result));
            end;
        end;

        if u127 then
            ScreenFlash.flash(KartConfig.LightningHitFlash);
        end;
    end);
end;

LightningStrikeEvent.OnClientEvent:Connect(function(p130, p131, p132) -- Line: 620
    -- upvalues: TargetWarning (copy), u4 (copy), Targeting (copy), KartSfx (copy), KartConfig (copy), strike (copy)
    if typeof(p130) ~= "Instance" or not p130:IsDescendantOf(workspace) then
        return;
    end;

    local v133 = (tonumber(p132) or workspace:GetServerTimeNow()) - workspace:GetServerTimeNow();
    local math_max_ret = math.max(v133, 0);
    local v134;

    if math_max_ret > 0.05 then
        v134 = TargetWarning.show(p130, math_max_ret + u4);
        local v135 = Targeting.rootOf(p130);

        if v135 then
            KartSfx.play("LightningBuildup", v135, {
                skip = math.max(KartConfig.LightningWarnTime - math_max_ret, 0)
            });
        end;
    else
        v134 = nil;
    end;

    task.delay(math_max_ret, strike, p130, v134);
end);
RunService.RenderStepped:Connect(function() -- Line: 637
    -- upvalues: u11 (copy)
    local os_clock_ret = os.clock();

    for i, v in u11 do
        if not v.crushing and i:IsDescendantOf(workspace) then
            local seed = v.seed;
            local math_noise_ret = math.noise(os_clock_ret * 14, seed);
            local v136 = math.noise(os_clock_ret * 31, seed + 7.3) > 0.32 and 0.8 or 0;
            local math_max_ret = math.max(1 + (math_noise_ret + v136) * 0.55 * 2, 0.15);

            if v.light then
                v.light.Brightness = v.lightBrightness * math_max_ret;
            end;

            if v.glow then
                v.glow.Brightness = v.glowBrightness * (1 + (math_max_ret - 1) * 0.4);
            end;
        end;
    end;
end);