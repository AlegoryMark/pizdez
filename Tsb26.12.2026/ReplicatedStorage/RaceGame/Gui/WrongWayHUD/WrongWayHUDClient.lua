-- LocalScript: WrongWayHUDClient
-- Path: ReplicatedStorage/RaceGame/Gui/WrongWayHUD/WrongWayHUDClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local CollectionService = game:GetService("CollectionService");
local Course = require(RaceGame:WaitForChild("KartShared"):WaitForChild("Course"));
local RaceHud = require(RaceGame.KartShared:WaitForChild("RaceHud"));
local HudBanner = require(RaceGame.KartShared:WaitForChild("HudBanner"));
local LocalPlayer = Players.LocalPlayer;
local Banner = script.Parent:WaitForChild("Banner");
local UIScale = Banner:WaitForChild("UIScale");
local Shadow = Banner:WaitForChild("Shadow");
local Text = Banner:WaitForChild("Text");
local UIStroke = Text:WaitForChild("UIStroke");
local Shine = Banner:WaitForChild("Shine");
local UIGradient = Shine:WaitForChild("UIGradient");
RaceHud.withRest(Banner);
task.spawn(HudBanner.fitBanner, Banner);
local Position = Banner.Position;
local u1 = Position;
local TextTransparency = Shadow.TextTransparency;
local u2 = false;
local u3 = 0;
local u4 = {};
local u5 = nil;

local function tween(p6, p7, p8, p9, p10) -- Line: 54
    -- upvalues: TweenService (copy), u4 (copy)
    local v11 = TweenService:Create(p6, TweenInfo.new(p7, p8, p9), p10);
    table.insert(u4, v11);
    v11:Play();

    return v11;
end;

local function cancel() -- Line: 61
    -- upvalues: u4 (copy), u5 (ref)
    for _, v in u4 do
        v:Cancel();
    end;

    table.clear(u4);

    if u5 then
        u5:Disconnect();
        u5 = nil;
    end;
end;

local function backOut(p12) -- Line: 72
    local v13 = p12 - 1;

    return 1 + 2.2 * v13 ^ 3 + 1.2 * v13 ^ 2;
end;

local function setSeen(p14) -- Line: 77
    -- upvalues: Text (copy), UIStroke (copy), Shine (copy), Shadow (copy), TextTransparency (copy)
    Text.TextTransparency = 1 - p14;
    UIStroke.Transparency = 1 - p14;
    Shine.TextTransparency = 1 - p14;
    Shadow.TextTransparency = 1 - (1 - TextTransparency) * p14;
end;

local function show() -- Line: 84
    -- upvalues: u2 (ref), u3 (ref), u4 (copy), u5 (ref), u1 (ref), HudBanner (copy), Banner (copy), Position (copy), UIScale (copy), Text (copy), UIStroke (copy), Shine (copy), Shadow (copy), TextTransparency (copy), UIGradient (copy), RunService (copy), TweenService (copy)
    u2 = true;
    u3 = u3 + 1;
    local u15 = u3;

    for _, v in u4 do
        v:Cancel();
    end;

    table.clear(u4);

    if u5 then
        u5:Disconnect();
        u5 = nil;
    end;

    u1 = HudBanner.place(Banner, Position);
    task.spawn(HudBanner.fitBanner, Banner);
    Banner.Position = u1;
    Banner.Visible = true;
    UIScale.Scale = 0.6;
    Text.TextTransparency = 1;
    UIStroke.Transparency = 1;
    Shine.TextTransparency = 1;
    Shadow.TextTransparency = 1 - (1 - TextTransparency) * 0;
    UIGradient.Offset = Vector2.new(-1, 0);
    local os_clock_ret = os.clock();
    u5 = RunService.RenderStepped:Connect(function() -- Line: 98
        -- upvalues: os_clock_ret (copy), UIScale (ref)
        local v16 = os.clock() - os_clock_ret;

        if v16 >= 0.35 then
            local v17 = v16 - 0.35;
            UIScale.Scale = math.sin(v17 * 1.4 * 2 * 3.141592653589793) * 0.045 * math.min(v17 / 0.3, 1) + 1;

            return;
        end;

        local v18 = v16 / 0.35 - 1;
        UIScale.Scale = 0.6 + 0.4 * (1 + 2.2 * v18 ^ 3 + 1.2 * v18 ^ 2);
    end);

    for _, v in { Text, Shine } do
        local v19 = TweenService:Create(v, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            TextTransparency = 0
        });
        table.insert(u4, v19);
        v19:Play();
    end;

    local v20 = TweenService:Create(UIStroke, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 0
    });
    table.insert(u4, v20);
    v20:Play();
    local v21 = {
        TextTransparency = TextTransparency
    };
    local v22 = TweenService:Create(Shadow, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v21);
    table.insert(u4, v22);
    v22:Play();
    task.spawn(function() -- Line: 113
        -- upvalues: u3 (ref), u15 (copy), UIGradient (ref), TweenService (ref), u4 (ref)
        task.wait(0.12);

        while u3 == u15 do
            UIGradient.Offset = Vector2.new(-1, 0);
            local Quad = Enum.EasingStyle.Quad;
            local InOut = Enum.EasingDirection.InOut;
            local v23 = {
                Offset = Vector2.new(1, 0)
            };
            local v24 = TweenService:Create(UIGradient, TweenInfo.new(0.6, Quad, InOut), v23);
            table.insert(u4, v24);
            v24:Play();
            task.wait(1.5);
        end;
    end);
