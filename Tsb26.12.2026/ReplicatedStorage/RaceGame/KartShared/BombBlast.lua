-- ModuleScript: BombBlast
-- Path: ReplicatedStorage/RaceGame/KartShared/BombBlast

-- Decompiled with Potassium's decompiler.

local Debris = game:GetService("Debris");
local Lighting = game:GetService("Lighting");
local Players = game:GetService("Players");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local VFXPlayback = require(KartShared:WaitForChild("VFXPlayback"));
local NoiseExplosion = require(KartShared:WaitForChild("NoiseExplosion"));
local MovieeRockDebri = require(KartShared:WaitForChild("MovieeRockDebri"));
local CameraShake = require(KartShared:WaitForChild("CameraShake"));
local ScreenFlash = require(KartShared:WaitForChild("ScreenFlash"));
local EffectBudget = require(KartShared:WaitForChild("EffectBudget"));
local RocketExplosion = RaceGame:WaitForChild("BombAssets"):WaitForChild("RocketExplosion");
local u1 = {
    CONFIG = {
        Variety = 1,
        Fireball = 0.75,
        Pillar = true,
        PillarScale = 0.17,
        PillarLife = 0.6,
        PillarUpright = 1.2,
        ExplosionLife = 3,
        Flash = {
            Brightness = 18,
            Range = 48,
            Time = 0.5,
            Color = Color3.fromRGB(255, 190, 110)
        }
    }
};
local CONFIG = u1.CONFIG;
local Random_new_ret = Random.new();

function u1.folder() -- Line: 34
    local BombBlastEffects = workspace:FindFirstChild("BombBlastEffects");

    if not BombBlastEffects then
        BombBlastEffects = Instance.new("Folder");
        BombBlastEffects.Name = "BombBlastEffects";
        BombBlastEffects.Parent = workspace;
    end;

    return BombBlastEffects;
end;

local function pillar(p2, p3, p4, p5, p6, p7) -- Line: 44
    -- upvalues: RocketExplosion (copy), CONFIG (copy), KartConfig (copy), Random_new_ret (copy), u1 (copy), VFXPlayback (copy)
    local v8 = RocketExplosion:Clone();
    v8:ScaleTo(CONFIG.PillarScale * p4 * p7(-0.35, 0.45));
    local v9 = CONFIG.PillarLife * p5 * KartConfig.BombBlastParticleLife * p7(-0.3, 0.35);
    local PrimaryPart = v8.PrimaryPart;
    local Ground = PrimaryPart:FindFirstChild("Ground", true);
    local v10 = not (Ground and Ground:IsA("Attachment")) and Vector3.new(0, 0, 0) or PrimaryPart.CFrame:PointToObjectSpace(Ground.WorldPosition);
    local v11 = Random_new_ret:NextNumber(0, 6.283185307179586);
    local v12 = p3 + Vector3.new(0, 1, 0) * CONFIG.PillarUpright;
    local math_cos_ret = math.cos(v11);
    local math_sin_ret = math.sin(v11);
    local v13 = v12 + Vector3.new(math_cos_ret, 0, math_sin_ret) * (Random_new_ret:NextNumber(0, 0.6) * p6);
    local v14 = v13.Magnitude <= 0.001 and Vector3.new(0, 1, 0) or v13.Unit;
    local v15 = v14:Cross(Vector3.new(0, 0, 1));

    if v15.Magnitude < 0.1 then
        v15 = v14:Cross(Vector3.new(1, 0, 0));
    end;

    local v16 = CFrame.fromMatrix(Vector3.new(0, 0, 0), v14, v15.Unit) * CFrame.Angles(Random_new_ret:NextNumber(0, 6.283185307179586), 0, 0);
    v8:PivotTo(v16 + (p2 - v16:VectorToWorldSpace(v10)));

    for _, descendant in v8:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * v9, descendant.Lifetime.Max * v9);
            local Attribute = descendant:GetAttribute("EmitDuration");

            if typeof(Attribute) == "number" then
                descendant:SetAttribute("EmitDuration", Attribute * v9);
            end;
        end;
    end;

    v8.Parent = u1.folder();
    VFXPlayback.PlayAttachment(v8, CONFIG.ExplosionLife * p5);
end;

local function flash(p17, p18, p19) -- Line: 76
    -- upvalues: CONFIG (copy), u1 (copy), TweenService (copy), Debris (copy)
    local Flash = CONFIG.Flash;
    local Part = Instance.new("Part");
    Part.Name = "BombBlastFlash";
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Position = p17 + p18 * 2;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Flash.Color;
    PointLight.Brightness = Flash.Brightness;
    PointLight.Range = Flash.Range;
    PointLight.Shadows = false;
    PointLight.Parent = Part;
    Part.Parent = u1.folder();
    TweenService:Create(PointLight, TweenInfo.new(Flash.Time * p19, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0
    }):Play();
    Debris:AddItem(Part, Flash.Time * p19 + 0.1);
