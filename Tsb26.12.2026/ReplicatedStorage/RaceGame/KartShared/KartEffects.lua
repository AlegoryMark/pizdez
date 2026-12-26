-- ModuleScript: KartEffects
-- Path: ReplicatedStorage/RaceGame/KartShared/KartEffects

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local TweenService = game:GetService("TweenService");
local KartSfx = require(script.Parent:WaitForChild("KartSfx"));
local KartConfig = require(script.Parent:WaitForChild("KartConfig"));
local RocketStart = require(script.Parent:WaitForChild("RocketStart"));
local KartBoostBurst = RaceGame:WaitForChild("KartBoostBurst");
local u1 = {
    TierColors = {
        [0] = Color3.fromRGB(235, 235, 235),
        [1] = Color3.fromRGB(255, 90, 35),
        [2] = Color3.fromRGB(30, 170, 255),
        [3] = Color3.fromRGB(255, 30, 200),
        [4] = Color3.fromRGB(255, 255, 255),
        [5] = Color3.fromRGB(35, 255, 50),
        [6] = Color3.fromRGB(255, 255, 255),
        [7] = Color3.fromRGB(255, 200, 60)
    }
};
local u2 = {
    [1] = "DriftTier1",
    [2] = "DriftTier2",
    [3] = "DriftTier3",
    Start = "StartCharge"
};
local u3 = {
    [5] = 0.65,
    [6] = 1,
    [7] = 0.65
};
local u4 = {
    [6] = KartConfig.CookieBoostPitch
};
local u5 = { "Left", "Right" };
local Color3_fromRGB_ret = Color3.fromRGB(215, 205, 215);
local u6 = {};

local function stateOf(u7) -- Line: 49
    -- upvalues: u6 (copy)
    local v8 = u6[u7];

    if not v8 then
        v8 = {
            drifting = false,
            tier = 0,
            boostTier = 0
        };
        u6[u7] = v8;
        u7.AncestryChanged:Connect(function() -- Line: 54
            -- upvalues: u7 (copy), u6 (ref)
            if not u7:IsDescendantOf(game) then
                u6[u7] = nil;
            end;
        end);
    end;

    return v8;
end;

local function isOurs(p9) -- Line: 63
    -- upvalues: Players (copy)
    local Attribute = p9:GetAttribute("OwnerUserId");

    return Attribute == nil and true or Attribute == Players.LocalPlayer.UserId;
end;

local function boostLookOf(p10) -- Line: 68
    -- upvalues: Players (copy), KartConfig (copy)
    local Attribute = p10:GetAttribute("OwnerUserId");

    if Attribute == nil and true or Attribute == Players.LocalPlayer.UserId then
        return KartConfig.BoostLook.Own;
    end;

    return KartConfig.BoostLook.Others;
end;

local u11 = setmetatable({}, {
    __mode = "k"
});

local function tierEmitters(p12, p13) -- Line: 73
    -- upvalues: u11 (copy), u5 (copy), u2 (copy)
    local v14 = u11[p12];

    if v14 and v14[p13] then
        return v14[p13];
    end;

    local v15 = {};

    for _, v in u5 do
        local v16 = p12:FindFirstChild(u2[p13] .. v);

        if v16 then
            for _, child in v16:GetChildren() do
                if child:IsA("ParticleEmitter") then
                    table.insert(v15, child);
                end;
            end;
        end;
    end;

    local v17;

    if p13 == "Start" and #v15 > 0 then
        v17 = p12.Parent and p12.Parent:FindFirstChild("StartSpecks", true);
    else
        v17 = false;
    end;

    if v17 then
        table.insert(v15, v17);
    end;

    if #v15 > 0 then
        if not v14 then
            v14 = {};
            u11[p12] = v14;
        end;

        v14[p13] = v15;
    end;

    return v15;
end;

local function tierLights(p18, p19, p20) -- Line: 103
    -- upvalues: u5 (copy), u2 (copy), u1 (copy), KartConfig (copy)
    local v21 = {};

    for _, v in u5 do
        local v22 = p18:FindFirstChild(u2[p19] .. v);
        local v23;

        if v22 then
            v23 = v22:FindFirstChild("DriftLight");
        else
            v23 = v22;
        end;

        if v22 and (not v23 and p20) then
            v23 = Instance.new("PointLight");
            v23.Name = "DriftLight";
            local v24;

            if p19 == "Start" then
                v24 = KartConfig.RocketStartBoostTier;
            else
                v24 = p19;
            end;

            v23.Color = u1.TierColors[v24];
            v23.Range = 7;
            v23.Brightness = 1.5;
            v23.Shadows = false;
            v23.Enabled = false;
            v23.Parent = v22;
        end;

        if v23 then
            table.insert(v21, v23);
        end;
    end;

    return v21;
end;

local u25 = {};
local u26 = nil;

local function blendGlow(p27, p28, p29) -- Line: 128
    -- upvalues: Color3_fromRGB_ret (copy), KartConfig (copy)
    if p27 == p28 then
        return p28;
    end;

    return p27:Lerp(p28, p29):Lerp(Color3_fromRGB_ret, KartConfig.DriftGlow.ColorFadePale * 4 * p29 * (1 - p29));
end;

local function stepGlows(p30) -- Line: 135
    -- upvalues: KartConfig (copy), u25 (copy), Color3_fromRGB_ret (copy), u26 (ref)
    local DriftGlow = KartConfig.DriftGlow;
    local v31 = false;

    for i, v in u25 do
        if i.Parent then
            if not v.still then
                v.progress = math.min(v.progress + p30 / v.time, 1);
                local v32 = v.progress * v.progress * (3 - 2 * v.progress);
                v.level = v.fromLevel + (v.toLevel - v.fromLevel) * v32;
                local v33;

                if v.progress == 1 then
                    v33 = v.toColor;
                else
                    local fromColor = v.fromColor;
                    v33 = v.toColor;

                    if fromColor ~= v33 then
                        v33 = fromColor:Lerp(v33, v32):Lerp(Color3_fromRGB_ret, KartConfig.DriftGlow.ColorFadePale * 4 * v32 * (1 - v32));
                    end;
                end;

                v.color = v33;
                v.flare = math.max(v.flare - p30 / 0.5, 0);
                local v34 = math.min((1 - v.flare) / 0.25, 1) * v.flare;
                local v35 = v.level * DriftGlow.Strength * (1 + DriftGlow.Flare * v34);

                if v.throb then
                    v.throb = v.throb + p30;
                    local RocketStartGlow = KartConfig.RocketStartGlow;
                    v35 = v35 * (1 - RocketStartGlow.Throb * (0.5 - math.cos(v.throb * RocketStartGlow.ThrobSpeed * 2 * 3.141592653589793) * 0.5));
                end;

                local v36;

                if v.progress == 1 and v.flare == 0 then
                    v36 = not v.throb;
                else
                    v36 = false;
                end;

                v.still = v36;
                local v37 = i;
                local v38 = v;

                for _, v2 in v.parts do
                    v2.part.Color = v38.color;
                    v2.part.Transparency = 1 - math.min(v2.glow * v35, 1);
                end;

                if v38.still and v38.toLevel == 0 then
                    u25[v37] = nil;
                elseif not v38.still then
                    v31 = true;
                end;
            end;
        else
            u25[i] = nil;
        end;
    end;

    if not v31 then
        u26:Disconnect();
        u26 = nil;
    end;