end;

local function hide() -- Line: 123
    -- upvalues: u2 (ref), u3 (ref), u4 (copy), u5 (ref), Banner (copy), u1 (ref), TweenService (copy), UIScale (copy), Text (copy), Shine (copy), UIStroke (copy), Shadow (copy)
    u2 = false;
    u3 = u3 + 1;
    local u25 = u3;

    for _, v in u4 do
        v:Cancel();
    end;

    table.clear(u4);

    if u5 then
        u5:Disconnect();
        u5 = nil;
    end;

    if not Banner.Visible then
        return;
    end;

    local Quad = Enum.EasingStyle.Quad;
    local In = Enum.EasingDirection.In;
    local Quad2 = Enum.EasingStyle.Quad;
    local Out = Enum.EasingDirection.Out;
    local v26 = {
        Position = u1 - UDim2.fromScale(0, 0.025)
    };
    local v27 = TweenService:Create(Banner, TweenInfo.new(0.4, Quad2, Out), v26);
    table.insert(u4, v27);
    v27:Play();
    local v28 = TweenService:Create(UIScale, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = 1
    });
    table.insert(u4, v28);
    v28:Play();

    for _, v in { Text, Shine } do
        local v29 = TweenService:Create(v, TweenInfo.new(0.4, Quad, In), {
            TextTransparency = 1
        });
        table.insert(u4, v29);
        v29:Play();
    end;

    local v30 = TweenService:Create(UIStroke, TweenInfo.new(0.4, Quad, In), {
        Transparency = 1
    });
    table.insert(u4, v30);
    v30:Play();
    local v31 = TweenService:Create(Shadow, TweenInfo.new(0.4, Quad, In), {
        TextTransparency = 1
    });
    table.insert(u4, v31);
    v31:Play();
    task.delay(0.4, function() -- Line: 139
        -- upvalues: u3 (ref), u25 (copy), Banner (ref), u1 (ref)
        if u3 == u25 then
            Banner.Visible = false;
            Banner.Position = u1;
        end;
    end);
end;

local function myKart() -- Line: 147
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if Character then
        Character = Character.SeatPart;
    end;

    if Character then
        Character = Character.Parent;
    end;

    if Character and (Character:IsA("Model") and Character:GetAttribute("OwnerUserId") == LocalPlayer.UserId) then
        return Character;
    end;

    return nil;
end;

local u32 = nil;

local function judge() -- Line: 160
    -- upvalues: RaceHud (copy), LocalPlayer (copy), CollectionService (copy), Course (copy), u32 (ref)
    local Attribute = workspace:GetAttribute("RaceState");

    if not (RaceHud.shown and (Attribute ~= "Intro" and Attribute ~= "Countdown")) then
        return "off";
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera and workspace_CurrentCamera:GetAttribute("Cutscene") then
        return "off";
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if Character then
        Character = Character.SeatPart;
    end;

    if Character then
        Character = Character.Parent;
    end;

    if not (Character and (Character:IsA("Model") and Character:GetAttribute("OwnerUserId") == LocalPlayer.UserId)) then
        Character = nil;
    end;

    local v33;

    if Character then
        v33 = Character.PrimaryPart;
    else
        v33 = Character;
    end;

    if not v33 or (Character:GetAttribute("Boulder") or CollectionService:HasTag(Character, "SledWrecked")) then
        return "off";
    end;

    local v34, v35, v36 = Course.locate(v33.Position, u32);

    if not v34 then
        return "off";
    end;

    u32 = v35;
    local v37 = Course.length();

    if v34 < -150 or v37 < v34 then
        return "off";
    end;

    local v38, v39 = Course.widthAt(v35);

    if v36 < -((v38 or 0) + 30) or (v39 or 0) + 30 < v36 then
        return "off";
    end;

    local v40 = v33.AssemblyLinearVelocity * Vector3.new(1, 0, 1);

    if v40.Magnitude < 12 then
        return nil;
    end;

    local _, v41 = Course.sample((math.clamp(v34, 0, v37)));
    local v42 = v40.Unit:Dot(v41);

    return v42 < -0.3 and "wrong" or (v42 > 0.2 and "right" or nil);
end;

local u43 = 0;
local u44 = 0;
local u45 = 0;
RunService.Heartbeat:Connect(function(p46) -- Line: 203
    -- upvalues: u45 (ref), judge (copy), u43 (ref), u44 (ref), u2 (ref), hide (copy), show (copy)
    u45 = u45 + p46;

    if u45 < 0.1 then
        return;
    end;

    local v47 = u45;
    u45 = 0;
    local v48 = judge();

    if v48 == "off" then
        u43 = 0;
        u44 = 0;

        if u2 then
            hide();
        end;
    elseif v48 == "wrong" then
        u43 = u43 + v47;
        u44 = 0;

        if not u2 and u43 >= 0.7 then
            show();
        end;
    elseif v48 == "right" then
        u44 = u44 + v47;
        u43 = 0;

        if u2 and u44 >= 0.35 then
            hide();
        end;
    end;
end);