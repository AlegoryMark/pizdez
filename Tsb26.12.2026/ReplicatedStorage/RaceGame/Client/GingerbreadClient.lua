-- LocalScript: GingerbreadClient
-- Path: ReplicatedStorage/RaceGame/Client/GingerbreadClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local KartShared = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame"):WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local ScreenFlash = require(KartShared:WaitForChild("ScreenFlash"));
local GingerbreadEvent = KartShared:WaitForChild("GingerbreadEvent");
local LocalPlayer = Players.LocalPlayer;
local u1 = {};

local function newGlow() -- Line: 37
    local Highlight = Instance.new("Highlight");
    Highlight.Name = "Glow";
    Highlight.FillColor = Color3.fromRGB(250, 252, 196);
    Highlight.OutlineColor = Color3.fromRGB(250, 252, 196);
    Highlight.FillTransparency = 0.92;
    Highlight.OutlineTransparency = 0;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;

    return Highlight;
end;

local function setGlow(p2, p3) -- Line: 48
    local v4;

    if p3 then
        v4 = p2.model;
    else
        v4 = nil;
    end;

    p2.glow.Parent = v4;
    p2.glowOn = p3;
    p2.light.Enabled = p3;

    for _, v in p2.emitters do
        v.Enabled = p3;
    end;
end;

local function setShown(p5, p6) -- Line: 57
    local v7;

    if p6 then
        v7 = p5.model;
    else
        v7 = nil;
    end;

    p5.glow.Parent = v7;
    p5.glowOn = p6;
    p5.light.Enabled = p6;

    for _, v in p5.emitters do
        v.Enabled = p6;
    end;

    for _, v in p5.parts do
        v.LocalTransparencyModifier = p6 and 0 or 1;
    end;

    if not p6 then
        for _, v in p5.emitters do
            v:Clear();
        end;
    end;

    p5.shown = p6;
end;

local function setup(p8) -- Line: 70
    -- upvalues: u1 (copy), newGlow (copy), setShown (copy)
    if not (p8:IsA("Model") and p8:IsDescendantOf(workspace)) then
        return;
    end;

    local v9 = u1[p8];

    if not v9 then
        local Pivot = p8:GetPivot();
        v9 = {
            phase = "idle",
            started = 0,
            offset = Vector3.new(0, 0, 0),
            takenIn = 0,
            shown = true,
            model = p8,
            home = Pivot,
            scale = p8:GetScale(),
            ripple = (Pivot.X + Pivot.Z) * 0.06
        };
    end;

    v9.parts = {};
    v9.emitters = {};
    v9.light = nil;

    for _, descendant in p8:GetDescendants() do
        if descendant:IsA("BasePart") then
            table.insert(v9.parts, descendant);
        elseif descendant:IsA("ParticleEmitter") then
            table.insert(v9.emitters, descendant);
        elseif descendant:IsA("Highlight") then
            v9.glow = descendant;
        elseif descendant:IsA("PointLight") then
            v9.light = descendant;
        end;
    end;

    v9.glow = v9.glow or newGlow();

    if not v9.light then
        warn("[GingerbreadClient] " .. p8:GetFullName() .. " has no PointLight: copy one from workspace.GingerbreadRow");
        u1[p8] = nil;

        return;
    end;

    v9.fill = v9.fill or v9.glow.FillTransparency;
    v9.brightness = v9.brightness or v9.light.Brightness;
    u1[p8] = v9;
    setShown(v9, v9.shown);

    if v9.shown then
        v9.glow.Parent = nil;
        v9.glowOn = false;
        v9.light.Enabled = false;

        for _, v in v9.emitters do
            v.Enabled = false;
        end;
    end;
end;

CollectionService:GetInstanceAddedSignal("Gingerbread"):Connect(function(p10) -- Line: 117
    -- upvalues: setup (copy)
    task.defer(setup, p10);
end);
CollectionService:GetInstanceRemovedSignal("Gingerbread"):Connect(function(p11) -- Line: 120
    -- upvalues: u1 (copy)
    u1[p11] = nil;
end);

for _, v in CollectionService:GetTagged("Gingerbread") do
    task.defer(setup, v);
end;

local function setPhase(p12, p13, p14) -- Line: 127
    p12.phase = p13;
    p12.started = p14;
end;

local function settle(p15, p16) -- Line: 132
    p15:ScaleTo(p16.scale);
    p16.glow.FillTransparency = p16.fill;
    p16.light.Brightness = p16.brightness;
end;

local function backOut(p17) -- Line: 138
    local v18 = p17 - 1;

    return 1 + 2.2 * v18 ^ 3 + 1.2 * v18 ^ 2;
end;

