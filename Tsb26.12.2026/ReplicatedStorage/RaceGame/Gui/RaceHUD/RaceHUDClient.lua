-- LocalScript: RaceHUDClient
-- Path: ReplicatedStorage/RaceGame/Gui/RaceHUD/RaceHUDClient

-- Decompiled with Potassium's decompiler.

local u1 = workspace:FindFirstChild("RaceWorld") or (game:GetService("ReplicatedStorage"):FindFirstChild("RaceWorld") or workspace:WaitForChild("RaceWorld"));
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
game:GetService("UserInputService");
game:GetService("GuiService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local Lighting = game:GetService("Lighting");
local SoundService = game:GetService("SoundService");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
require(KartShared:WaitForChild("Controls"));
local RaceEvent = KartShared:WaitForChild("RaceEvent");
local HudBanner = require(KartShared:WaitForChild("HudBanner"));
require(KartShared:WaitForChild("RaceHud"));
local LocalPlayer = Players.LocalPlayer;
local script_Parent = script.Parent;
local Intro = script_Parent:WaitForChild("Intro");
local Slide = Intro:WaitForChild("Slide");
local MapName = Slide:WaitForChild("MapName");
local Fade = script_Parent:WaitForChild("Fade");
local Vignette = script_Parent:WaitForChild("Vignette");
local Count = script_Parent:WaitForChild("Count");
local Pop = Count:WaitForChild("Pop");
local UIScale = Pop:WaitForChild("UIScale");
local CountBeep = script_Parent:WaitForChild("CountBeep");
local GoBeep = script_Parent:WaitForChild("GoBeep");
local _ = Enum.KeyCode.DPadUp;
local _ = Enum.KeyCode.ButtonB;
local ColorSequence_new_ret = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.45, Color3.fromRGB(214, 221, 232)),
    ColorSequenceKeypoint.new(0.56, Color3.fromRGB(168, 178, 194)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(118, 128, 146))
});
local Color3_fromRGB_ret = Color3.fromRGB(26, 30, 40);
local Color3_fromRGB_ret2 = Color3.fromRGB(8, 10, 16);
local ColorSequence_new_ret2 = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(214, 255, 168)), ColorSequenceKeypoint.new(0.45, Color3.fromRGB(92, 232, 96)), ColorSequenceKeypoint.new(1, Color3.fromRGB(22, 158, 64)) });
local Color3_fromRGB_ret3 = Color3.fromRGB(8, 52, 22);
local Color3_fromRGB_ret4 = Color3.fromRGB(6, 40, 16);
local u2 = {};

for _, child in script_Parent:GetChildren() do
    local ScreenScale = child:FindFirstChild("ScreenScale");

    if ScreenScale then
        table.insert(u2, ScreenScale);
    end;
end;