end;

local u20 = nil;
local u21 = {};
local u22 = nil;

local function gradeLevel(p23, p24) -- Line: 99
    -- upvalues: KartConfig (copy)
    local BombBlastGrade = KartConfig.BombBlastGrade;

    if p23 < BombBlastGrade.FadeIn then
        return p24 * p23 / BombBlastGrade.FadeIn;
    end;

    local v25 = p23 - (BombBlastGrade.FadeIn + BombBlastGrade.Hold);

    if v25 < 0 then
        return p24;
    end;

    local v26 = 1 - math.clamp(v25 / BombBlastGrade.FadeOut, 0, 1);

    return p24 * v26 * v26;
end;

local function updateGrade() -- Line: 112
    -- upvalues: KartConfig (copy), u21 (copy), u20 (ref), u22 (ref)
    local BombBlastGrade = KartConfig.BombBlastGrade;
    local os_clock_ret = os.clock();
    local v27 = 0;

    for i = #u21, 1, -1 do
        local v28 = os_clock_ret - u21[i].start;
        local v29;

        if BombBlastGrade.FadeIn + BombBlastGrade.Hold + BombBlastGrade.FadeOut <= v28 then
            table.remove(u21, i);
            v29 = i;
        else
            local strength = u21[i].strength;
            local BombBlastGrade2 = KartConfig.BombBlastGrade;

            if v28 < BombBlastGrade2.FadeIn then
                strength = strength * v28 / BombBlastGrade2.FadeIn;
            else
                local v30 = v28 - (BombBlastGrade2.FadeIn + BombBlastGrade2.Hold);

                if v30 >= 0 then
                    local v31 = 1 - math.clamp(v30 / BombBlastGrade2.FadeOut, 0, 1);
                    strength = strength * v31 * v31;
                end;
            end;

            v27 = math.max(v27, strength);
            v29 = i;
        end;
    end;

    if #u21 == 0 then
        u20:Destroy();
        u20 = nil;
        u22:Disconnect();
        u22 = nil;

        return;
    end;

    u20.TintColor = Color3.new(1, 1, 1):Lerp(BombBlastGrade.Tint, v27);
    u20.Brightness = BombBlastGrade.Brightness * v27;
    u20.Contrast = BombBlastGrade.Contrast * v27;
    u20.Saturation = BombBlastGrade.Saturation * v27;
end;