end;

local function wakeGlow(p39) -- Line: 175
    -- upvalues: u26 (ref), RunService (copy), stepGlows (copy)
    p39.still = false;

    if not u26 then
        u26 = RunService.RenderStepped:Connect(stepGlows);
    end;
end;

local function setGlow(p40, p41, p42, p43) -- Line: 182
    -- upvalues: KartConfig (copy), u25 (copy), RocketStart (copy), u26 (ref), RunService (copy), stepGlows (copy)
    local DriftGlow = KartConfig.DriftGlow;
    local RocketStartGlow = KartConfig.RocketStartGlow;
    local v44 = u25[p40];
    local v45 = p41 ~= nil and true or p42 ~= nil;

    if not v44 then
        local v46;

        if v45 then
            v46 = p40:FindFirstChild("DriftGlow");
        else
            v46 = v45;
        end;

        if not v46 then
            return;
        end;

        local v47 = {};

        for _, child in v46:GetChildren() do
            local Attribute = child:GetAttribute("Glow");

            if Attribute then
                table.insert(v47, {
                    part = child,
                    glow = Attribute
                });
            end;
        end;

        v44 = {
            level = 0,
            toLevel = 0,
            flare = 0,
            still = true,
            parts = v47
        };
        u25[p40] = v44;
    end;

    local v48, v49, v50;

    if p42 then
        v48 = p42 == RocketStart.Perfect and 1 or RocketStartGlow.Good;
        v49 = RocketStartGlow.Color;
        v50 = RocketStartGlow.FadeIn;
    elseif p41 then
        v48 = p41 ~= 0 and 1 or DriftGlow.Uncharged;
        v49 = DriftGlow.Colors[p41];

        if v44.level > 0 then
            v50 = DriftGlow.ColorFade;
        else
            v50 = DriftGlow.FadeIn;
        end;
    else
        v48 = 0;
        v49 = v44.color or v44.toColor;

        if p43 == KartConfig.RocketStartBoostTier then
            v50 = RocketStartGlow.FadeOut;
        else
            v50 = DriftGlow.FadeOut;
        end;
    end;

    local v51 = p42 == RocketStart.Perfect and (v44.throb or 0) or nil;

    if v48 ~= v44.toLevel or v45 and v49 ~= v44.toColor or v51 ~= v44.throb then
        local v52;

        if v44.level > 0 then
            v52 = v44.color;
        else
            v52 = v49;
        end;

        v44.fromLevel = v44.level;
        v44.fromColor = v52;
        v44.toLevel = v48;
        v44.toColor = v49;
        local math_max_ret = math.max(v50, 0.01);
        v44.progress = 0;
        v44.time = math_max_ret;
        v44.throb = v51;
        v44.still = false;

        if not u26 then
            u26 = RunService.RenderStepped:Connect(stepGlows);
        end;
    end;
end;

local function flareGlow(p53) -- Line: 219
    -- upvalues: u25 (copy), u26 (ref), RunService (copy), stepGlows (copy)
    local v54 = u25[p53];

    if v54 then
        v54.flare = 1;
        v54.still = false;

        if not u26 then
            u26 = RunService.RenderStepped:Connect(stepGlows);
        end;
    end;
end;

local function burstCount(p55) -- Line: 227
    local Attribute = p55:GetAttribute("EmitCount");

    if typeof(Attribute) == "number" then
        local math_round_ret = math.round(Attribute);

        return math.max(0, math_round_ret);
    end;

    local v56 = p55.Rate * (p55:GetAttribute("EmitDuration") or 0);

    return math.ceil(v56);
end;

local function fire(u57, p58) -- Line: 235
    local v59 = (u57:GetAttribute("EmitDelay") or 0) / p58;
    local u60 = (u57:GetAttribute("EmitDuration") or 0) / p58;
    u57.TimeScale = u57.TimeScale * p58;

    local function go() -- Line: 239
        -- upvalues: u57 (copy), u60 (copy)
        if not u57.Parent then
            return;
        end;

        local Attribute = u57:GetAttribute("EmitCount");
        local v61;

        if typeof(Attribute) == "number" then
            local math_round_ret = math.round(Attribute);
            v61 = math.max(1, math_round_ret);
        else
            v61 = 1;
        end;

        u57:Emit(v61);

        if u60 > 0 then
            u57.Enabled = true;
            task.delay(u60, function() -- Line: 247
                -- upvalues: u57 (ref)
                u57.Enabled = false;
            end);
        end;
    end;

    if v59 > 0 then
        task.delay(v59, go);
    else
        go();
    end;

    return v59 + u60 + u57.Lifetime.Max / p58;
end;

local u62 = nil;

local function getEffectsFolder() -- Line: 261
    -- upvalues: u62 (ref)
    if not (u62 and u62.Parent) then
        u62 = Instance.new("Folder");
        u62.Name = "KartBoostEffects";
        u62.Parent = workspace;
    end;

    return u62;
end;

local function easing(u63) -- Line: 270
    local success, result = pcall(function() -- Line: 271
        -- upvalues: u63 (copy)
        return Enum.EasingStyle[u63:GetAttribute("EasingStyle")];
    end);
    local success2, result2 = pcall(function() -- Line: 274
        -- upvalues: u63 (copy)
        return Enum.EasingDirection[u63:GetAttribute("EasingDirection")];
    end);
    local v64 = success and result and result or Enum.EasingStyle.Quad;

    if success2 and result2 then
        return v64, result2;
    end;

    return v64, Enum.EasingDirection.Out;
end;