local function floating(p19, p20) -- Line: 143
    -- upvalues: KartConfig (copy)
    local v21 = p20 * 6.283185307179586 / KartConfig.GingerbreadBobTime + p19.ripple;
    local v22 = KartConfig.GingerbreadFloatHeight + KartConfig.GingerbreadBobHeight * math.sin(v21);
    local math_rad_ret = math.rad(KartConfig.GingerbreadWobble);
    local CFrame_Angles_ret = CFrame.Angles(0, math.rad(p20 * KartConfig.GingerbreadSpinSpeed) + p19.ripple, 0);
    local CFrame_Angles_ret2 = CFrame.Angles(math_rad_ret * math.sin(v21 * 0.7), 0, math_rad_ret * math.sin(v21 * 0.5 + 1.7));

    return CFrame.new(p19.home.Position + Vector3.new(0, v22, 0)) * CFrame_Angles_ret * CFrame_Angles_ret2 * p19.home.Rotation;
end;

local function update(p23, p24, p25, p26) -- Line: 152
    -- upvalues: floating (copy)
    local v27 = floating(p24, p25);

    if p24.phase == "taken" then
        local math_min_ret = math.min((p25 - p24.started) / 0.4, 1);

        if math_min_ret >= 1 or not p26 then
            p24.phase = "gone";
            p24.started = p25;
            p24.glow.Parent = nil;
            p24.glowOn = false;
            p24.light.Enabled = false;

            for _, v in p24.emitters do
                v.Enabled = false;
            end;

            for _, v in p24.parts do
                v.LocalTransparencyModifier = 1;
            end;

            for _, v in p24.emitters do
                v:Clear();
            end;

            p24.shown = false;
            p23:ScaleTo(p24.scale);
            p24.glow.FillTransparency = p24.fill;
            p24.light.Brightness = p24.brightness;

            return;
        end;

        local v28 = 1 - (1 - math_min_ret) ^ 2;
        local v29 = p24.offset:Lerp(Vector3.new(0, 8.5, 0), v28);
        v27 = CFrame.new(p26.Position + v29) * CFrame.Angles(0, v28 * 1.25 * 6.283185307179586, 0) * v27.Rotation;
        p23:ScaleTo(p24.scale * (1 - math_min_ret * 0.88 * math_min_ret));
        p24.glow.FillTransparency = 0.25 + (p24.fill - 0.25) * math_min_ret;
        p24.light.Brightness = p24.brightness * 1.4 * (1 - math_min_ret);
    elseif p24.phase == "returning" then
        local math_min_ret = math.min((p25 - p24.started) / 0.5, 1);
        local v30 = math_min_ret - 1;
        p23:ScaleTo(p24.scale * (0.12 + 0.88 * (1 + 2.2 * v30 ^ 3 + 1.2 * v30 ^ 2)));

        if math_min_ret >= 1 then
            p24.phase = "idle";
            p24.started = p25;
            p23:ScaleTo(p24.scale);
            p24.glow.FillTransparency = p24.fill;
            p24.light.Brightness = p24.brightness;
        end;
    end;

    p23:PivotTo(v27);
end;

local u31 = nil;
local u32 = nil;

local function myKartRoot() -- Line: 181
    -- upvalues: u31 (ref), u32 (ref), LocalPlayer (copy)
    if not (u31 and (u31.Parent == u32 and u32.Parent == workspace)) then
        local Karts = workspace:FindFirstChild("Karts");
        u31 = nil;
        u32 = Karts;

        if u32 then
            for _, child in u32:GetChildren() do
                if child:GetAttribute("OwnerUserId") == LocalPlayer.UserId then
                    u31 = child;
                    break;
                end;
            end;
        end;
    end;

    local v33 = u31 and u31:FindFirstChild("Root");

    return v33;
end;

local function droveThrough(p34, p35, p36) -- Line: 196
    -- upvalues: KartConfig (copy)
    local Position = p34.home.Position;
    local v37 = p36 - p35;
    local v38 = v37:Dot(v37);
    local v39;

    if v38 > 0.0001 then
        local v40 = (Position - p35):Dot(v37) / v38;
        v39 = math.clamp(v40, 0, 1);
    else
        v39 = 1;
    end;

    local v41 = p35 + v37 * v39 - Position;
    local v42;

    if math.abs(v41.Y) <= 6 then
        v42 = (v41 * Vector3.new(1, 0, 1)).Magnitude <= KartConfig.GingerbreadReach;
    else
        v42 = false;
    end;

    return v42;
end;

local u43 = LocalPlayer:GetAttribute("GingerbreadRound") or 0;
LocalPlayer:GetAttributeChangedSignal("GingerbreadRound"):Connect(function() -- Line: 206
    -- upvalues: u43 (ref), LocalPlayer (copy)
    u43 = LocalPlayer:GetAttribute("GingerbreadRound") or 0;
end);

local function bringBack(p44, p45, p46, p47) -- Line: 209
    -- upvalues: floating (copy)
    p45.glow.Parent = p45.model;
    p45.glowOn = true;
    p45.light.Enabled = true;

    for _, v in p45.emitters do
        v.Enabled = true;
    end;

    for _, v in p45.parts do
        v.LocalTransparencyModifier = 0;
    end;

    p45.shown = true;

    if p47 then
        p45.phase = "returning";
        p45.started = p46;

        return;
    end;

    p45.glow.Parent = nil;
    p45.glowOn = false;
    p45.light.Enabled = false;

    for _, v in p45.emitters do
        v.Enabled = false;
    end;

    p45.phase = "idle";
    p45.started = p46;
    p44:PivotTo((floating(p45, p46)));
