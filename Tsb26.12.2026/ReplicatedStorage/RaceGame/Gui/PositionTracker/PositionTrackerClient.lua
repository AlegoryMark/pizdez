-- LocalScript: PositionTrackerClient
-- Path: ReplicatedStorage/RaceGame/Gui/PositionTracker/PositionTrackerClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local Targeting = require(RaceGame:WaitForChild("KartShared"):WaitForChild("Targeting"));
local Course = require(RaceGame.KartShared:WaitForChild("Course"));
local RaceHud = require(RaceGame.KartShared:WaitForChild("RaceHud"));
local LocalPlayer = Players.LocalPlayer;
local script_Parent = script.Parent;
local Tracker = script_Parent:WaitForChild("Tracker");
local ScreenScale = Tracker:WaitForChild("ScreenScale");
local Strip = Tracker:WaitForChild("Strip");
local Overlay = Tracker:WaitForChild("Overlay");
local Marker = Overlay:WaitForChild("Rail"):WaitForChild("Marker");
local Avatar = Marker:WaitForChild("Circle"):WaitForChild("Avatar");

local function cubicBezier(u1, u2, u3, u4) -- Line: 23
    local function bx(p5) -- Line: 24
        -- upvalues: u1 (copy), u3 (copy)
        local v6 = 1 - p5;

        return 3 * v6 * v6 * p5 * u1 + 3 * v6 * p5 * p5 * u3 + p5 * p5 * p5;
    end;

    local function by(p7) -- Line: 28
        -- upvalues: u2 (copy), u4 (copy)
        local v8 = 1 - p7;

        return 3 * v8 * v8 * p7 * u2 + 3 * v8 * p7 * p7 * u4 + p7 * p7 * p7;
    end;

    return function(p9) -- Line: 32
        -- upvalues: u1 (copy), u3 (copy), u2 (copy), u4 (copy)
        if p9 <= 0 then
            return 0;
        end;

        if p9 >= 1 then
            return 1;
        end;

        local v10 = 0;
        local v11 = 1;

        for i = 1, 24 do
            local v12 = (v10 + v11) * 0.5;
            local v13 = 1 - v12;
            local v14;

            if 3 * v13 * v13 * v12 * u1 + 3 * v13 * v12 * v12 * u3 + v12 * v12 * v12 < p9 then
                v10 = v12;
                v14 = i;
            else
                v11 = v12;
                v14 = i;
            end;
        end;

        local v15 = (v10 + v11) * 0.5;
        local v16 = 1 - v15;

        return 3 * v16 * v16 * v15 * u2 + 3 * v16 * v15 * v15 * u4 + v15 * v15 * v15;
    end;
end;

local u17 = cubicBezier(0.22, 1, 0.36, 1);
local u18 = cubicBezier(0.64, 0, 0.78, 0);
local u19 = cubicBezier(0.25, 0.1, 0.25, 1);

local function channel(p20) -- Line: 48
    -- upvalues: u19 (copy)
    return {
        value = 0,
        from = 0,
        to = 0,
        t0 = 0,
        dur = 1,
        active = false,
        ease = u19,
        apply = p20
    };
end;

local u22 = {
    value = 0,
    from = 0,
    to = 0,
    t0 = 0,
    dur = 1,
    active = false,
    ease = u19,

    apply = function(p21) -- Line: 52
        -- upvalues: Strip (copy)
        Strip.Size = UDim2.new(p21, 0, 0, 24);
    end
};
local u24 = {
    value = 0,
    from = 0,
    to = 0,
    t0 = 0,
    dur = 1,
    active = false,
    ease = u19,

    apply = function(p23) -- Line: 55
        -- upvalues: Overlay (copy)
        Overlay.GroupTransparency = 1 - p23;
    end
};

local function go(p25, p26, p27, p28, p29) -- Line: 59
    local value = p25.value;
    local v30 = os.clock() + p28;
    p25.from = value;
    p25.to = p26;
    p25.t0 = v30;
    p25.dur = p27;
    p25.ease = p29;
    p25.active = true;
end;

local function step(p31, p32) -- Line: 63
    if not p31.active then
        return;
    end;

    local v33 = (p32 - p31.t0) / p31.dur;

    if v33 < 0 then
        return;
    end;

    if v33 >= 1 then
        p31.value = p31.to;
        p31.active = false;
    else
        p31.value = p31.from + (p31.to - p31.from) * p31.ease(v33);
    end;

    p31.apply(p31.value);
end;