local function meshTime(p65) -- Line: 280
    local Attribute = p65:GetAttribute("Lifetime");

    if typeof(Attribute) == "number" and Attribute > 0 then
        return Attribute;
    end;

    local Attribute2 = p65:GetAttribute("EffectDuration");

    if typeof(Attribute2) == "NumberRange" and Attribute2.Max > 0 then
        return Attribute2.Min + math.random() * (Attribute2.Max - Attribute2.Min);
    end;

    local Attribute3 = p65:GetAttribute("Duration");

    return (typeof(Attribute3) ~= "number" or Attribute3 <= 0) and 0.5 or Attribute3;
end;

local function pick(p66) -- Line: 296
    if typeof(p66) == "NumberRange" then
        return p66.Min + math.random() * (p66.Max - p66.Min);
    end;

    return typeof(p66) ~= "number" and 0 or p66;
end;

local function lerp(p67, p68) -- Line: 303
    return p67 + math.random() * (p68 - p67);
end;

local function placeOf(p69, p70, p71) -- Line: 307
    local Attribute = p69:GetAttribute("EmitterOffset");

    if typeof(Attribute) ~= "CFrame" then
        local v72 = p70:GetAttribute("SledOffset") or CFrame.identity;

        return v72, p71:GetAttribute("SledOffset") or v72;
    end;

    local Attribute2 = p69:GetAttribute("Offset");
    local v73;

    if typeof(Attribute2) == "Vector3" then
        v73 = CFrame.new(Attribute2);
    else
        v73 = CFrame.identity;
    end;

    local CFrame_Angles = CFrame.Angles;
    local Attribute3 = p69:GetAttribute("RotationX");
    local v74;

    if typeof(Attribute3) == "NumberRange" then
        v74 = Attribute3.Min + math.random() * (Attribute3.Max - Attribute3.Min);
    else
        v74 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
    end;

    local math_rad_ret = math.rad(v74);
    local Attribute4 = p69:GetAttribute("RotationY");
    local v75;

    if typeof(Attribute4) == "NumberRange" then
        v75 = Attribute4.Min + math.random() * (Attribute4.Max - Attribute4.Min);
    else
        v75 = typeof(Attribute4) ~= "number" and 0 or Attribute4;
    end;

    local math_rad_ret2 = math.rad(v75);
    local Attribute5 = p69:GetAttribute("RotationZ");
    local v76;

    if typeof(Attribute5) == "NumberRange" then
        v76 = Attribute5.Min + math.random() * (Attribute5.Max - Attribute5.Min);
    else
        v76 = typeof(Attribute5) ~= "number" and 0 or Attribute5;
    end;

    local v77 = Attribute * v73 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v76)));
    local Attribute6 = p69:GetAttribute("MinInitRot");
    local Attribute7 = p69:GetAttribute("MaxInitRot");

    if typeof(Attribute6) == "Vector3" and typeof(Attribute7) == "Vector3" then
        local CFrame_Angles2 = CFrame.Angles;
        local X = Attribute6.X;
        local X2 = Attribute7.X;
        local v78 = X + math.random() * (X2 - X);
        local math_rad_ret3 = math.rad(v78);
        local Y = Attribute6.Y;
        local Y2 = Attribute7.Y;
        local v79 = Y + math.random() * (Y2 - Y);
        local math_rad_ret4 = math.rad(v79);
        local Z = Attribute6.Z;
        local Z2 = Attribute7.Z;
        local v80 = Z + math.random() * (Z2 - Z);
        v77 = v77 * CFrame_Angles2(math_rad_ret3, math_rad_ret4, (math.rad(v80)));
    end;

    return v77, v77 * p70.CFrame:ToObjectSpace(p71.CFrame);
end;

local function scaledOut(p81, p82) -- Line: 328
    return p81 - p81.Position + p81.Position * p82;
end;

local function meshPlayer(u83, u84, u85, p86, u87, p88, p89, p90) -- Line: 332
    -- upvalues: placeOf (copy), meshTime (copy), easing (copy), TweenService (copy)
    local Start = u83:FindFirstChild("Start");
    local End = u83:FindFirstChild("End");

    if not (Start and (End and (Start:IsA("BasePart") and End:IsA("BasePart")))) then
        return nil;
    end;

    local v91, v92 = placeOf(u83, Start, End);
    local v93 = v91;
    local u94 = p89 * (v93 - v93.Position + v93.Position * p88);
    local v95 = v92;
    local u96 = p89 * (v95 - v95.Position + v95.Position * p88);
    local u97 = Start.Size * p88;
    local u98 = End.Size * p88;
    local u99 = Start:FindFirstChildOfClass("SpecialMesh");
    local v100 = End:FindFirstChildOfClass("SpecialMesh");
    local u101 = {};

    for _, child in Start:GetChildren() do
        if child:IsA("Decal") then
            local Attribute = child:GetAttribute("Transparency_Start");
            local Attribute2 = child:GetAttribute("Transparency_End");
            local v102 = End:FindFirstChild(child.Name);
            local v103 = {
                decal = child
            };

            if typeof(Attribute) ~= "number" then
                Attribute = child.Transparency;
            end;

            v103.from = Attribute;

            if typeof(Attribute2) ~= "number" then
                Attribute2 = not (v102 and v102:IsA("Decal")) and 1 or v102.Transparency;
            end;

            v103.to = Attribute2;
            table.insert(u101, v103);
            child.Transparency = 1;
        end;
    end;

    local v104, v105;

    if #u101 == 0 then
        v104 = u83:GetAttribute("Part_Transparency_Start") or (u83:GetAttribute("Mesh_StartTransparency") or Start.Transparency);
        v105 = u83:GetAttribute("Part_Transparency_End") or End.Transparency;
    else
        v104 = 1;
        v105 = 1;
    end;

    for _, v in u101 do
        local v106 = 1 - (1 - v.to) * p90;
        v.from = 1 - (1 - v.from) * p90;
        v.to = v106;
    end;

    local u107 = 1 - (1 - v104) * p90;
    local u108 = 1 - (1 - v105) * p90;
    local u109;

    if u99 then
        u109 = u99.Scale * p88;
    else
        u109 = u99;
    end;

    local u110;

    if v100 then
        u110 = v100.Scale * p88;
    else
        u110 = u109;
    end;

    End:Destroy();
    Start.Transparency = 1;
    Start.CFrame = u84.CFrame * u94;
    local u111 = (u83:GetAttribute("EmitDelay") or 0) / p86;
    local u112 = meshTime(u83) / p86;
    local u113, u114 = easing(u83);

    if not (u87 and u83:GetAttribute("GemGlass")) then
        u87 = nil;
    end;

    local u115, u116, u117, u118;

    if u87 then
        u112 = u112 * (u87.Time or 1);
        u115 = u87.Glass or 0.4;
        u116 = u87.Fill or -1;
        u117 = u87.HueSpeed or 1;
        Start.Material = Enum.Material.Glass;
        u118 = Instance.new("Highlight");
        u118.Adornee = Start;
        u118.DepthMode = Enum.HighlightDepthMode.Occluded;
        u118.OutlineTransparency = 1;
        u118.FillTransparency = 1;
        u118.Enabled = false;
        u118.Parent = Start;
    else
        u115 = nil;
        u118 = nil;
        u116 = nil;
        u117 = nil;
    end;

    return function(p119, p120) -- Line: 391
        -- upvalues: u85 (copy), u111 (copy), u112 (ref), u83 (copy), Start (copy), u84 (copy), u94 (ref), TweenService (ref), u113 (copy), u114 (copy), u96 (ref), u97 (copy), u98 (copy), u99 (copy), u109 (copy), u110 (copy), u101 (copy), u87 (copy), u115 (ref), u118 (ref), u116 (ref), u117 (ref), u107 (ref), u108 (ref)
        local v121 = (p119 - u85 - u111) / u112;

        if v121 >= 1 then
            u83:Destroy();

            return false;
        end;

        if p120 then
            return true;
        end;

        if v121 < 0 then
            Start.CFrame = u84.CFrame * u94;

            return true;
        end;

        local Value = TweenService:GetValue(v121, u113, u114);
        Start.CFrame = u84.CFrame * u94:Lerp(u96, Value);
        Start.Size = u97:Lerp(u98, Value);

        if u99 and u109 then
            u99.Scale = u109:Lerp(u110, Value);
        end;

        for _, v in u101 do
            v.decal.Transparency = v.from + (v.to - v.from) * Value;
        end;

        if u87 then
            Start.Transparency = u115 + (1 - u115) * Value;
            u118.Enabled = true;
            u118.FillTransparency = u116 + (1 - u116) * Value;
            u118.FillColor = Color3.fromHSV(p119 * u117 % 1, 0.85, 1);
        elseif #u101 == 0 then
            Start.Transparency = u107 + (u108 - u107) * Value;
        end;

        return true;
    end;
