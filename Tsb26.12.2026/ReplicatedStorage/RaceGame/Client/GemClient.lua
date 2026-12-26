-- LocalScript: GemClient
-- Path: ReplicatedStorage/RaceGame/Client/GemClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local CollectionService = game:GetService("CollectionService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local Lighting = game:GetService("Lighting");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local CameraShake = require(KartShared:WaitForChild("CameraShake"));
local ScreenFlash = require(KartShared:WaitForChild("ScreenFlash"));
local VfxPlayer = require(KartShared:WaitForChild("VfxPlayer"));
local RiderAnims = require(KartShared:WaitForChild("RiderAnims"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local KartEffects = require(KartShared:WaitForChild("KartEffects"));
local GemCrushEvent = KartShared:WaitForChild("GemCrushEvent");
local StarAura = RaceGame:WaitForChild("GemAssets"):WaitForChild("StarAura");
local LocalPlayer = Players.LocalPlayer;
local Karts = workspace:WaitForChild("Karts");
local ButtonX = Enum.KeyCode.ButtonX;
local Folder = Instance.new("Folder");
Folder.Name = "GemEffects";
Folder.Parent = workspace;

local function hsv(p1, p2, p3) -- Line: 37
    return Color3.fromHSV(p1 % 1, p2 or 1, p3 or 1);
end;

local function serverNow() -- Line: 41
    return workspace:GetServerTimeNow();
end;

local function kartOf(p4) -- Line: 45
    -- upvalues: Karts (copy)
    for _, child in Karts:GetChildren() do
        if child:GetAttribute("OwnerUserId") == p4 then
            return child;
        end;
    end;

    return nil;
end;

local u5 = 0;
local u6 = 0;
local u7 = 0;
local u8 = false;
local u9 = nil;
local u10 = nil;
local u11 = nil;

local function squeezeScreen(p12) -- Line: 62
    -- upvalues: KartConfig (copy), CameraShake (copy), ScreenFlash (copy)
    local table_clone_ret = table.clone(KartConfig.GemSqueezeShake);
    table_clone_ret.FadeIn = math.max(p12, 0.01);
    CameraShake.add(table_clone_ret);
    local table_clone_ret2 = table.clone(KartConfig.GemSqueezeFlash);
    table_clone_ret2.FadeIn = math.max(p12, 0.01);
    table_clone_ret2.Rainbow = true;
    table_clone_ret2.RainbowSpeed = KartConfig.StarHueSpeed * 2;
    ScreenFlash.flash(table_clone_ret2);
end;

local function burstScreen() -- Line: 73
    -- upvalues: CameraShake (copy), KartConfig (copy), ScreenFlash (copy), u5 (ref), u6 (ref)
    CameraShake.add(KartConfig.GemBurstShake);
    local table_clone_ret = table.clone(KartConfig.GemBurstFlash);
    table_clone_ret.Rainbow = true;
    table_clone_ret.RainbowSpeed = KartConfig.StarHueSpeed;
    ScreenFlash.flash(table_clone_ret);
    u5 = 1;
    u6 = 1;
end;

local function startMyStar() -- Line: 83
    -- upvalues: u8 (ref), KartConfig (copy), u9 (ref), ScreenFlash (copy)
    u8 = true;
    local table_clone_ret = table.clone(KartConfig.StarPulse);
    table_clone_ret.Rainbow = true;
    table_clone_ret.RainbowSpeed = KartConfig.StarHueSpeed;
    u9 = ScreenFlash.startPulse(table_clone_ret);
end;

local function endMyStar() -- Line: 91
    -- upvalues: u8 (ref), ScreenFlash (copy), KartConfig (copy), u9 (ref)
    u8 = false;
    ScreenFlash.stopPulse(KartConfig.StarPulse.FadeOut, u9);
    u9 = nil;
end;

local function updateScreen(p13) -- Line: 97
    -- upvalues: u5 (ref), KartConfig (copy), u6 (ref), u7 (ref), u8 (ref), u10 (ref), Lighting (copy), u11 (ref)
    u5 = math.max(u5 - p13 / KartConfig.GemBurstPopTime, 0);
    u6 = math.max(u6 - p13 / KartConfig.GemBurstBlurTime, 0);
    u7 = u7 + ((u8 and 1 or 0) - u7) * (1 - math.exp(-6 * p13));

    if not u8 and u7 < 0.001 then
        u7 = 0;
    end;

    local v14 = u5 * u5;

    if v14 > 0 or u7 > 0 then
        if not (u10 and u10.Parent) then
            u10 = Instance.new("ColorCorrectionEffect");
            u10.Name = "GemStarColours";
            u10.Parent = Lighting;
        end;

        u10.Brightness = KartConfig.GemBurstBrightness * v14;
        u10.Contrast = KartConfig.StarContrast * u7 + v14 * 0.3;
        u10.Saturation = KartConfig.StarSaturation * u7 + v14 * 0.6;
    elseif u10 then
        u10:Destroy();
        u10 = nil;
    end;

    if u6 <= 0 then
        if u11 then
            u11:Destroy();
            u11 = nil;
        end;

        return;
    end;

    if not (u11 and u11.Parent) then
        u11 = Instance.new("BlurEffect");
        u11.Name = "GemBurstBlur";
        u11.Parent = Lighting;
    end;

    u11.Size = KartConfig.GemBurstBlur * u6 * u6;
end;

local u15 = {};

local function lookOf(p16) -- Line: 135
    local v17 = {
        emitters = {},
        trails = {},
        lights = {}
    };
    local u18 = p16:FindFirstChildOfClass("SurfaceAppearance");

    if u18 and pcall(function() -- Line: 138
        -- upvalues: u18 (copy)
        u18.Color = u18.Color;
    end) then
        v17.surface = u18;
    end;

    for _, descendant in p16:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            table.insert(v17.emitters, descendant);
        elseif descendant:IsA("Trail") then
            table.insert(v17.trails, descendant);
        elseif descendant:IsA("PointLight") then
            table.insert(v17.lights, {
                light = descendant,
                brightness = descendant.Brightness,
                range = descendant.Range
            });
        end;
    end;

    return v17;
end;

local function paint(p19, p20, p21) -- Line: 155
    -- upvalues: hsv (copy)
    if p19.surface then
        p19.surface.Color = Color3.fromHSV(p20 % 1, 0.6, 1);
    end;

    for _, v in p19.lights do
        v.light.Color = Color3.fromHSV(p20 % 1, 1, 1);
        v.light.Brightness = v.brightness * p21;
        v.light.Range = v.range * (1 + (p21 - 1) * 0.3);
    end;

    for i, v in p19.emitters do
        local v22 = (i - 1) * 0.05;
        v.Color = ColorSequence.new(Color3.fromHSV((p20 + v22) % 1, 1, 1), hsv(p20 + v22 + 0.15));
    end;

    for _, v in p19.trails do
        v.Color = ColorSequence.new(Color3.fromHSV(p20 % 1, 1, 1), hsv(p20 + 0.3));
    end;
end;

local function ownerOf(p23) -- Line: 173
    -- upvalues: Players (copy)
    local Parent = p23.Parent;

    if Parent then
        Parent = Players:GetPlayerFromCharacter(Parent);
    end;

    return Parent;
end;

local function burst(p24, p25, p26) -- Line: 178
    -- upvalues: kartOf (copy), VfxPlayer (copy), KartEffects (copy), KartConfig (copy), CameraShake (copy), ScreenFlash (copy), u5 (ref), u6 (ref)
    if p24 then
        p24 = kartOf(p24.UserId);
    end;

    local v27;

    if p24 then
        v27 = p24:FindFirstChild("Root");
    else
        v27 = p24;
    end;

    if v27 then
        VfxPlayer.play("GemCrush", v27, v27.CFrame:ToObjectSpace(CFrame.new(p25)));
    else
        VfxPlayer.playAt("GemCrush", CFrame.new(p25));
    end;

    if p24 then
        KartEffects.gemBurst(p24, KartConfig.GemBoostMeshes, KartConfig.GemBurstParticles);
    end;

    if p26 then
        CameraShake.add(KartConfig.GemBurstShake);
        local table_clone_ret = table.clone(KartConfig.GemBurstFlash);
        table_clone_ret.Rainbow = true;
        table_clone_ret.RainbowSpeed = KartConfig.StarHueSpeed;
        ScreenFlash.flash(table_clone_ret);
        u5 = 1;
        u6 = 1;
    end;
end;

local function hideGem(p28) -- Line: 194
    p28.LocalTransparencyModifier = 1;

    for _, descendant in p28:GetDescendants() do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Light")) then
            descendant.Enabled = false;
        end;
    end;
end;

local function crush(p29, p30) -- Line: 203
    -- upvalues: u15 (copy), Players (copy), LocalPlayer (copy), hideGem (copy), KartConfig (copy), Folder (copy), lookOf (copy), squeezeScreen (copy), kartOf (copy), KartSfx (copy), RunService (copy), burst (copy), paint (copy)
    local u31 = u15[p29];

    if not u31 or u31.crushing then
        return;
    end;

    u31.crushing = true;
    local handle = u31.handle;
    local Parent = p29.Parent;

    if Parent then
        Parent = Players:GetPlayerFromCharacter(Parent);
    end;

    local u32 = Parent == LocalPlayer;
    local v33 = workspace:GetServerTimeNow() - p30;
    local math_max_ret = math.max(v33, 0);
    hideGem(handle);

    if KartConfig.GemCrushTime < math_max_ret or not p29:IsDescendantOf(workspace) then
        return;
    end;

    local u34 = handle:Clone();

    for _, descendant in u34:GetDescendants() do
        if descendant:IsA("JointInstance") or descendant:IsA("WeldConstraint") then
            descendant:Destroy();
        end;
    end;

    u34.Name = "CrushingGem";
    u34.Anchored = true;
    u34.LocalTransparencyModifier = 0;

    for _, descendant in u34:GetDescendants() do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Light")) then
            descendant.Enabled = true;
        end;
    end;

    u34.CFrame = handle.CFrame;
    u34.Parent = Folder;
    local u35 = lookOf(u34);
    local Size = u34.Size;
    local u36 = os.clock() - math_max_ret;
    u31.crushHue = os.clock() * KartConfig.GemHueSpeed + u31.hueOffset;

    if u32 then
        squeezeScreen(KartConfig.GemCrushTime - math_max_ret);
    end;

    local v37;

    if Parent then
        v37 = kartOf(Parent.UserId);
    else
        v37 = Parent;
    end;

    local play = KartSfx.play;
    local v38;

    if v37 then
        v38 = v37:FindFirstChild("Root") or handle;
    else
        v38 = handle;
    end;

    play("RainbowGem", v38, {
        skip = math_max_ret
    });
    local u39 = nil;
    u39 = RunService.RenderStepped:Connect(function(p40) -- Line: 246
        -- upvalues: u36 (copy), KartConfig (ref), u31 (copy), handle (copy), u39 (ref), u34 (copy), burst (ref), Parent (copy), u32 (copy), Size (copy), paint (ref), u35 (copy)
        local v41 = (os.clock() - u36) / KartConfig.GemCrushTime;

        if v41 >= 1 or (u31.used or not handle.Parent) then
            u39:Disconnect();
            local Position = u34.Position;
            u34:Destroy();
            burst(Parent, Position, u32);

            return;
        end;

        local v42 = v41 * v41;
        local v43 = KartConfig.GemCrushSqueeze * v42;
        u34.Size = Size * Vector3.new(1 + v43 * 0.5, 1 - v43, 1 + v43 * 0.5);
        local v44 = KartConfig.GemCrushJitter * v42;
        local v45 = math.random() - 0.5;
        local v46 = math.random() - 0.5;
        local v47 = math.random() - 0.5;
        local v48 = Vector3.new(v45, v46, v47) * 2 * v44;
        local v49 = 0.3 * v42;
        u34.CFrame = handle.CFrame * CFrame.new(v48) * CFrame.Angles((math.random() - 0.5) * v49, (math.random() - 0.5) * v49, (math.random() - 0.5) * v49);
        local v50 = u31;
        v50.crushHue = v50.crushHue + p40 * (KartConfig.GemHueSpeed + 3 * v42);
        paint(u35, u31.crushHue, 1 + 4 * v42);
    end);
end;

local function tryCrush(p51) -- Line: 271
    -- upvalues: u15 (copy), LocalPlayer (copy), kartOf (copy), GemCrushEvent (copy), RiderAnims (copy), crush (copy), serverNow (copy)
    local u52 = u15[p51];

    if not (u52 and (not u52.crushing and p51.Parent == LocalPlayer.Character)) then
        return;
    end;

    local v53 = kartOf(LocalPlayer.UserId);

    if not v53 or v53:GetAttribute("Boulder") then
        return;
    end;

    GemCrushEvent:FireServer();
    RiderAnims.crush(function() -- Line: 281
        -- upvalues: u52 (copy)
        u52.used = true;
    end);
    crush(p51, serverNow());
end;

local function trackGem(u54) -- Line: 287
    -- upvalues: u15 (copy), lookOf (copy), crush (copy), UserInputService (copy), tryCrush (copy), kartOf (copy), LocalPlayer (copy)
    if not u54:IsA("Tool") or u15[u54] then
        return;
    end;

    local Handle = u54:WaitForChild("Handle", 10);

    if not (Handle and (not u15[u54] and u54:IsDescendantOf(game))) then
        return;
    end;

    u15[u54] = {
        crushing = false,
        tool = u54,
        handle = Handle,
        look = lookOf(Handle),
        hueOffset = math.random()
    };
    u54:GetAttributeChangedSignal("CrushStart"):Connect(function() -- Line: 297
        -- upvalues: u54 (copy), crush (ref)
        local Attribute = u54:GetAttribute("CrushStart");

        if Attribute then
            crush(u54, Attribute);
        end;
    end);

    if u54:GetAttribute("CrushStart") then
        crush(u54, u54:GetAttribute("CrushStart"));
    end;

    u54.AncestryChanged:Connect(function() -- Line: 306
        -- upvalues: u54 (copy), u15 (ref)
        if not u54:IsDescendantOf(game) then
            u15[u54] = nil;
        end;
    end);
    u54.Activated:Connect(function() -- Line: 312
        -- upvalues: UserInputService (ref), tryCrush (ref), u54 (copy)
        if string.find(UserInputService:GetLastInputType().Name, "Gamepad") then
            return;
        end;

        tryCrush(u54);
    end);
    u54.Equipped:Connect(function() -- Line: 319
        -- upvalues: kartOf (ref), LocalPlayer (ref), u54 (copy)
        local v55 = kartOf(LocalPlayer.UserId);

        if v55 and (v55:GetAttribute("Boulder") and u54.Parent == LocalPlayer.Character) then
            task.defer(function() -- Line: 322
                -- upvalues: LocalPlayer (ref)
                local v56 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");

                if v56 then
                    v56:UnequipTools();
                end;
            end);
        end;
    end);
end;

CollectionService:GetInstanceAddedSignal("RainbowGem"):Connect(function(p57) -- Line: 332
    -- upvalues: trackGem (copy)
    task.spawn(trackGem, p57);
end);

for _, v in CollectionService:GetTagged("RainbowGem") do
    task.spawn(trackGem, v);
end;

UserInputService.InputBegan:Connect(function(p58) -- Line: 339
    -- upvalues: ButtonX (copy), UserInputService (copy), LocalPlayer (copy), tryCrush (copy)
    if p58.KeyCode ~= ButtonX or UserInputService:GetFocusedTextBox() then
        return;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Tool");
    end;

    if Character and Character:GetAttribute("RainbowGem") then
        tryCrush(Character);
    end;
end);

require(KartShared:WaitForChild("ItemUse")).handlers.RainbowGem = function(p59) -- Line: 350
    -- upvalues: u15 (copy), tryCrush (copy)
    if not u15[p59] then
        return false;
    end;

    tryCrush(p59);

    return true;
end;

local u60 = {};

local function makeAura(p61) -- Line: 360
    -- upvalues: StarAura (copy), Folder (copy)
    local HumanoidRootPart = p61:FindFirstChild("HumanoidRootPart");

    if not HumanoidRootPart then
        return nil, {};
    end;

    local v62 = StarAura:Clone();
    v62.CFrame = HumanoidRootPart.CFrame;
    local WeldConstraint = Instance.new("WeldConstraint");
    WeldConstraint.Part0 = HumanoidRootPart;
    WeldConstraint.Part1 = v62;
    WeldConstraint.Parent = v62;
    v62.Parent = Folder;
    local v63 = {};

    for _, descendant in v62:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            table.insert(v63, descendant);
            descendant:Emit(descendant:GetAttribute("EmitCount") or 20);
        end;
    end;

    return v62, v63;
end;

local function makeHighlight(p64) -- Line: 382
    -- upvalues: Folder (copy)
    local Highlight = Instance.new("Highlight");
    Highlight.Name = "StarGlow";
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.FillTransparency = 1;
    Highlight.OutlineTransparency = 1;
    Highlight.Adornee = p64;
    Highlight.Parent = Folder;

    return Highlight;
end;

local function starSound(p65) -- Line: 393
    -- upvalues: KartSfx (copy)
    local Root = p65:FindFirstChild("Root");

    if Root then
        Root = KartSfx.loop("RainbowGemLoop", Root, 0.8, {
            life = p65
        });
    end;

    return Root;
end;

local function fadeStarSound(p66, p67) -- Line: 398
    if p66.sound then
        p66.sound.stop((math.max(p67, 0.05)));
        p66.sound = nil;
    end;
end;

local function startStar(p68) -- Line: 405
    -- upvalues: Players (copy), Folder (copy), LocalPlayer (copy), makeAura (copy), KartConfig (copy), KartSfx (copy), u8 (ref), u9 (ref), ScreenFlash (copy)
    local PlayerByUserId = Players:GetPlayerByUserId(p68:GetAttribute("OwnerUserId") or 0);
    local v69 = {
        blink = 0
    };
    local v70 = {};
    local Highlight = Instance.new("Highlight");
    Highlight.Name = "StarGlow";
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.FillTransparency = 1;
    Highlight.OutlineTransparency = 1;
    Highlight.Adornee = p68;
    Highlight.Parent = Folder;
    v70[1] = Highlight;
    v69.highlights = v70;
    v69.mine = PlayerByUserId == LocalPlayer;

    if PlayerByUserId and PlayerByUserId.Character then
        local highlights = v69.highlights;
        local Character = PlayerByUserId.Character;
        local Highlight2 = Instance.new("Highlight");
        Highlight2.Name = "StarGlow";
        Highlight2.DepthMode = Enum.HighlightDepthMode.Occluded;
        Highlight2.FillTransparency = 1;
        Highlight2.OutlineTransparency = 1;
        Highlight2.Adornee = Character;
        Highlight2.Parent = Folder;
        table.insert(highlights, Highlight2);
        local v71, v72 = makeAura(PlayerByUserId.Character);
        v69.aura = v71;
        v69.auraEmitters = v72;
    end;

    local Root = p68:FindFirstChild("Root");

    if Root then
        local PointLight = Instance.new("PointLight");
        PointLight.Name = "StarLight";
        PointLight.Range = KartConfig.StarLightRange;
        PointLight.Brightness = KartConfig.StarLightBrightness;
        PointLight.Parent = Root;
        v69.light = PointLight;
    end;

    local Root2 = p68:FindFirstChild("Root");

    if Root2 then
        Root2 = KartSfx.loop("RainbowGemLoop", Root2, 0.8, {
            life = p68
        });
    end;

    v69.sound = Root2;

    if v69.mine then
        u8 = true;
        local table_clone_ret = table.clone(KartConfig.StarPulse);
        table_clone_ret.Rainbow = true;
        table_clone_ret.RainbowSpeed = KartConfig.StarHueSpeed;
        u9 = ScreenFlash.startPulse(table_clone_ret);
    end;

    return v69;
end;

local function removeStar(p73) -- Line: 428
    -- upvalues: u8 (ref), ScreenFlash (copy), KartConfig (copy), u9 (ref)
    if p73.sound then
        p73.sound.stop(0.3);
        p73.sound = nil;
    end;

    for _, v in p73.highlights do
        v:Destroy();
    end;

    if p73.light then
        p73.light:Destroy();
    end;

    if p73.aura then
        for _, v in p73.auraEmitters do
            v.Enabled = false;
        end;

        local aura = p73.aura;
        task.delay(0.5, function() -- Line: 441
            -- upvalues: aura (copy)
            aura:Destroy();
        end);
    end;

    if p73.mine and not p73.fading then
        u8 = false;
        ScreenFlash.stopPulse(KartConfig.StarPulse.FadeOut, u9);
        u9 = nil;
    end;
end;

local function updateStars(p74) -- Line: 450
    -- upvalues: Karts (copy), u60 (copy), removeStar (copy), startStar (copy), u8 (ref), ScreenFlash (copy), KartConfig (copy), u9 (ref), KartSfx (copy)
    local ServerTimeNow = workspace:GetServerTimeNow();
    local os_clock_ret = os.clock();

    for _, child in Karts:GetChildren() do
        local Attribute = child:GetAttribute("StarStart");
        local Attribute2 = child:GetAttribute("StarEnd");
        local v75;

        if Attribute == nil or (Attribute2 == nil or Attribute > ServerTimeNow) then
            v75 = false;
        else
            v75 = ServerTimeNow < Attribute2;
        end;

        local v76 = u60[child];

        if v75 and (not v76 or v76.fading) then
            if v76 then
                removeStar(v76);
            end;

            u60[child] = startStar(child);
        elseif not (v75 or (not v76 or v76.fading)) then
            if v76.mine then
                u8 = false;
                ScreenFlash.stopPulse(KartConfig.StarPulse.FadeOut, u9);
                u9 = nil;
                ScreenFlash.flash({
                    Strength = 0.3,
                    FadeIn = 0.05,
                    Hold = 0,
                    FadeOut = 0.5
                });
            end;

            v76.fading = os_clock_ret;

            if v76.sound then
                v76.sound.stop(0.35);
                v76.sound = nil;
            end;

            local Root = child:FindFirstChild("Root");

            if Root then
                KartSfx.play("RainbowGemEnd", Root);
            end;
        end;
    end;

    local Color3_fromHSV_ret = Color3.fromHSV(os_clock_ret * KartConfig.StarHueSpeed % 1, 0.85, 1);

    for i, v in u60 do
        local v77 = 1;

        if i.Parent then
            if v.fading then
                v77 = 1 - (os_clock_ret - v.fading) / 0.35;
            else
                local v78 = (i:GetAttribute("StarEnd") or ServerTimeNow) - ServerTimeNow;

                if v78 < KartConfig.StarBlinkTime then
                    v.blink = v.blink + p74 * (4 + 10 * (1 - v78 / KartConfig.StarBlinkTime));
                    v77 = v.blink % 1 > 0.5 and 0.2 or v77;
                end;

                if v78 < 0.5 then
                    if v.sound then
                        v.sound.stop((math.max(v78, 0.05)));
                        v.sound = nil;
                    end;
                elseif not v.sound then
                    local Root = i:FindFirstChild("Root");

                    if Root then
                        Root = KartSfx.loop("RainbowGemLoop", Root, 0.8, {
                            life = i
                        });
                    end;

                    v.sound = Root;
                end;
            end;
        else
            v77 = 0;
        end;

        if v77 <= 0 then
            removeStar(v);
            u60[i] = nil;
        else
            local v79 = v;

            for _, v2 in v.highlights do
                v2.FillColor = Color3_fromHSV_ret;
                v2.FillTransparency = 1 - (1 - KartConfig.StarFillTransparency) * v77;
            end;

            if v79.light then
                v79.light.Color = Color3_fromHSV_ret;
                v79.light.Brightness = KartConfig.StarLightBrightness * v77;
            end;

            if v79.auraEmitters then
                local v80 = v77 >= 0.5;

                for _, v2 in v79.auraEmitters do
                    v2.Enabled = v80;
                end;
            end;
        end;
    end;
end;

RunService.RenderStepped:Connect(function(p81) -- Line: 522
    -- upvalues: u15 (copy), paint (copy), KartConfig (copy), updateStars (copy), updateScreen (copy)
    local os_clock_ret = os.clock();

    for i, v in u15 do
        if not v.crushing and i:IsDescendantOf(workspace) then
            paint(v.look, os_clock_ret * KartConfig.GemHueSpeed + v.hueOffset, 1);
        end;
    end;

    updateStars(p81);
    updateScreen(p81);
end);