local function setShown(p34) -- Line: 75
    -- upvalues: script_Parent (copy), u22 (copy), u17 (copy), u24 (copy), u19 (copy), u18 (copy)
    local v35 = tonumber(script_Parent:GetAttribute("TweenDuration")) or 0.5;
    local v36 = v35 * 0.5;

    if p34 then
        local v37 = u22;
        local value = v37.value;
        local v38 = os.clock() + 0;
        v37.from = value;
        v37.to = 1;
        v37.t0 = v38;
        v37.dur = v35;
        v37.ease = u17;
        v37.active = true;
        local v39 = u24;
        local value2 = v39.value;
        local v40 = os.clock() + v35 * 0.8;
        v39.from = value2;
        v39.to = 1;
        v39.t0 = v40;
        v39.dur = v36;
        v39.ease = u19;
        v39.active = true;

        return;
    end;

    local v41 = u24;
    local value = v41.value;
    local v42 = os.clock() + 0;
    v41.from = value;
    v41.to = 0;
    v41.t0 = v42;
    v41.dur = v36;
    v41.ease = u19;
    v41.active = true;
    local v43 = u22;
    local value2 = v43.value;
    local v44 = os.clock() + v36 * 0.8;
    v43.from = value2;
    v43.to = 0;
    v43.t0 = v44;
    v43.dur = v35;
    v43.ease = u18;
    v43.active = true;
end;