end;

local function fainter(p122, p123) -- Line: 425
    local v124 = {};

    for _, v in p122.Keypoints do
        table.insert(v124, NumberSequenceKeypoint.new(v.Time, 1 - (1 - v.Value) * p123, v.Envelope * p123));
    end;

    return NumberSequence.new(v124);
end;

local u125 = {};

local function burstFor(p126) -- Line: 434
    -- upvalues: u125 (copy), KartBoostBurst (copy), fainter (copy)
    if u125[p126] then
        return u125[p126];
    end;

    local v127 = KartBoostBurst:Clone();
    local v128 = {};

    for _, v in p126.Skip do
        v128[v] = true;
    end;

    local Emitters = v127:FindFirstChild("Emitters");
    local Meshes = v127:FindFirstChild("Meshes");
    local v129 = {};

    for _, v in not Emitters and {} or Emitters:GetDescendants() do
        if v:IsA("ParticleEmitter") then
            local Name = v.Name;
            v129[Name] = (v129[Name] or 0) + 1;

            if v128[Name] or (v129[Name] - 1) % p126.Every ~= 0 then
                v:Destroy();
            else
                v.Transparency = fainter(v.Transparency, p126.Solid);
            end;
        end;
    end;

    for _, v in not Meshes and {} or Meshes:GetChildren() do
        if v128[v.Name] then
            v:Destroy();
        end;
    end;

    if game:IsLoaded() then
        u125[p126] = v127;
    end;

    return v127;
end;

local function gemEmitters(p130, p131) -- Line: 467
    -- upvalues: fainter (copy)
    local v132 = {};

    for _, v in p131.Skip or {} do
        v132[v] = true;
    end;

    local math_max_ret = math.max(p131.Rate or 1, 0);
    local math_clamp_ret = math.clamp(p131.Opacity or 1, 0, 1);

    for _, descendant in p130:GetDescendants() do
        if descendant:IsA("ParticleEmitter") and v132[descendant.Name] then
            descendant:Destroy();
        elseif descendant:IsA("ParticleEmitter") then
            descendant.Rate = descendant.Rate * math_max_ret;
            descendant.LockedToPart = p131.Locked ~= false;

            if math_clamp_ret < 1 then
                descendant.Transparency = fainter(descendant.Transparency, math_clamp_ret);
            end;
        end;
    end;
end;

local function tinted(p133, p134, p135) -- Line: 487
    local math_max_ret = math.max(p133.R, p133.G, p133.B);

    return p133:Lerp(Color3.new(p134.R * math_max_ret, p134.G * math_max_ret, p134.B * math_max_ret), p135);
end;

local function tintBurst(p136, p137, p138) -- Line: 492
    -- upvalues: tinted (copy)
    for _, descendant in p136:GetDescendants() do
        if descendant:IsA("ParticleEmitter") and descendant.Name ~= "Dust" then
            local v139 = {};

            for _, v in descendant.Color.Keypoints do
                table.insert(v139, ColorSequenceKeypoint.new(v.Time, tinted(v.Value, p137, p138)));
            end;

            descendant.Color = ColorSequence.new(v139);
        elseif descendant:IsA("Decal") then
            local Color32 = descendant.Color3;
            local math_max_ret = math.max(Color32.R, Color32.G, Color32.B);
            descendant.Color3 = Color32:Lerp(Color3.new(p137.R * math_max_ret, p137.G * math_max_ret, p137.B * math_max_ret), p138);
        elseif descendant:IsA("BasePart") then
            local Color = descendant.Color;
            local math_max_ret = math.max(Color.R, Color.G, Color.B);
            descendant.Color = Color:Lerp(Color3.new(p137.R * math_max_ret, p137.G * math_max_ret, p137.B * math_max_ret), p138);
        end;
    end;
end;