end;

local u48 = 0;
local u49 = (-1 / 0);

local function playCollect(p50) -- Line: 221
    -- upvalues: u48 (ref), u49 (ref), KartConfig (copy), KartSfx (copy)
    u48 = p50 - u49 > KartConfig.GingerbreadPitchReset and 0 or u48 + 1;
    u49 = p50;
    local v51 = {
        pitch = 2 ^ (math.min(u48 * KartConfig.GingerbreadPitchStep, KartConfig.GingerbreadPitchMost) / 12)
    };
    KartSfx.play("GingerbreadCollect", nil, v51);
    KartSfx.play("GingerbreadCollect2", nil, v51);
end;

local u52 = {};
local u53 = (-1 / 0);

local function refreshActive(p54, p55) -- Line: 230
    -- upvalues: u52 (copy), u1 (copy)
    table.clear(u52);

    for i, v in u1 do
        if i:IsDescendantOf(workspace) then
            local Position = v.home.Position;

            if v.phase == "idle" and ((Position - p54).Magnitude >= 550 and (not p55 or (Position - p55).Magnitude >= 150)) then
                if v.glowOn then
                    v.glow.Parent = nil;
                    v.glowOn = false;
                    v.light.Enabled = false;

                    for _, v2 in v.emitters do
                        v2.Enabled = false;
                    end;
                end;
            else
                table.insert(u52, i);
            end;
        end;
    end;
end;

local u56 = nil;
local u57 = 0;
RunService.RenderStepped:Connect(function(p58) -- Line: 248
    -- upvalues: u57 (ref), myKartRoot (copy), u56 (ref), CollectionService (copy), KartConfig (copy), u53 (ref), refreshActive (copy), u52 (copy), u1 (copy), droveThrough (copy), u43 (ref), playCollect (copy), ScreenFlash (copy), GingerbreadEvent (copy), bringBack (copy), update (copy)
    local os_clock_ret = os.clock();
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v59 = not workspace_CurrentCamera and Vector3.new(0, 0, 0) or workspace_CurrentCamera.CFrame.Position;
    local v60 = not workspace_CurrentCamera and Vector3.new(0, 0, 1) or workspace_CurrentCamera.CFrame.LookVector;
    u57 = u57 + 1;
    local v61 = 0;
    local v62 = myKartRoot();
    local v63;

    if v62 then
        v63 = v62.Position;
    else
        v63 = v62;
    end;

    local v64 = u56 or v63;
    u56 = v63;

    if v62 then
        if (v63 - v64).Magnitude > v62.AssemblyLinearVelocity.Magnitude * p58 * 3 + 2 then
            v64 = v63;
        end;
    end;

    local v65;

    if v62 then
        v65 = not CollectionService:HasTag(v62.Parent, "SledWrecked");
    else
        v65 = v62;
    end;

    local v66 = not v65 and 0 or KartConfig.GingerbreadReach + (v63 - v64).Magnitude + 1;

    if os_clock_ret - u53 >= 0.5 then
        u53 = os_clock_ret;
        refreshActive(v59, v63);
    end;

    for _, v in u52 do
        local v67 = u1[v];

        if v67 then
            local Position = v67.home.Position;

            if v67.phase == "idle" and (v65 and (math.abs(Position.X - v63.X) <= v66 and (math.abs(Position.Z - v63.Z) <= v66 and droveThrough(v67, v64, v63)))) then
                v67.phase = "taken";
                v67.started = os_clock_ret;
                v67.takenIn = u43;
                v67.offset = v:GetPivot().Position - v63;
                playCollect(os_clock_ret);
                ScreenFlash.flash(KartConfig.GingerbreadFlash);
                GingerbreadEvent:FireServer(v:GetAttribute("RaceId"));
            elseif v67.phase == "gone" and v67.takenIn ~= u43 then
                bringBack(v, v67, os_clock_ret, (Position - v59).Magnitude < 400);
            end;

            if v67.phase ~= "gone" then
                local v68 = Position - v59;
                local Magnitude = v68.Magnitude;
                local v69 = Magnitude < 400;
                v61 = v61 + 1;

                if v67.phase == "idle" then
                    if v69 and (v68:Dot(v60) > -25 and (Magnitude < 160 or (v61 + u57) % 2 == 0)) then
                        update(v, v67, os_clock_ret, v62);
                    end;
                else
                    update(v, v67, os_clock_ret, v62);
                end;

                if v67.phase == "idle" and v67.glowOn ~= v69 then
                    local v70;

                    if v69 then
                        v70 = v67.model;
                    else
                        v70 = nil;
                    end;

                    v67.glow.Parent = v70;
                    v67.glowOn = v69;
                    v67.light.Enabled = v69;

                    for _, v2 in v67.emitters do
                        v2.Enabled = v69;
                    end;
                end;
            end;
        end;
    end;
end);