local function rescale() -- Line: 89
    -- upvalues: ScreenScale (copy), script_Parent (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        local v45 = workspace_CurrentCamera.ViewportSize.Y / (tonumber(script_Parent:GetAttribute("ReferenceHeight")) or 1080);
        ScreenScale.Scale = math.min(v45, workspace_CurrentCamera.ViewportSize.X / 1200) * (tonumber(script_Parent:GetAttribute("Scale")) or 1);
    end;
end;

workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() -- Line: 97, Name: watchCamera
    -- upvalues: rescale (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(rescale);
    end;

    rescale();
end);
script_Parent:GetAttributeChangedSignal("ReferenceHeight"):Connect(rescale);
script_Parent:GetAttributeChangedSignal("Scale"):Connect(rescale);
local workspace_CurrentCamera = workspace.CurrentCamera;

if workspace_CurrentCamera then
    workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(rescale);
end;

rescale();
local u46 = -1;

local function hidePoints() -- Line: 110
    -- upvalues: Course (copy), u46 (ref)
    local v47 = #Course.points();

    if v47 ~= u46 then
        u46 = v47;
        Course.hide();
    end;
end;

local function round(p48, p49) -- Line: 118
    return math.floor(p48 / p49 + 0.5) * p49;
end;

local u50 = Marker:Clone();
Avatar.Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format((math.max(LocalPlayer.UserId, 1)));
Marker.ZIndex = 4;
local u51 = (-1 / 0);
local u52 = {};
local u53 = {};
local u54 = {};
local u55 = {};
local u56 = nil;
local u57 = nil;

local function dummyHeadshot(p58, p59) -- Line: 136
    -- upvalues: Targeting (copy)
    local v60 = Targeting.riderOf(p58);

    if v60 then
        v60 = v60:FindFirstChild("Head");
    end;

    if not v60 then
        return;
    end;

    local ViewportFrame = Instance.new("ViewportFrame");
    ViewportFrame.Name = "Headshot";
    ViewportFrame.Size = UDim2.fromScale(1, 1);
    ViewportFrame.BackgroundTransparency = 1;
    ViewportFrame.Ambient = Color3.fromRGB(190, 190, 190);
    ViewportFrame.LightColor = Color3.new(1, 1, 1);
    ViewportFrame.LightDirection = Vector3.new(-0.4, -0.6, 1);
    local v61 = v60:Clone();

    for _, child in v61:GetChildren() do
        if not (child:IsA("DataModelMesh") or child:IsA("Decal")) then
            child:Destroy();
        end;
    end;

    v61.Anchored = true;
    v61.CFrame = CFrame.new();
    v61.Parent = ViewportFrame;
    local Camera = Instance.new("Camera");
    Camera.FieldOfView = 30;
    Camera.CFrame = CFrame.lookAt(Vector3.new(0, 0.05, -2.6), Vector3.new(0, 0.05, 0));
    Camera.Parent = ViewportFrame;
    ViewportFrame.CurrentCamera = Camera;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = ViewportFrame;
    ViewportFrame.Parent = p59;
end;

local function addOther(p62, p63) -- Line: 169
    -- upvalues: u50 (copy), Marker (copy)
    local v64 = u50:Clone();
    v64.Name = "Racer";
    v64.ZIndex = 3;
    local UIScale = Instance.new("UIScale");
    UIScale.Scale = 0.8;
    UIScale.Parent = v64;
    v64.Circle.Avatar.Image = p63 and "" or ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format((math.max(p62, 1)));
    v64.Parent = Marker.Parent;

    return {
        marker = v64,
        pictured = not p63
    };
end;

local function moveTo(p65, p66) -- Line: 182
    -- upvalues: u52 (copy)
    local v67 = 0.15555555555555556 + 0.6888888888888889 * p66;
    local v68 = u52[p65];

    if not v68 or math.abs(v67 - v68) >= 0.0001 then
        u52[p65] = v67;
        p65.Position = UDim2.fromScale(v67, 0.5);
    end;
end;

local function myKart() -- Line: 191
    -- upvalues: LocalPlayer (copy)
    for _, child in workspace.Karts:GetChildren() do
        if child:GetAttribute("OwnerUserId") == LocalPlayer.UserId then
            return child;
        end;
    end;

    return nil;
end;

local u69 = nil;
local u70 = nil;
local u71 = nil;
local Lap = Marker.Parent:WaitForChild("Lap");
local u72 = nil;

local function placeTicks(p73, p74) -- Line: 203
    -- upvalues: u72 (ref), Marker (copy), Lap (copy), Course (copy)
    if u72 == p73 .. "|" .. p74 then
        return;
    end;

    u72 = p73 .. "|" .. p74;

    for _, child in Marker.Parent:GetChildren() do
        if child.Name == "Lap" and child ~= Lap then
            child:Destroy();
        end;
    end;

    Lap.Visible = p73 > 1;

    for i = 2, p73 do
        local v75;

        if i == 2 then
            v75 = Lap;
        else
            v75 = Lap:Clone();
        end;

        v75.Position = UDim2.new(0.15555555555555556 + 0.6888888888888889 * Course.total(0, i) / p74, 0, Lap.Position.Y.Scale, Lap.Position.Y.Offset);
        v75.Parent = Marker.Parent;
        local _ = i;
    end;
end;

local function showOther(p76, p77, p78, p79, p80) -- Line: 221
    -- upvalues: u54 (copy), u53 (copy), addOther (copy), dummyHeadshot (copy), u52 (copy)
    u54[p76] = true;
    local v81 = u53[p76];

    if not v81 then
        v81 = addOther(p76, p77);
        u53[p76] = v81;
    end;

    if not v81.pictured and p80 then
        v81.pictured = true;
        dummyHeadshot(p80, v81.marker.Circle);
    end;

    local marker = v81.marker;
    local v82 = 0.15555555555555556 + 0.6888888888888889 * (math.clamp(p78, 0, p79) / p79);
    local v83 = u52[marker];

    if not v83 or math.abs(v82 - v83) >= 0.0001 then
        u52[marker] = v82;
        marker.Position = UDim2.fromScale(v82, 0.5);
    end;
end;

local u84 = nil;

local function setPlace(p85, p86) -- Line: 236
    -- upvalues: u84 (ref), LocalPlayer (copy)
    if not (u84 and u84.Parent) then
        local v87 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v87 then
            v87 = v87:FindFirstChild("RacePositionHUD");
        end;

        u84 = v87;

        if not u84 then
            return;
        end;
    end;

    if u84:GetAttribute("TotalPlayers") ~= p86 then
        u84:SetAttribute("TotalPlayers", p86);
    end;

    if u84:GetAttribute("Position") ~= p85 then
        u84:SetAttribute("Position", p85);
    end;
end;

u22.value = 0;
u24.value = 0;
u22.apply(0);
u24.apply(0);
Marker.Position = UDim2.fromScale(0.15555555555555556, 0.5);
RaceHud.follow(Tracker);
script_Parent:GetAttributeChangedSignal("Visible"):Connect(function() -- Line: 258
    -- upvalues: setShown (copy), script_Parent (copy)
    setShown(script_Parent:GetAttribute("Visible") ~= false);
end);
UserInputService.InputBegan:Connect(function(p88, p89) -- Line: 262
    -- upvalues: UserInputService (copy), LocalPlayer (copy), script_Parent (copy)
    if p89 or (p88.KeyCode ~= Enum.KeyCode.M or (UserInputService:GetFocusedTextBox() or LocalPlayer.PlayerGui:FindFirstChild("AdminPanel"))) then
        return;
    end;

    script_Parent:SetAttribute("Visible", script_Parent:GetAttribute("Visible") == false);
end);
RunService.RenderStepped:Connect(function() -- Line: 267
    -- upvalues: step (copy), u22 (copy), u24 (copy), RaceHud (copy), LocalPlayer (copy), u70 (ref), u71 (ref), Course (copy), u46 (ref), placeTicks (copy), u69 (ref), myKart (copy), Marker (copy), u52 (copy), u51 (ref), u54 (copy), u55 (copy), Targeting (copy), RaceGame (copy), setPlace (copy), showOther (copy), u53 (copy), u56 (ref), script_Parent (copy), u57 (ref)
    local os_clock_ret = os.clock();
    step(u22, os_clock_ret);
    step(u24, os_clock_ret);

    if not RaceHud.shown then
        if not LocalPlayer:GetAttribute("InRace") then
            u70 = nil;
            u71 = nil;
        end;

        return;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    local v90 = Course.raceLength();

    if not Character or v90 < 0.001 then
        return;
    end;

    local v91 = #Course.points();

    if v91 ~= u46 then
        u46 = v91;
        Course.hide();
    end;

    placeTicks(Course.laps(), v90);

    if not (u69 and u69.Parent) then
        u69 = myKart();
    end;

    if u69 and u69:GetAttribute("Lap") then
        local Attribute = u69:GetAttribute("Lap");
        local Attribute2 = u69:GetAttribute("LapAt");
        u70 = Attribute;
        u71 = Attribute2;
    elseif not LocalPlayer:GetAttribute("InRace") then
        u70 = nil;
        u71 = nil;
    end;

    local v92 = Course.total(Course.progressOf(LocalPlayer, Character.Position) or 0, u70, u71);
    local math_clamp_ret = math.clamp(v92, 0, v90);
    local v93 = math_clamp_ret / v90;
    local v94 = Marker;
    local v95 = 0.15555555555555556 + 0.6888888888888889 * v93;
    local v96 = u52[v94];

    if not v96 or math.abs(v95 - v96) >= 0.0001 then
        u52[v94] = v95;
        v94.Position = UDim2.fromScale(v95, 0.5);
    end;

    if os_clock_ret - u51 >= 0.05 then
        u51 = os_clock_ret;
        table.clear(u54);
        table.clear(u55);

        for _, v in Targeting.racers() do
            local v97 = Targeting.userIdOf(v);

            if v97 ~= LocalPlayer.UserId then
                u55[v97] = v;
            end;
        end;

        local RaceStandings = RaceGame:FindFirstChild("RaceStandings");

        if RaceStandings and RaceStandings:GetAttribute("On") then
            for _, child in RaceStandings:GetChildren() do
                local Attribute = child:GetAttribute("UserId");

                if Attribute == LocalPlayer.UserId then
                    setPlace(child:GetAttribute("Place"), RaceStandings:GetAttribute("Total"));
                else
                    local v98 = u55[Attribute];
                    local Attribute2 = child:GetAttribute("Along");
                    local v99 = v98 and Targeting.progress(v98) or (Attribute2 or 0);

                    if Attribute2 then
                        if math.abs(v99 - Attribute2) <= v90 / 4 then
                            Attribute2 = v99;
                        end;
                    else
                        Attribute2 = v99;
                    end;

                    showOther(Attribute, child:GetAttribute("Bot"), Attribute2, v90, v98);
                end;
            end;
        else
            local v100 = 1;
            local v101 = 0;

            for i, v in u55 do
                local v102 = Targeting.progress(v) or 0;
                v100 = v100 + 1;

                if v92 < v102 then
                    v101 = v101 + 1;
                end;

                showOther(i, Targeting.isBot(v), v102, v90, v);
            end;

            if not LocalPlayer:GetAttribute("InRace") then
                setPlace(v101 + 1, v100);
            end;
        end;

        for i, v in u53 do
            if not u54[i] then
                u52[v.marker] = nil;
                v.marker:Destroy();
                u53[i] = nil;
            end;
        end;
    end;

    local v103 = math.floor(v93 / 0.001 + 0.5) * 0.001;
    local v104 = math.floor((v90 - math_clamp_ret) / 0.1 + 0.5) * 0.1;

    if v103 ~= u56 then
        u56 = v103;
        script_Parent:SetAttribute("Progress", v103);
    end;

    if v104 ~= u57 then
        u57 = v104;
        script_Parent:SetAttribute("DistanceLeft", v104);
    end;
end);
task.defer(function() -- Line: 359
    -- upvalues: RunService (copy), setShown (copy), script_Parent (copy)
    RunService.RenderStepped:Wait();
    setShown(script_Parent:GetAttribute("Visible") ~= false);
end);