local function playBurst(p140, p141, p142, p143, p144, p145) -- Line: 511
    -- upvalues: Players (copy), KartConfig (copy), burstFor (copy), KartBoostBurst (copy), u3 (copy), tintBurst (copy), u1 (copy), gemEmitters (copy), meshPlayer (copy), u62 (ref), fire (copy), RunService (copy)
    local Sled = p140:FindFirstChild("Sled");

    if not Sled then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera and (Sled.Position - workspace_CurrentCamera.CFrame.Position).Magnitude > 400 then
        return;
    end;

    local v146;

    if p142 or p143 then
        v146 = nil;
    else
        local Attribute = p140:GetAttribute("OwnerUserId");

        if Attribute == nil and true or Attribute == Players.LocalPlayer.UserId then
            v146 = KartConfig.BoostLook.Own;
        else
            v146 = KartConfig.BoostLook.Others;
        end;
    end;

    local v147;

    if v146 then
        v147 = burstFor(v146);
    else
        v147 = KartBoostBurst;
    end;

    local u148 = v147:Clone();

    if p144 and u3[p144] then
        tintBurst(u148, u1.TierColors[p144], u3[p144]);
    end;

    local v149 = not p145 and 1 or p145.Scale;
    local v150;

    if p145 then
        v150 = CFrame.new(0, p145.Lift, 0);
    else
        v150 = CFrame.identity;
    end;

    local os_clock_ret = os.clock();
    local u151 = {};
    local u152 = 0;
    local Emitters = u148:FindFirstChild("Emitters");

    if Emitters then
        if p143 then
            gemEmitters(Emitters, p143);
        end;

        if v149 ~= 1 then
            Emitters.Size = Emitters.Size * v149;

            for _, descendant in Emitters:GetDescendants() do
                if descendant:IsA("Attachment") then
                    descendant.Position = descendant.Position * v149;
                elseif descendant:IsA("ParticleEmitter") then
                    local v153 = descendant;
                    local v154 = {};

                    for _, v in descendant.Size.Keypoints do
                        table.insert(v154, NumberSequenceKeypoint.new(v.Time, v.Value * v149, v.Envelope * v149));
                    end;

                    v153.Size = NumberSequence.new(v154);
                    v153.Speed = NumberRange.new(v153.Speed.Min * v149, v153.Speed.Max * v149);
                    v153.Acceleration = v153.Acceleration * v149;
                end;
            end;
        end;

        local v155 = Emitters:GetAttribute("SledOffset") or CFrame.identity;
        local u156 = v150 * (v155 - v155.Position + v155.Position * v149);
        Emitters.CFrame = Sled.CFrame * u156;
        table.insert(u151, function(p157, p158) -- Line: 554
            -- upvalues: Emitters (copy), Sled (copy), u156 (copy), os_clock_ret (copy), u152 (ref)
            if not p158 then
                Emitters.CFrame = Sled.CFrame * u156;
            end;

            return os.clock() - os_clock_ret < u152;
        end);
    end;

    local Meshes = u148:FindFirstChild("Meshes");

    if Meshes then
        for _, child in Meshes:GetChildren() do
            local v159 = meshPlayer(child, Sled, os_clock_ret, p141, p142, v149, v150, not v146 and 1 or v146.Solid);

            if v159 then
                table.insert(u151, v159);
            end;
        end;
    end;

    if not (u62 and u62.Parent) then
        u62 = Instance.new("Folder");
        u62.Name = "KartBoostEffects";
        u62.Parent = workspace;
    end;

    u148.Parent = u62;

    if Emitters then
        for _, descendant in Emitters:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                local v160 = fire(descendant, p141);
                u152 = math.max(u152, v160);
            end;
        end;
    end;

    local u161 = nil;
    u161 = RunService.RenderStepped:Connect(function() -- Line: 580
        -- upvalues: Sled (copy), u151 (copy), u161 (ref), u148 (copy)
        local os_clock_ret2 = os.clock();
        local v162 = false;

        if Sled.Parent then
            local workspace_CurrentCamera2 = workspace.CurrentCamera;
            local v163;

            if workspace_CurrentCamera2 == nil then
                v163 = false;
            else
                v163 = (Sled.Position - workspace_CurrentCamera2.CFrame.Position):Dot(workspace_CurrentCamera2.CFrame.LookVector) < -30;
            end;

            for i = #u151, 1, -1 do
                local v164;

                if u151[i](os_clock_ret2, v163) then
                    v164 = i;
                    v162 = true;
                else
                    table.remove(u151, i);
                    v164 = i;
                end;
            end;
        end;

        if not v162 then
            u161:Disconnect();
            u148:Destroy();
        end;
    end);
end;

local u165 = setmetatable({}, {
    __mode = "k"
});

local function tintTrail(p166, p167) -- Line: 605
    -- upvalues: u165 (copy)
    local v168 = u165[p166];

    if not v168 then
        local v169 = 0;

        for _, v in p166.Color.Keypoints do
            v169 = math.max(v169, v.Value.R, v.Value.G, v.Value.B);
        end;

        local v170 = {};

        for _, v in p166.Color.Keypoints do
            local math_max_ret = math.max(v.Value.R, v.Value.G, v.Value.B);
            table.insert(v170, {
                time = v.Time,
                bright = v169 <= 0 and 1 or math_max_ret / v169
            });
        end;

        v168 = {
            shape = v170
        };
        u165[p166] = v168;
    end;

    if v168.color == p167 then
        return;
    end;

    v168.color = p167;
    local v171 = {};

    for _, v in v168.shape do
        local ColorSequenceKeypoint_new = ColorSequenceKeypoint.new;
        local time = v.time;
        local Color3_new_ret = Color3.new();
        table.insert(v171, ColorSequenceKeypoint_new(time, Color3_new_ret:Lerp(p167, v.bright)));
    end;

    p166.Color = ColorSequence.new(v171);
end;

local function showTrail(p172, p173) -- Line: 631
    -- upvalues: tintTrail (copy)
    if not p172 then
        return;
    end;

    if p173 then
        tintTrail(p172, p173);
    end;

    local v174 = p173 ~= nil;

    if p172.Enabled ~= v174 then
        p172.Enabled = v174;
    end;
end;

local u175 = {};
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret.IgnoreWater = true;
local u176 = nil;
local u177 = (-1 / 0);
local u178 = -1;
local u179 = 0;
local u180 = setmetatable({}, {
    __mode = "k"
});

local function toneTrail(p181, p182) -- Line: 658
    -- upvalues: u180 (copy)
    if not u180[p181] then
        u180[p181] = true;
        p181.Brightness = p181.Brightness * p182.TrailBright;
        p181.Lifetime = p181.Lifetime * p182.TrailTime;
        p181.Transparency = NumberSequence.new(1 - p182.TrailSolid, 1);
    end;
end;