local function viewShare(p32) -- Line: 137
    -- upvalues: KartConfig (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return 0;
    end;

    local v33 = KartConfig.BombBlastViewRange[1];
    local Magnitude = (workspace_CurrentCamera.CFrame.Position - p32).Magnitude;
    local v34 = (Magnitude - v33) / math.max(KartConfig.BombBlastViewRange[2] - v33, 1);
    local v35 = 1 - math.clamp(v34, 0, 1);
    local _, v36 = workspace_CurrentCamera:WorldToViewportPoint(p32);

    if v33 < Magnitude and not v36 then
        v35 = v35 * KartConfig.BombBlastBehindShare;
    end;

    return v35;
end;

local function screenBurst(p37) -- Line: 152
    -- upvalues: viewShare (copy), KartConfig (copy), ScreenFlash (copy), u21 (copy), u20 (ref), Lighting (copy), u22 (ref), RunService (copy), updateGrade (copy)
    local v38 = viewShare(p37);

    if v38 < 0.02 then
        return;
    end;

    if KartConfig.BombBlastVignette then
        local table_clone_ret = table.clone(KartConfig.BombBlastVignette);
        table_clone_ret.Strength = (table_clone_ret.Strength or 0.7) * v38;
        ScreenFlash.flash(table_clone_ret);
    end;

    if KartConfig.BombBlastGrade then
        local v39 = {
            start = os.clock(),
            strength = v38
        };
        table.insert(u21, v39);

        if not u20 then
            u20 = Instance.new("ColorCorrectionEffect");
            u20.Name = "BombBlastGrade";
            u20.Parent = Lighting;
        end;

        if not u22 then
            u22 = RunService.RenderStepped:Connect(updateGrade);
        end;

        updateGrade();
    end;
end;

local function whereYouAre() -- Line: 176
    -- upvalues: Players (copy)
    local v40 = Players.LocalPlayer and Players.LocalPlayer.Character;

    if v40 then
        v40 = v40:FindFirstChild("HumanoidRootPart") or v40.PrimaryPart;
    end;

    if v40 then
        return v40.Position;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.CFrame.Position;
    end;

    return workspace_CurrentCamera;
end;

local function closeShake(p41) -- Line: 186
    -- upvalues: KartConfig (copy), Players (copy), CameraShake (copy)
    local BombBlastCloseShake = KartConfig.BombBlastCloseShake;
    local v42;

    if BombBlastCloseShake then
        local v43 = Players.LocalPlayer and Players.LocalPlayer.Character;

        if v43 then
            v43 = v43:FindFirstChild("HumanoidRootPart") or v43.PrimaryPart;
        end;

        if v43 then
            v42 = v43.Position;
        else
            v42 = workspace.CurrentCamera;

            if v42 then
                v42 = v42.CFrame.Position;
            end;
        end;
    else
        v42 = BombBlastCloseShake;
    end;

    if not v42 then
        return;
    end;

    local v44 = ((v42 - p41).Magnitude - BombBlastCloseShake.Full) / math.max(BombBlastCloseShake.Range - BombBlastCloseShake.Full, 1);
    local v45 = 1 - math.clamp(v44, 0, 1);

    if v45 <= 0 then
        return;
    end;

    local table_clone_ret = table.clone(BombBlastCloseShake);
    table_clone_ret.Full = nil;
    table_clone_ret.Range = nil;
    table_clone_ret.Amplitude = BombBlastCloseShake.Amplitude * v45;
    CameraShake.add(table_clone_ret);
end;

function u1.explode(p46: vector, p47: vector?, p48: boolean?, p49: table?) -- Line: 203
    -- upvalues: KartConfig (copy), CONFIG (copy), Random_new_ret (copy), CameraShake (copy), closeShake (copy), screenBurst (copy), EffectBudget (copy), NoiseExplosion (copy), u1 (copy), MovieeRockDebri (copy), pillar (copy), flash (copy)
    local v50 = (typeof(p47) ~= "Vector3" or p47.Magnitude <= 0.001) and Vector3.new(0, 1, 0) or p47.Unit;
    local BombBlastLife = KartConfig.BombBlastLife;
    local math_clamp_ret = math.clamp(CONFIG.Variety, 0, 1);

    local function some(p51, p52) -- Line: 208
        -- upvalues: Random_new_ret (ref), math_clamp_ret (copy)
        return 1 + Random_new_ret:NextNumber(p51, p52) * math_clamp_ret;
    end;

    local v53 = KartConfig.BombBlastScale * (1 + Random_new_ret:NextNumber(-0.2, 0.25) * math_clamp_ret);

    if KartConfig.BombBlastShake then
        local table_clone_ret = table.clone(KartConfig.BombBlastShake);
        table_clone_ret.Position = p46;
        CameraShake.add(table_clone_ret);
    end;

    closeShake(p46);
    local success, result = pcall(screenBurst, p46 + v50 * 3);

    if not success then
        warn("[BombBlast] the screen burst didn\'t play: " .. tostring(result));
    end;

    local v54 = not EffectBudget.near(p46, KartConfig.BombBlastDrawRange) and "heard" or (not EffectBudget.near(p46, KartConfig.BombBlastFullRange) and "plain" or (not EffectBudget.claim("BombBlast", KartConfig.BombBlastsAtOnce[EffectBudget.low() and 2 or 1], KartConfig.BombBlastBusy) and "plain" or nil));
    local v55;

    if CONFIG.Fireball > 0 then
        local v56;
        v55, v56 = pcall(NoiseExplosion.play, p46, CONFIG.Fireball * v53, v50, math_clamp_ret, BombBlastLife, KartConfig.BombBlastParticleLife, v54);

        if not v55 then
            warn("[BombBlast] the fireball didn\'t play: " .. tostring(v56));
        end;
    else
        v55 = false;
    end;

    if v54 == "heard" then
        return;
    end;

    if p48 and (KartConfig.BombCraterRadius > 0 and not v54) then
        local v57 = { u1.folder() };

        for _, v in p49 or {} do
            table.insert(v57, v);
        end;

        local NoiseExplosionFx = workspace:FindFirstChild("NoiseExplosionFx");

        if NoiseExplosionFx then
            table.insert(v57, NoiseExplosionFx);
        end;

        local KartCrater = MovieeRockDebri.KartCrater;
        local v58 = {
            Position = p46,
            Radius = KartConfig.BombCraterRadius * (1 + Random_new_ret:NextNumber(-0.15, 0.15) * math_clamp_ret),
            ChunkScale = KartConfig.BombCraterChunk,
            IgnoreList = v57,
            LifeTime = KartConfig.BombCraterLifetime
        };
        local success2, result2 = pcall(KartCrater, v58);

        if not success2 then
            warn("[BombBlast] the crater didn\'t appear: " .. tostring(result2));
        end;
    end;

    if CONFIG.Pillar then
        local success2, result2 = pcall(pillar, p46, v50, v53, BombBlastLife, math_clamp_ret, some);

        if not success2 then
            warn("[BombBlast] the pillar of fire didn\'t play: " .. tostring(result2));
        end;
    end;

    if not v55 then
        flash(p46, v50, BombBlastLife);
    end;
end;

return u1;