local function rescale() -- Line: 81
    -- upvalues: script_Parent (copy), u2 (copy), Intro (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        local ViewportSize = workspace_CurrentCamera.ViewportSize;
        local v3 = ViewportSize.Y / (script_Parent:GetAttribute("ReferenceHeight") or 1080);
        local v4 = math.min(v3, ViewportSize.X / 1200) * (script_Parent:GetAttribute("Scale") or 1);

        for _, v in u2 do
            local v5;

            if v.Parent == Intro then
                v5 = math.min(v4, ViewportSize.X / Intro.Size.X.Offset);
            else
                v5 = v4;
            end;

            v.Scale = v5;
        end;
    end;
end;

local u6 = nil;

local function watchCamera() -- Line: 94
    -- upvalues: u6 (ref), rescale (copy)
    if u6 then
        u6:Disconnect();
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(rescale);
    end;

    u6 = workspace_CurrentCamera;
    rescale();
end;

workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(watchCamera);
script_Parent:GetAttributeChangedSignal("ReferenceHeight"):Connect(rescale);
script_Parent:GetAttributeChangedSignal("Scale"):Connect(rescale);

if u6 then
    u6:Disconnect();
end;

local workspace_CurrentCamera = workspace.CurrentCamera;

if workspace_CurrentCamera then
    workspace_CurrentCamera = workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(rescale);
end;

u6 = workspace_CurrentCamera;
rescale();

local function fitName() -- Line: 108
    -- upvalues: HudBanner (copy), MapName (copy)
    HudBanner.fit({ MapName.Shadow, MapName.Text, MapName.Shine }, Vector2.new(MapName.Size.X.Offset, MapName.Size.Y.Offset), 0.038);
end;

task.spawn(function() -- Line: 111
    -- upvalues: HudBanner (copy), Pop (copy), Count (copy)
    HudBanner.fit({ Pop:WaitForChild("Shadow"), Pop:WaitForChild("Text"), Pop:WaitForChild("Shine") }, Vector2.new(Count.Size.X.Offset, 131), 0.043);
end);

local function waitUntil(p7) -- Line: 115
    local v8 = p7 - workspace:GetServerTimeNow();

    if v8 > 0 then
        task.wait(v8);
    end;
end;

local function tween(p9, p10, p11, p12, p13) -- Line: 122
    -- upvalues: TweenService (copy)
    local v14 = TweenService:Create(p9, TweenInfo.new(p10, p11, p12), p13);
    v14:Play();

    return v14;
end;

local function backOut(p15) -- Line: 128
    local v16 = p15 - 1;

    return 1 + 2.2 * v16 ^ 3 + 1.2 * v16 ^ 2;
end;

local function shine(p17, u18, u19) -- Line: 133
    -- upvalues: TweenService (copy)
    local u20 = p17:FindFirstChild("Shine"):FindFirstChildOfClass("UIGradient");
    task.spawn(function() -- Line: 135
        -- upvalues: u19 (copy), u18 (copy), u20 (copy), TweenService (ref)
        task.wait(u19 or 0);

        for i = 1, u18 do
            u20.Offset = Vector2.new(-1, 0);
            local Quad = Enum.EasingStyle.Quad;
            local InOut = Enum.EasingDirection.InOut;
            local v21 = {
                Offset = Vector2.new(1, 0)
            };
            TweenService:Create(u20, TweenInfo.new(0.6, Quad, InOut), v21):Play();
            task.wait(0.95);
            local _ = i;
        end;
    end);
end;

local function setSeen(p22, p23, p24, p25, p26) -- Line: 146
    -- upvalues: TweenService (copy)
    for i, v in {
        [p22.Text] = {
            TextTransparency = 1 - p23
        },
        [p22.Text:FindFirstChildOfClass("UIStroke")] = {
            Transparency = 1 - p23
        },
        [p22.Shine] = {
            TextTransparency = 1 - p23
        },
        [p22.Shadow] = {
            TextTransparency = 1 - 0.6 * p23
        }
    } do
        if p24 and p24 > 0 then
            TweenService:Create(i, TweenInfo.new(p24, p25 or Enum.EasingStyle.Quad, p26 or Enum.EasingDirection.Out), v):Play();
        else
            local v27 = i;

            for i2, v2 in v do
                v27[i2] = v2;
            end;
        end;
    end;
end;

local function setText(p28, p29) -- Line: 164
    for _, v in { "Shadow", "Text", "Shine" } do
        p28[v].Text = p29;
    end;
end;

local u30 = {};

local function hideHud(p31) -- Line: 171
    -- upvalues: LocalPlayer (copy), script_Parent (copy), u30 (copy)
    if p31 then
        for _, child in LocalPlayer:WaitForChild("PlayerGui"):GetChildren() do
            if child ~= script_Parent and (child:IsA("LayerCollector") and (child.Enabled and child.Name ~= "GapFallFade")) then
                child.Enabled = false;
                table.insert(u30, child);
            end;
        end;

        return;
    end;

    for _, v in u30 do
        if v.Parent then
            v.Enabled = true;
        end;
    end;

    table.clear(u30);
end;

local function isMarker(p32) -- Line: 189
    local Parent = p32.Parent;
    local v33 = p32:IsA("BasePart");

    if v33 then
        if Parent == nil or Parent.Parent == nil then
            v33 = false;
        else
            v33 = Parent.Parent.Name == "Intro shots";
        end;
    end;

    return v33;
end;

local function hideMarkers() -- Line: 194
    -- upvalues: u1 (copy)
    local v34 = u1:FindFirstChild("Intro shots", true);

    if v34 then
        for _, descendant in v34:GetDescendants() do
            local Parent = descendant.Parent;
            local v35 = descendant:IsA("BasePart");

            if v35 then
                if Parent == nil or Parent.Parent == nil then
                    v35 = false;
                else
                    v35 = Parent.Parent.Name == "Intro shots";
                end;
            end;

            if v35 then
                descendant.LocalTransparencyModifier = 1;
            end;
        end;
    end;
end;

hideMarkers();

local function loadShots(p36) -- Line: 206
    -- upvalues: LocalPlayer (copy)
    for _, v in p36 do
        for _, v2 in { v.path[1].cframe, v.path[#v.path].cframe } do
            task.spawn(function() -- Line: 209
                -- upvalues: LocalPlayer (ref), v2 (copy)
                pcall(LocalPlayer.RequestStreamAroundAsync, LocalPlayer, v2.Position + v2.LookVector * 120, 5);
            end);
        end;

        for _, v2 in v.load do
            task.spawn(function() -- Line: 214
                -- upvalues: LocalPlayer (ref), v2 (copy)
                pcall(LocalPlayer.RequestStreamAroundAsync, LocalPlayer, v2, 5);
            end);
        end;
    end;
end;

local function pathOf(p37, p38, p39) -- Line: 221
    local v40 = {};

    for _, child in p37:GetChildren() do
        if child:IsA("BasePart") and tonumber(child.Name) then
            table.insert(v40, child);
        end;
    end;

    table.sort(v40, function(p41, p42) -- Line: 228
        return tonumber(p41.Name) < tonumber(p42.Name);
    end);
    table.insert(v40, 1, p38);
    table.insert(v40, p39);
    local v43 = {};

    for i, v in v40 do
        v43[i] = {
            cframe = v.CFrame,
            at = v:GetAttribute("At") or (i - 1) / (#v40 - 1),
            position = v.Position,
            look = v.CFrame.LookVector,
            up = v.CFrame.UpVector,
            fov = v:GetAttribute("Fov") or 60
        };
    end;

    for i, v in v43 do
        local v44 = v43[i - 1];
        local v45 = v43[i + 1];
        local v46;

        if v44 then
            v46 = math.max(v.at - v44.at, 0.001);
        else
            v46 = v44;
        end;

        local v47;

        if v45 then
            v47 = math.max(v45.at - v.at, 0.001);
        else
            v47 = v45;
        end;

        v.rate = {};
        local v48 = v;

        for _, v2 in { "position", "look", "up", "fov" } do
            local v49;

            if v44 then
                v49 = (v48[v2] - v44[v2]) / v46;
            else
                v49 = v44;
            end;

            local v50;

            if v45 then
                v50 = (v45[v2] - v48[v2]) / v47;
            else
                v50 = v45;
            end;

            local v51;

            if v49 and v50 then
                v51 = (v50 * v46 + v49 * v47) / (v46 + v47);
            else
                v51 = v49 or v50;
            end;

            v48.rate[v2] = v51;
        end;
    end;

    return v43;
end;

local function pathAt(u52, u53) -- Line: 260
    local u54 = u52[#u52];

    local function at(p55) -- Line: 262
        -- upvalues: u53 (copy), u54 (copy), u52 (copy)
        if u53 >= u54.at then
            return u54[p55] + u54.rate[p55] * (u53 - u54.at);
        end;

        local v56 = 1;

        while v56 < #u52 - 1 and u53 > u52[v56 + 1].at do
            v56 = v56 + 1;
        end;

        local v57 = u52[v56];
        local v58 = u52[v56 + 1];
        local v59 = v58.at - v57.at;
        local math_clamp_ret = math.clamp((u53 - v57.at) / v59, 0, 1);
        local v60 = math_clamp_ret * math_clamp_ret;
        local v61 = math_clamp_ret * math_clamp_ret * math_clamp_ret;

        return v57[p55] * (v61 * 2 - v60 * 3 + 1) + v57.rate[p55] * (v59 * (v61 - v60 * 2 + math_clamp_ret)) + v58[p55] * (v60 * 3 - v61 * 2) + v58.rate[p55] * (v59 * (v61 - v60));
    end;

    return CFrame.lookAlong(at("position"), at("look"), (at("up"))), at("fov");
end;

local function getShots() -- Line: 282
    -- upvalues: u1 (copy), pathOf (copy), KartConfig (copy)
    local v62 = u1:FindFirstChild("Intro shots", true);
    local v63 = {};

    if v62 then
        for _, child in v62:GetChildren() do
            local From = child:FindFirstChild("From");
            local To = child:FindFirstChild("To");

            if From and (To and (From:IsA("BasePart") and To:IsA("BasePart"))) then
                local v64 = child;
                local v65 = {};

                for _, child2 in child:GetChildren() do
                    if child2.Name == "Load" and child2:IsA("BasePart") then
                        table.insert(v65, child2.Position);
                    end;
                end;

                local v66 = {
                    order = tonumber(v64.Name) or (1 / 0),
                    name = v64.Name,
                    path = pathOf(v64, From, To),
                    load = v65
                };
                table.insert(v63, v66);
            end;
        end;
    end;

    table.sort(v63, function(p67, p68) -- Line: 299
        if p67.order == p68.order then
            return p67.name < p68.name;
        end;

        return p67.order < p68.order;
    end);

    for i = #v63, (KartConfig.RaceShotCount or (1 / 0)) + 1, -1 do
        v63[i] = nil;
        local _ = i;
    end;

    return v63;
end;

local u69 = 0;
local u70 = false;
local u71 = nil;
local u72 = nil;
local ScreenInsets = script_Parent.ScreenInsets;
local ClipToDeviceSafeArea = script_Parent.ClipToDeviceSafeArea;

local function bannerOffscreen() -- Line: 319
    -- upvalues: Slide (copy)
    return UDim2.fromScale(-Slide.Bar.Size.X.Scale, 0);
end;

local function bannerIn() -- Line: 323
    -- upvalues: Intro (copy), Slide (copy), setSeen (copy), MapName (copy), KartConfig (copy), TweenService (copy)
    Intro.Visible = true;
    Slide.Position = UDim2.fromScale(-Slide.Bar.Size.X.Scale, 0);
    setSeen(MapName, 0);
    Slide.Away.TextTransparency = 1;
    local RaceBannerIn = KartConfig.RaceBannerIn;
    local Quint = Enum.EasingStyle.Quint;
    local Out = Enum.EasingDirection.Out;
    local v73 = {
        Position = UDim2.fromScale(0, 0)
    };
    TweenService:Create(Slide, TweenInfo.new(RaceBannerIn, Quint, Out), v73):Play();
    task.delay(0.08, function() -- Line: 329
        -- upvalues: setSeen (ref), MapName (ref), KartConfig (ref), Slide (ref), TweenService (ref)
        setSeen(MapName, 1, KartConfig.RaceBannerIn * 0.6);
        TweenService:Create(Slide.Away, TweenInfo.new(KartConfig.RaceBannerIn * 0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            TextTransparency = 0
        }):Play();
    end);
    local u74 = MapName:FindFirstChild("Shine"):FindFirstChildOfClass("UIGradient");
    local u75 = 0.8;
    local u76 = 1;
    task.spawn(function() -- Line: 135
        -- upvalues: u75 (copy), u76 (copy), u74 (copy), TweenService (ref)
        task.wait(u75 or 0);

        for i = 1, u76 do
            u74.Offset = Vector2.new(-1, 0);
            local Quad = Enum.EasingStyle.Quad;
            local InOut = Enum.EasingDirection.InOut;
            local v77 = {
                Offset = Vector2.new(1, 0)
            };
            TweenService:Create(u74, TweenInfo.new(0.6, Quad, InOut), v77):Play();
            task.wait(0.95);
            local _ = i;
        end;
    end);
end;

local function bannerOut() -- Line: 337
    -- upvalues: Slide (copy), KartConfig (copy), TweenService (copy)
    local RaceBannerOut = KartConfig.RaceBannerOut;
    local Quad = Enum.EasingStyle.Quad;
    local In = Enum.EasingDirection.In;
    local v78 = {
        Position = UDim2.fromScale(-Slide.Bar.Size.X.Scale, 0)
    };
    TweenService:Create(Slide, TweenInfo.new(RaceBannerOut, Quad, In), v78):Play();
end;

local function shotAt(p79, p80) -- Line: 341
    -- upvalues: KartConfig (copy), pathAt (copy)
    local RaceShotTime = KartConfig.RaceShotTime;
    local v81 = math.floor(p80 / RaceShotTime) + 1;
    local math_clamp_ret = math.clamp(v81, 1, #p79);
    local v82, v83 = pathAt(p79[math_clamp_ret].path, (math.max((p80 - (math_clamp_ret - 1) * RaceShotTime) / RaceShotTime, 0)));
    local v84 = p80 >= 0.25 and 1 or math.max(p80, 0) / 0.25;
    local v85 = KartConfig.RaceShotCut / 2;
    local math_min_ret = math.min((KartConfig.RaceShotBlack or 0) / 2, v85 * 0.9);

    for i = 1, #p79 - 1 do
        local math_abs_ret = math.abs(p80 - i * RaceShotTime);
        local v86;

        if math_abs_ret < v85 then
            local math_clamp_ret2 = math.clamp((math_abs_ret - math_min_ret) / (v85 - math_min_ret), 0, 1);
            v84 = math.min(v84, math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2));
            v86 = i;
        else
            v86 = i;
        end;
    end;

    local v87 = p80 - #p79 * RaceShotTime;

    if v87 > 0 then
        v84 = math.min(v84, 1 - v87 / KartConfig.RaceFadeOut);
    end;

    local math_clamp_ret2 = math.clamp(v84, 0, 1);

    return v82, math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2), v83;
end;

local u88 = nil;

local function snowAt(p89, p90, p91) -- Line: 373
    -- upvalues: u88 (ref)
    local LookVector = p89.LookVector;
    local Unit = (LookVector * Vector3.new(1, 0, 1)).Unit;
    local math_asin_ret = math.asin(LookVector.Y);
    local math_rad_ret = math.rad(p90 / 2);
    local v92 = 4 + u88.Size.Z;
    local v93 = v92 * math.tan(math_asin_ret + math_rad_ret) + 2;

    return CFrame.lookAlong(p89.Position + Unit * (4 + u88.Size.Z / 2) + p91 * 3.5 + Vector3.new(0, v93 + u88.Size.Y / 2, 0), Unit), v93 - v92 * math.tan(math_asin_ret - math_rad_ret);
end;

local function fillWithSnow(p94, p95) -- Line: 383
    -- upvalues: u88 (ref)
    local v96 = u88:Clone();
    v96.Size = Vector3.new(u88.Size.X, p95, u88.Size.Z);
    v96.CFrame = p94 - Vector3.new(0, (u88.Size.Y + p95) / 2, 0);
    v96.Parent = u88;

    for _, child in v96:GetChildren() do
        child:Emit((math.round(child.Rate * p95 / ((child.Speed.Min + child.Speed.Max) / 2))));
    end;
end;

local function endCutscene() -- Line: 394
    -- upvalues: RunService (copy), u88 (ref), u71 (ref), u72 (ref), Intro (copy), Vignette (copy), u30 (copy)
    RunService:UnbindFromRenderStep("RaceIntroCamera");

    if u88 then
        u88:Destroy();
        u88 = nil;
    end;

    local workspace_CurrentCamera2 = workspace.CurrentCamera;

    if workspace_CurrentCamera2:GetAttribute("Cutscene") then
        workspace_CurrentCamera2:SetAttribute("Cutscene", nil);

        if u71 then
            workspace_CurrentCamera2.FieldOfView = u71;
        end;

        workspace_CurrentCamera2.CameraType = Enum.CameraType.Custom;
    end;

    u71 = nil;

    if u72 then
        u72[1].Density = u72[2];
        u72 = nil;
    end;

    Intro.Visible = false;
    Vignette.Visible = false;

    for _, v in u30 do
        if v.Parent then
            v.Enabled = true;
        end;
    end;

    table.clear(u30);
end;

local function showNumber(u97, u98, u99) -- Line: 418
    -- upvalues: Pop (copy), ColorSequence_new_ret2 (copy), ColorSequence_new_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret2 (copy), Count (copy), setSeen (copy), SoundService (copy), GoBeep (copy), CountBeep (copy), RunService (copy), u69 (ref), UIScale (copy), TweenService (copy)
    local Text = Pop.Text;
    local v100 = Text:FindFirstChildOfClass("UIGradient");
    local v101;

    if u98 then
        v101 = ColorSequence_new_ret2;
    else
        v101 = ColorSequence_new_ret;
    end;

    v100.Color = v101;
    local v102 = Text:FindFirstChildOfClass("UIStroke");
    local v103;

    if u98 then
        v103 = Color3_fromRGB_ret3;
    else
        v103 = Color3_fromRGB_ret;
    end;

    v102.Color = v103;
    local v104;

    if u98 then
        v104 = Color3_fromRGB_ret4;
    else
        v104 = Color3_fromRGB_ret2;
    end;

    Pop.Shadow.TextColor3 = v104;
    local v105 = Pop;

    for _, v in { "Shadow", "Text", "Shine" } do
        v105[v].Text = u97;
    end;

    Pop.Position = UDim2.fromScale(0.5, 0.5);
    Count.Visible = true;
    setSeen(Pop, 0);
    setSeen(Pop, 1, 0.12);
    local v106;

    if u98 then
        v106 = GoBeep;
    else
        v106 = CountBeep;
    end;

    SoundService:PlayLocalSound(v106);
    local os_clock_ret = os.clock();
    local u107 = u98 and 1.12 or 1;
    local u108 = nil;
    u108 = RunService.RenderStepped:Connect(function() -- Line: 433
        -- upvalues: u69 (ref), u99 (copy), Pop (ref), u97 (copy), u108 (ref), os_clock_ret (copy), UIScale (ref), u107 (copy)
        if u69 ~= u99 or Pop.Text.Text ~= u97 then
            u108:Disconnect();

            return;
        end;

        local v109 = (os.clock() - os_clock_ret) / 0.35;
        local math_min_ret = math.min(v109, 1);
        local v110 = math_min_ret - 1;
        UIScale.Scale = (0.6 + 0.4 * (1 + 2.2 * v110 ^ 3 + 1.2 * v110 ^ 2)) * u107;

        if math_min_ret >= 1 then
            u108:Disconnect();
        end;
    end);
    local u111 = u98 and 2 or 1;
    local u112 = Pop:FindFirstChild("Shine"):FindFirstChildOfClass("UIGradient");
    local u113 = 0.1;
    task.spawn(function() -- Line: 135
        -- upvalues: u113 (copy), u111 (copy), u112 (copy), TweenService (ref)
        task.wait(u113 or 0);

        for i = 1, u111 do
            u112.Offset = Vector2.new(-1, 0);
            local Quad = Enum.EasingStyle.Quad;
            local InOut = Enum.EasingDirection.InOut;
            local v114 = {
                Offset = Vector2.new(1, 0)
            };
            TweenService:Create(u112, TweenInfo.new(0.6, Quad, InOut), v114):Play();
            task.wait(0.95);
            local _ = i;
        end;
    end);
    task.delay(u98 and 0.85 or 0.72, function() -- Line: 446
        -- upvalues: u69 (ref), u99 (copy), Pop (ref), u97 (copy), u98 (copy), TweenService (ref), UIScale (ref), u107 (copy), setSeen (ref), Count (ref)
        if u69 ~= u99 or Pop.Text.Text ~= u97 then
            return;
        end;

        local v115 = u98 and 0.45 or 0.2;

        if u98 then
            local Quad = Enum.EasingStyle.Quad;
            local Out = Enum.EasingDirection.Out;
            local v116 = {
                Position = UDim2.fromScale(0.5, 0.38)
            };
            TweenService:Create(Pop, TweenInfo.new(v115, Quad, Out), v116):Play();
        else
            local v117 = {
                Scale = u107 * 1.15
            };
            TweenService:Create(UIScale, TweenInfo.new(v115, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v117):Play();
        end;

        setSeen(Pop, 0, v115, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

        if u98 then
            task.wait(v115);

            if u69 == u99 and Pop.Text.Text == u97 then
                Count.Visible = false;
            end;
        end;
    end);
end;

local function playIntro(u118) -- Line: 466
    -- upvalues: u69 (ref), endCutscene (copy), Count (copy), u70 (ref), MapName (copy), KartConfig (copy), fitName (copy), hideMarkers (copy), getShots (copy), loadShots (copy), u71 (ref), Lighting (copy), u72 (ref), hideHud (copy), script_Parent (copy), Fade (copy), Vignette (copy), u88 (ref), snowAt (copy), fillWithSnow (copy), RunService (copy), shotAt (copy), bannerIn (copy), Slide (copy), TweenService (copy), ScreenInsets (copy), ClipToDeviceSafeArea (copy), showNumber (copy)
    u69 = u69 + 1;
    local u119 = u69;
    endCutscene();
    Count.Visible = false;

    if typeof(u118) ~= "table" or typeof(u118.start) ~= "number" then
        return;
    end;

    u70 = true;
    local v120 = MapName;
    local string_upper_ret = string.upper((tostring(u118.name or KartConfig.RaceDefaultName)));

    for _, v in { "Shadow", "Text", "Shine" } do
        v120[v].Text = string_upper_ret;
    end;

    task.spawn(fitName);
    hideMarkers();
    local u121 = getShots();
    loadShots(u121);
    local v122 = u118.start - workspace:GetServerTimeNow();

    if v122 > 0 then
        task.wait(v122);
    end;

    if u69 ~= u119 then
        return;
    end;

    if #u121 > 0 then
        local workspace_CurrentCamera2 = workspace.CurrentCamera;
        workspace_CurrentCamera2:SetAttribute("Cutscene", true);
        u71 = workspace_CurrentCamera2.FieldOfView;
        local v123 = Lighting:FindFirstChildOfClass("Atmosphere");

        if v123 and KartConfig.RaceShotHaze then
            u72 = { v123, v123.Density };
            v123.Density = KartConfig.RaceShotHaze;
        end;

        hideHud(true);
        script_Parent.ScreenInsets = Enum.ScreenInsets.None;
        script_Parent.ClipToDeviceSafeArea = false;
        Fade.BackgroundTransparency = 0;
        Vignette.Visible = true;
        local path = u121[1].path;
        local u124 = (path[#path].position - path[1].position) / KartConfig.RaceShotTime;
        u88 = script.IntroSnow:Clone();
        local v125, v126 = snowAt(path[1].cframe, path[1].fov, u124);
        u88.CFrame = v125;
        u88.Parent = workspace_CurrentCamera2;
        fillWithSnow(v125, v126);

        for _, child in u88:GetChildren() do
            if child:IsA("ParticleEmitter") then
                child.Enabled = true;
            end;
        end;

        RunService:BindToRenderStep("RaceIntroCamera", Enum.RenderPriority.Camera.Value + 2, function() -- Line: 512
            -- upvalues: shotAt (ref), u121 (copy), u118 (copy), workspace_CurrentCamera2 (copy), u88 (ref), snowAt (ref), u124 (copy), Fade (ref)
            local v127, v128, v129 = shotAt(u121, workspace:GetServerTimeNow() - u118.start);
            workspace_CurrentCamera2.CameraType = Enum.CameraType.Scriptable;
            workspace_CurrentCamera2.CFrame = v127;
            workspace_CurrentCamera2.FieldOfView = v129;
            u88.CFrame = snowAt(v127, v129, u124);
            Fade.BackgroundTransparency = v128;
        end);
        task.delay(0.2, function() -- Line: 520
            -- upvalues: u69 (ref), u119 (copy), bannerIn (ref)
            if u69 == u119 then
                bannerIn();
            end;
        end);
        local v130 = u118.start + #u121 * KartConfig.RaceShotTime - workspace:GetServerTimeNow();

        if v130 > 0 then
            task.wait(v130);
        end;

        if u69 ~= u119 then
            return;
        end;

        local RaceBannerOut = KartConfig.RaceBannerOut;
        local Quad = Enum.EasingStyle.Quad;
        local In = Enum.EasingDirection.In;
        local v131 = {
            Position = UDim2.fromScale(-Slide.Bar.Size.X.Scale, 0)
        };
        TweenService:Create(Slide, TweenInfo.new(RaceBannerOut, Quad, In), v131):Play();
    else
        TweenService:Create(Fade, TweenInfo.new(KartConfig.RaceFadeOut, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            BackgroundTransparency = 0
        }):Play();
    end;

    local v132 = u118.black - workspace:GetServerTimeNow();

    if v132 > 0 then
        task.wait(v132);
    end;

    if u69 ~= u119 then
        return;
    end;

    endCutscene();
    Fade.BackgroundTransparency = 0;
    local v133 = u118.fadeIn - workspace:GetServerTimeNow();

    if v133 > 0 then
        task.wait(v133);
    end;

    if u69 ~= u119 then
        return;
    end;

    local v134 = TweenService:Create(Fade, TweenInfo.new(KartConfig.RaceFadeIn, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1
    });
    v134:Play();
    v134.Completed:Once(function() -- Line: 546
        -- upvalues: u69 (ref), u119 (copy), script_Parent (ref), ScreenInsets (ref), ClipToDeviceSafeArea (ref)
        if u69 == u119 then
            script_Parent.ScreenInsets = ScreenInsets;
            script_Parent.ClipToDeviceSafeArea = ClipToDeviceSafeArea;
        end;
    end);

    for i = 0, KartConfig.RaceCountFrom - 1 do
        local v135 = u118.count + i * KartConfig.RaceCountStep - workspace:GetServerTimeNow();

        if v135 > 0 then
            task.wait(v135);
        end;

        if u69 ~= u119 then
            return;
        end;

        showNumber(tostring(KartConfig.RaceCountFrom - i), false, u119);
        local _ = i;
    end;

    local v136 = u118.go - workspace:GetServerTimeNow();

    if v136 > 0 then
        task.wait(v136);
    end;

    if u69 ~= u119 then
        return;
    end;

    u70 = false;
    showNumber("GO!", true, u119);
end;

LocalPlayer:GetAttributeChangedSignal("InRace"):Connect(function() -- Line: 568
    -- upvalues: u70 (ref), LocalPlayer (copy), u69 (ref), endCutscene (copy), Count (copy), script_Parent (copy), ScreenInsets (copy), ClipToDeviceSafeArea (copy), Fade (copy), KartConfig (copy), TweenService (copy)
    if u70 and not LocalPlayer:GetAttribute("InRace") then
        u70 = false;
        u69 = u69 + 1;
        endCutscene();
        Count.Visible = false;
        script_Parent.ScreenInsets = ScreenInsets;
        script_Parent.ClipToDeviceSafeArea = ClipToDeviceSafeArea;
        TweenService:Create(Fade, TweenInfo.new(KartConfig.RaceFadeIn, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        }):Play();
    end;
end);
RaceEvent.OnClientEvent:Connect(function(p137, p138) -- Line: 580
    -- upvalues: playIntro (copy), loadShots (copy), getShots (copy)
    if p137 == "Intro" then
        task.spawn(playIntro, p138);

        return;
    end;

    if p137 == "Soon" then
        loadShots((getShots()));
    end;
end);