local function trailsOf(u183, p184) -- Line: 667
    -- upvalues: u175 (copy), u5 (copy), Players (copy), KartConfig (copy), u180 (copy)
    local v185 = u175[u183];

    if v185 then
        return v185;
    end;

    local u186 = {
        sides = {}
    };

    for _, v in u5 do
        local v187 = p184:FindFirstChild("BoostTrail" .. v);

        if v187 and (v187:IsA("Trail") and (v187.Attachment0 and v187.Attachment1)) then
            local Attribute = u183:GetAttribute("OwnerUserId");
            local v188;

            if Attribute == nil and true or Attribute == Players.LocalPlayer.UserId then
                v188 = KartConfig.BoostLook.Own;
            else
                v188 = KartConfig.BoostLook.Others;
            end;

            if not u180[v187] then
                u180[v187] = true;
                v187.Brightness = v187.Brightness * v188.TrailBright;
                v187.Lifetime = v187.Lifetime * v188.TrailTime;
                v187.Transparency = NumberSequence.new(1 - v188.TrailSolid, 1);
            end;

            local Attachment = Instance.new("Attachment");
            local Attachment2 = Instance.new("Attachment");
            Attachment.Name = u183.Name .. v .. "TrailA";
            Attachment2.Name = u183.Name .. v .. "TrailB";
            Attachment.Parent = workspace.Terrain;
            Attachment2.Parent = workspace.Terrain;
            table.insert(u186.sides, {
                trail = v187,
                from0 = v187.Attachment0,
                from1 = v187.Attachment1,
                to0 = Attachment,
                to1 = Attachment2
            });
            v187.Attachment0 = Attachment;
            v187.Attachment1 = Attachment2;
        end;
    end;

    u175[u183] = u186;
    u183.AncestryChanged:Connect(function() -- Line: 695
        -- upvalues: u183 (copy), u175 (ref), u186 (ref)
        if not u183:IsDescendantOf(game) and u175[u183] == u186 then
            u175[u183] = nil;

            for _, v in u186.sides do
                v.to0:Destroy();
                v.to1:Destroy();
            end;
        end;
    end);

    return u186;
end;

local function iceTrailOf(p189) -- Line: 707
    -- upvalues: KartConfig (copy)
    if not p189.ice then
        local IceTrail = KartConfig.IceTrail;
        local v190 = p189.trail:Clone();
        v190.Name = "IceTrail";
        v190.Enabled = false;
        v190.Lifetime = IceTrail.Lifetime;
        v190.Color = ColorSequence.new(IceTrail.Color);
        v190.Brightness = IceTrail.Brightness;
        v190.Transparency = NumberSequence.new(0, 1);
        local to1 = p189.to1;
        v190.Attachment0 = p189.to0;
        v190.Attachment1 = to1;
        v190.Parent = p189.trail.Parent;
        p189.ice = v190;
    end;

    return p189.ice;
end;

local function showIce(p191, p192) -- Line: 724
    -- upvalues: iceTrailOf (copy)
    if (p191.iceShowing or false) ~= p192 then
        p191.iceShowing = p192;
        iceTrailOf(p191).Enabled = p192;
    end;
end;

local function groundTrails() -- Line: 731
    -- upvalues: u175 (copy), u178 (ref), u177 (ref), u62 (ref), Players (copy), RaycastParams_new_ret (copy), u179 (ref), tintTrail (copy), iceTrailOf (copy), u176 (ref)
    local v193 = 0;

    for _ in u175 do
        v193 = v193 + 1;
    end;

    local os_clock_ret = os.clock();

    if v193 ~= u178 or os_clock_ret - u177 >= 0.5 then
        u178 = v193;
        u177 = os_clock_ret;
        local v194 = {};

        if not (u62 and u62.Parent) then
            u62 = Instance.new("Folder");
            u62.Name = "KartBoostEffects";
            u62.Parent = workspace;
        end;

        v194[1] = u62;

        for _, v in Players:GetPlayers() do
            if v.Character then
                table.insert(v194, v.Character);
            end;
        end;

        for i in u175 do
            table.insert(v194, i);
        end;

        RaycastParams_new_ret.FilterDescendantsInstances = v194;
    end;

    u179 = u179 + 1;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.CFrame;
    end;

    local v195 = 0;
    local v196 = false;

    for i, v in u175 do
        v195 = v195 + 1;
        local color = v.color;

        if color or v.ice then
            local parts = v.parts;
            local v197, v198;

            if parts and os_clock_ret - parts.at <= 0.5 then
                v197 = v;
                v198 = i;
            else
                local Root = i:FindFirstChild("Root");
                local Sled = i:FindFirstChild("Sled");
                local v199;

                if Sled then
                    v199 = Sled:FindFirstChild("SledMotor");
                else
                    v199 = Sled;
                end;

                parts = {
                    at = os_clock_ret,
                    root = Root,
                    sled = Sled
                };
                local v200;

                if Root and (v199 and (v199:IsA("Motor6D") and v199.Part0 == Root)) then
                    v200 = v199.C0 * v199.C1:Inverse();
                else
                    v200 = nil;
                end;

                parts.offset = v200;
                v.parts = parts;
                v198 = i;
                v197 = v;
                local v201 = Vector3.new(0, 0, 0);
                local v202 = 0;

                for _, v2 in v.sides do
                    local Position = v2.from1.Position;
                    v2.local0 = v2.from0.Position;
                    v2.local1 = Position;
                    v201 = v201 + (v2.local0 + v2.local1);
                    v202 = v202 + 2;
                end;

                v197.middle = v202 <= 0 and Vector3.new(0, 0, 0) or v201 / v202;
            end;

            local root = parts.root;
            local sled = parts.sled;

            if root and sled then
                v196 = true;
                local CFrame2 = root.CFrame;
                local v203, v204, v205, v206, v207, v208, v209, v210, v211, v212, v213, v214, v215, v216, v217, v218, v219, v220;

                if workspace_CurrentCamera then
                    local v221 = CFrame2.Position - workspace_CurrentCamera.Position;

                    if v221.Magnitude <= 150 and v221:Dot(workspace_CurrentCamera.LookVector) >= -40 or (u179 + v195) % 4 == 0 then
                        if parts.offset then
                            v203 = CFrame2 * parts.offset;
                        else
                            v203 = sled.CFrame;
                        end;

                        v204 = -CFrame2.UpVector;
                        v205 = nil;
                        v206 = nil;

                        if v198:GetAttribute("Boulder") ~= true then
                            if v197.groundFrame == u179 - 1 then
                                v205 = v197.groundAt;
                                v206 = v197.groundNormal;
                            else
                                v207 = v203:PointToWorldSpace(v197.middle);
                                v208 = workspace:Raycast(v207 - v204 * 0.5, v204 * 1.1, RaycastParams_new_ret);

                                if v208 and v204:Dot(v208.Normal) < -0.2 then
                                    v205 = v208.Position;
                                    v206 = v208.Normal;
                                end;

                                v197.groundFrame = u179;
                                v197.groundAt = v205;
                                v197.groundNormal = v206;
                            end;
                        end;

                        if v206 then
                            v209 = v204:Dot(v206);
                        else
                            v209 = v206;
                        end;

                        for i2, v2 in v197.sides do
                            v210 = nil;
                            v211 = false;

                            if v205 then
                                v212 = v203:PointToWorldSpace(v2.local0);
                                v213 = v203:PointToWorldSpace(v2.local1);
                                v214 = (v205 - v212):Dot(v206) / v209;
                                v215 = (v205 - v213):Dot(v206) / v209;

                                if math.abs(v214) <= 1.1 and math.abs(v215) <= 1.1 then
                                    v216 = v206 * 0.1;
                                    v217 = v212 + v204 * v214 + v216;
                                    v218 = (v217 - v2.to0.WorldPosition).Magnitude > 30;
                                    v2.to0.WorldPosition = v217;
                                    v2.to1.WorldPosition = v213 + v204 * v215 + v216;

                                    if v218 then
                                        v2.trail:Clear();

                                        if v2.ice then
                                            v2.ice:Clear();
                                        end;
                                    end;

                                    if v197.ice == true then
                                        v211 = not color;
                                    else
                                        v211 = false;
                                    end;

                                    v210 = color;
                                end;
                            end;

                            if v2.showing ~= v210 then
                                v2.showing = v210;
                                v219 = v2.trail;

                                if v219 then
                                    if v210 then
                                        tintTrail(v219, v210);
                                    end;

                                    v220 = v210 ~= nil;

                                    if v219.Enabled ~= v220 then
                                        v219.Enabled = v220;
                                    end;
                                end;
                            end;

                            if (v2.iceShowing or false) ~= v211 then
                                v2.iceShowing = v211;
                                iceTrailOf(v2).Enabled = v211;
                            end;
                        end;
                    end;
                else
                    if parts.offset then
                        v203 = CFrame2 * parts.offset;
                    else
                        v203 = sled.CFrame;
                    end;

                    v204 = -CFrame2.UpVector;
                    v205 = nil;
                    v206 = nil;

                    if v198:GetAttribute("Boulder") ~= true then
                        if v197.groundFrame == u179 - 1 then
                            v205 = v197.groundAt;
                            v206 = v197.groundNormal;
                        else
                            v207 = v203:PointToWorldSpace(v197.middle);
                            v208 = workspace:Raycast(v207 - v204 * 0.5, v204 * 1.1, RaycastParams_new_ret);

                            if v208 and v204:Dot(v208.Normal) < -0.2 then
                                v205 = v208.Position;
                                v206 = v208.Normal;
                            end;

                            v197.groundFrame = u179;
                            v197.groundAt = v205;
                            v197.groundNormal = v206;
                        end;
                    end;

                    if v206 then
                        v209 = v204:Dot(v206);
                    else
                        v209 = v206;
                    end;

                    for i2, v2 in v197.sides do
                        v210 = nil;
                        v211 = false;

                        if v205 then
                            v212 = v203:PointToWorldSpace(v2.local0);
                            v213 = v203:PointToWorldSpace(v2.local1);
                            v214 = (v205 - v212):Dot(v206) / v209;
                            v215 = (v205 - v213):Dot(v206) / v209;

                            if math.abs(v214) <= 1.1 and math.abs(v215) <= 1.1 then
                                v216 = v206 * 0.1;
                                v217 = v212 + v204 * v214 + v216;
                                v218 = (v217 - v2.to0.WorldPosition).Magnitude > 30;
                                v2.to0.WorldPosition = v217;
                                v2.to1.WorldPosition = v213 + v204 * v215 + v216;

                                if v218 then
                                    v2.trail:Clear();

                                    if v2.ice then
                                        v2.ice:Clear();
                                    end;
                                end;

                                if v197.ice == true then
                                    v211 = not color;
                                else
                                    v211 = false;
                                end;

                                v210 = color;
                            end;
                        end;

                        if v2.showing ~= v210 then
                            v2.showing = v210;
                            v219 = v2.trail;

                            if v219 then
                                if v210 then
                                    tintTrail(v219, v210);
                                end;

                                v220 = v210 ~= nil;

                                if v219.Enabled ~= v220 then
                                    v219.Enabled = v220;
                                end;
                            end;
                        end;

                        if (v2.iceShowing or false) ~= v211 then
                            v2.iceShowing = v211;
                            iceTrailOf(v2).Enabled = v211;
                        end;
                    end;
                end;
            end;
        end;
    end;

    if not v196 then
        u176:Disconnect();
        u176 = nil;
    end;
end;

local function setTrails(p222, p223, p224) -- Line: 850
    -- upvalues: trailsOf (copy), u176 (ref), RunService (copy), groundTrails (copy)
    local v225 = trailsOf(p222, p223);
    v225.color = p224;

    if not p224 then
        for _, v in v225.sides do
            v.showing = nil;
            local trail = v.trail;

            if trail then
                if trail.Enabled ~= false then
                    trail.Enabled = false;
                end;
            end;
        end;
    end;

    if p224 and not u176 then
        u176 = RunService.RenderStepped:Connect(groundTrails);
    end;
end;

function u1.iceTrails(p226, p227) -- Line: 864
    -- upvalues: u175 (copy), trailsOf (copy), iceTrailOf (copy), u176 (ref), RunService (copy), groundTrails (copy)
    local v228 = u175[p226];
    local v229;

    if v228 == nil then
        v229 = false;
    else
        v229 = v228.ice == true;
    end;

    if v229 == p227 then
        return;
    end;

    if not v228 then
        local Sled = p226:FindFirstChild("Sled");

        if not Sled then
            return;
        end;

        v228 = trailsOf(p226, Sled);
    end;

    v228.ice = p227;

    if p227 then
        if not u176 then
            u176 = RunService.RenderStepped:Connect(groundTrails);
        end;

        return;
    end;

    for _, v in v228.sides do
        if (v.iceShowing or false) ~= false then
            v.iceShowing = false;
            iceTrailOf(v).Enabled = false;
        end;
    end;
end;

local function burstSparks(p230, p231, p232) -- Line: 886
    -- upvalues: tierEmitters (copy), u25 (copy), u26 (ref), RunService (copy), stepGlows (copy), tierLights (copy), TweenService (copy)
    for _, v in tierEmitters(p231, p232) do
        local Attribute = v:GetAttribute("EmitCount");
        local v233;

        if typeof(Attribute) == "number" then
            local math_round_ret = math.round(Attribute);
            v233 = math.max(0, math_round_ret);
        else
            local v234 = v.Rate * (v:GetAttribute("EmitDuration") or 0);
            v233 = math.ceil(v234);
        end;

        if v233 > 0 then
            v:Emit(v233);
        end;
    end;

    local v235 = u25[p230];

    if v235 then
        v235.flare = 1;
        v235.still = false;

        if not u26 then
            u26 = RunService.RenderStepped:Connect(stepGlows);
        end;
    end;

    local TweenInfo_new_ret = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

    for _, v in tierLights(p231, p232, true) do
        v.Enabled = true;
        v.Brightness = 4;
        TweenService:Create(v, TweenInfo_new_ret, {
            Brightness = 1.5
        }):Play();
    end;
end;

function u1.apply(p236, p237, p238, p239, p240) -- Line: 903
    -- upvalues: stateOf (copy), RocketStart (copy), u2 (copy), tierEmitters (copy), tierLights (copy), setTrails (copy), u1 (copy), setGlow (copy), burstSparks (copy), Players (copy), KartConfig (copy), KartSfx (copy), u4 (copy), u25 (copy), u26 (ref), RunService (copy), stepGlows (copy), playBurst (copy)
    local v241 = stateOf(p236);
    local v242 = p237 ~= 0;
    v241.drifting = v242;
    v241.tier = not v242 and 0 or math.clamp(p238, 0, 3);
    local Sled = p236:FindFirstChild("Sled");

    if Sled then
        local v243 = p240 == RocketStart.Perfect and "Start" or v241.tier;
        local v244;

        if v243 == "Start" then
            v244 = v241.sparksTier ~= "Start";
        else
            v244 = false;
        end;

        if v241.sparksTier ~= v243 or v241.sparksSled ~= Sled then
            for i in u2 do
                local v245 = v243 == i;

                for _, v in tierEmitters(Sled, i) do
                    v.Enabled = v245;
                end;

                for _, v in tierLights(Sled, i, v245) do
                    v.Enabled = v245;
                end;
            end;

            if #tierEmitters(Sled, 1) > 0 then
                v241.sparksTier = v243;
                v241.sparksSled = Sled;
            end;
        end;

        local v246;

        if p239 > 0 then
            v246 = u1.TierColors[math.clamp(p239, 1, 7)];
        else
            v246 = nil;
        end;

        setTrails(p236, Sled, v246);
        local v247;

        if v242 then
            v247 = v241.tier;
        else
            v247 = nil;
        end;

        setGlow(p236, v247, p240, p239);

        if v244 then
            burstSparks(p236, Sled, "Start");
        end;
    end;

    local Root = p236:FindFirstChild("Root");
    local v248;

    if v242 then
        v248 = v241.tier;
    else
        v248 = nil;
    end;

    if v248 ~= v241.loopTier then
        local loopTier = v241.loopTier;
        local Attribute = p236:GetAttribute("OwnerUserId");
        local v249 = (Attribute == nil and true or Attribute == Players.LocalPlayer.UserId) and 1 or KartConfig.DriftOtherVolume;

        if v248 and (Root and not v241.baseLoop) then
            v241.baseLoop = KartSfx.loop("DriftLoop0", Root, 0.08, {
                start = "random",
                life = p236,
                volume = v249
            });
            v241.baseDucked = false;
        elseif not v248 and v241.baseLoop then
            v241.baseLoop.stop(0.2);
            v241.baseLoop = nil;
        end;

        local v250;

        if v248 == nil then
            v250 = false;
        else
            v250 = v248 >= 1;
        end;

        if v241.driftLoop then
            v241.driftLoop.stop(v250 and 0.12 or 0.2);
            v241.driftLoop = nil;
        end;

        if v250 and Root then
            if (loopTier or 0) < v248 then
                KartSfx.play("DriftStart" .. v248, Root, {
                    volume = v249
                });
            end;

            v241.driftLoop = KartSfx.loop("DriftLoop" .. v248, Root, loopTier and 0.12 or 0.08, {
                life = p236,
                volume = v249
            });
        end;

        if v241.baseLoop and v250 ~= v241.baseDucked then
            v241.baseDucked = v250;
            v241.baseLoop.setLevel(v250 and 0.6 or 1, 0.12);
        end;

        v241.loopTier = v248;
    end;

    local v251;

    if p239 > 0 then
        v251 = p239 ~= v241.boostTier;
    else
        v251 = false;
    end;

    v241.boostTier = p239;

    if v251 then
        if Root then
            KartSfx.play("Boost", Root, {
                pitch = u4[p239]
            });
        end;

        local v252 = p239 == KartConfig.RocketStartBoostTier and u25[p236];

        if v252 then
            v252.flare = 1;
            v252.still = false;

            if not u26 then
                u26 = RunService.RenderStepped:Connect(stepGlows);
            end;
        end;

        local v253;

        if p236:GetAttribute("Boulder") then
            v253 = KartConfig.PadBoulderBurst;
        else
            v253 = nil;
        end;

        playBurst(p236, 1, nil, nil, p239, v253);
    end;
end;

function u1.boostAgain(p254) -- Line: 981
    -- upvalues: stateOf (copy)
    stateOf(p254).boostTier = 0;
end;

function u1.boostBurst(p255, p256) -- Line: 985
    -- upvalues: playBurst (copy)
    playBurst(p255, (math.max(p256 or 1, 0.01)));
end;

function u1.gemBurst(p257, p258, p259) -- Line: 989
    -- upvalues: playBurst (copy)
    playBurst(p257, 1, p258, p259);
end;

function u1.burst(p260) -- Line: 993
    -- upvalues: u6 (copy), burstSparks (copy)
    local v261 = u6[p260];
    local Sled = p260:FindFirstChild("Sled");

    if v261 and (Sled and v261.tier >= 1) then
        burstSparks(p260, Sled, v261.tier);
    end;
end;

function u1.isDrifting(p262) -- Line: 1001
    -- upvalues: u6 (copy)
    local v263 = u6[p262];
    local v264;

    if v263 == nil then
        v264 = false;
    else
        v264 = v263.drifting;
    end;

    return v264;
end;

return u1;