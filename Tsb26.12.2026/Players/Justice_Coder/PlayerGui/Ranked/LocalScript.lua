-- LocalScript: LocalScript
-- Path: Players/Justice_Coder/PlayerGui/Ranked/LocalScript

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local HttpService = game:GetService("HttpService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local SoundService = game:GetService("SoundService");
local Debris = game:GetService("Debris");
local Workspace = game:GetService("Workspace");
local Info = require(game.ReplicatedStorage.Info);
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
LocalPlayer:GetMouse();
local Ranked = ReplicatedStorage:WaitForChild("Ranked");
local u1 = {
    queuehandler = Ranked:WaitForChild("QueueHandler"),
    receiver = Ranked:WaitForChild("Receiver")
};

local function _() -- Line: 26
    -- upvalues: Workspace (copy)
    return Workspace:GetAttribute("RankedOnes") or (Workspace:GetAttribute("RankedTwos") or Workspace:GetAttribute("RankedThrees"));
end;

local v2 = { {
        name = "God",
        min = (1 / 0),
        top = "TOP 10"
    }, {
        name = "Calamity",
        min = 400
    }, {
        name = "Cosmic Threat",
        min = 250
    }, {
        name = "Dragon",
        min = 150
    }, {
        name = "Demon",
        min = 100
    }, {
        name = "Tiger",
        min = 50
    }, {
        name = "Wolf",
        min = 25
    }, {
        name = "Unranked",
        min = 0
    } };
local u3 = {
    ["1v1s"] = v2,
    ["2v2s"] = v2,
    ["3v3s"] = v2
};

local function u5(u4) -- Line: 49
    -- upvalues: HttpService (copy)
    if typeof(u4) ~= "string" or u4 == "" then
        return {};
    end;

    local success, result = pcall(function() -- Line: 54
        -- upvalues: HttpService (ref), u4 (copy)
        return HttpService:JSONDecode(u4);
    end);

    return (not success or typeof(result) ~= "table") and {} or result;
end;

local function _(p6) -- Line: 64
    -- upvalues: u5 (copy), LocalPlayer (copy)
    local v7 = u5(LocalPlayer:GetAttribute("RankDatas"))[p6];

    return tonumber(v7) or 0;
end;

local function _(p8) -- Line: 70
    -- upvalues: u5 (copy), LocalPlayer (copy)
    local v9 = u5(LocalPlayer:GetAttribute("RankPlacements"))[p8];

    return tonumber(v9) or 0;
end;

local function _(p10) -- Line: 76
    -- upvalues: u5 (copy), Workspace (copy), LocalPlayer (copy)
    local v11 = u5(Workspace:GetAttribute("RankedGods"))[p10];
    local v12;

    if typeof(v11) == "table" then
        v12 = table.find(v11, LocalPlayer.UserId) ~= nil;
    else
        v12 = false;
    end;

    return v12;
end;

local function u24(p13, p14) -- Line: 82
    -- upvalues: u3 (copy), u5 (copy), Workspace (copy), LocalPlayer (copy)
    local v15 = u3[p14];

    if not v15 then
        return nil;
    end;

    local v16 = tonumber(p13) or 0;
    local math_max_ret = math.max(0, v16);

    for i, v in ipairs(v15) do
        if v.min <= math_max_ret then
            local v17 = v15[i - 1];
            local v18;

            if v17 and v17.top then
                local v19 = u5(Workspace:GetAttribute("RankedGods"))[p14];
                local v20;

                if typeof(v19) == "table" then
                    v20 = table.find(v19, LocalPlayer.UserId) ~= nil;
                else
                    v20 = false;
                end;

                if v20 then
                    v18 = nil;
                else
                    v18 = v17;
                    v17 = v;
                end;
            else
                v18 = v17;
                v17 = v;
            end;

            local v21 = {
                name = v17.name,
                min = v17.min
            };
            local v22;

            if v18 then
                v22 = v18.name or nil;
            else
                v22 = nil;
            end;

            v21.next = v22;
            local v23;

            if v18 and not v18.top then
                v23 = v18.min or nil;
            else
                v23 = nil;
            end;

            v21.nextmin = v23;
            v21.top = v18 and v18.top or nil;

            return v21;
        end;
    end;

    return {
        name = "Unranked",
        min = 0
    };
end;

local u25 = {
    Unranked = "rbxassetid://125981469994303",
    Wolf = "rbxassetid://78355287626071",
    Tiger = "rbxassetid://76227211350676",
    Demon = "rbxassetid://83066656945371",
    Dragon = "rbxassetid://104728265939518",
    ["Cosmic Threat"] = "rbxassetid://111531290254363",
    Calamity = "rbxassetid://98907003282973",
    God = "rbxassetid://106265317134078"
};
local u26 = {
    Unranked = { Color3.fromRGB(200, 200, 200), Color3.fromRGB(120, 120, 120) },
    Wolf = { Color3.fromRGB(225, 235, 245), Color3.fromRGB(110, 135, 165) },
    Tiger = { Color3.fromRGB(255, 170, 55), Color3.fromRGB(170, 70, 20) },
    Demon = { Color3.fromRGB(225, 50, 50), Color3.fromRGB(75, 8, 14) },
    Dragon = { Color3.fromRGB(255, 205, 70), Color3.fromRGB(35, 130, 70) },
    ["Cosmic Threat"] = { Color3.fromRGB(170, 100, 240), Color3.fromRGB(55, 90, 220) },
    Calamity = { Color3.fromRGB(245, 245, 245), Color3.fromRGB(20, 20, 20) },
    God = { Color3.fromRGB(255, 255, 240), Color3.fromRGB(255, 210, 75) }
};
local u38 = {
    ["Cosmic Threat"] = {
        sequence = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 50, 160)),
            ColorSequenceKeypoint.new(0.3, Color3.fromRGB(160, 110, 230)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(220, 200, 255)),
            ColorSequenceKeypoint.new(0.7, Color3.fromRGB(110, 140, 230)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 70, 180))
        }),

        animate = function(p27, p28) -- Line: 142, Name: animate
            local v29 = math.sin(p28 * 1.15) * 0.38 + math.sin(p28 * 0.62 + 1.7) * 0.14;
            local v30 = math.cos(p28 * 0.47 + 0.8) * 0.09 + math.sin(p28 * 0.93) * 0.05;
            p27.Offset = Vector2.new(v29, v30);
            p27.Rotation = math.sin(p28 * 0.31) * 12;
        end
    },
    Calamity = {
        sequence = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 20, 20)),
            ColorSequenceKeypoint.new(0.3, Color3.fromRGB(80, 80, 80)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(245, 245, 245)),
            ColorSequenceKeypoint.new(0.7, Color3.fromRGB(80, 80, 80)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 15))
        }),

        animate = function(p31, p32) -- Line: 158, Name: animate
            local v33 = math.sin(p32 * 1.15) * 0.38 + math.sin(p32 * 0.62 + 1.7) * 0.14;
            local v34 = math.cos(p32 * 0.47 + 0.8) * 0.09 + math.sin(p32 * 0.93) * 0.05;
            p31.Offset = Vector2.new(-v33, -v34);
            p31.Rotation = -math.sin(p32 * 0.31) * 12;
        end
    },
    God = {
        sequence = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 215, 100)),
            ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 255, 245)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 235, 175)),
            ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 255, 245)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 210, 80))
        }),

        animate = function(p35, p36) -- Line: 174, Name: animate
            local v37 = math.sin(p36 * 0.4) * 0.15 + 1;
            p35.Rotation = p36 * 24 * v37 % 360;
            p35.Offset = Vector2.new(math.sin(p36 * 0.55) * 0.12, math.cos(p36 * 0.41 + 0.3) * 0.07);
        end
    }
};
local u39 = {};
local u40 = tick();
local u41 = nil;

local function u44() -- Line: 190
    -- upvalues: u40 (copy), u39 (copy), u38 (copy)
    local v42 = tick() - u40;

    for i, v in pairs(u39) do
        if i.Parent then
            local v43 = u38[v.tier];

            if v43 and v43.animate then
                v43.animate(i, v42 + v.phase);
            end;
        else
            u39[i] = nil;
        end;
    end;
end;

local u45 = false;
local u46 = false;

local function _() -- Line: 209
    -- upvalues: u45 (ref), u46 (ref), u41 (ref), RunService (copy), u44 (copy)
    if u45 or u46 then
        if not u41 then
            u41 = RunService.Heartbeat:Connect(u44);
        end;
    elseif u41 then
        u41:Disconnect();
        u41 = nil;
    end;
end;

local function _(p47) -- Line: 222
    -- upvalues: u45 (ref), u46 (ref), u41 (ref), RunService (copy), u44 (copy)
    u45 = p47;

    if u45 or u46 then
        if not u41 then
            u41 = RunService.Heartbeat:Connect(u44);
        end;
    elseif u41 then
        u41:Disconnect();
        u41 = nil;
    end;
end;

local function _(p48) -- Line: 227
    -- upvalues: u46 (ref), u45 (ref), u41 (ref), RunService (copy), u44 (copy)
    u46 = p48;

    if u45 or u46 then
        if not u41 then
            u41 = RunService.Heartbeat:Connect(u44);
        end;
    elseif u41 then
        u41:Disconnect();
        u41 = nil;
    end;
end;

local Ranked2 = PlayerGui:WaitForChild("Ranked");
local Container = Ranked2:WaitForChild("Container");
local RankedOther = Container:WaitForChild("RankedOther");
local MatchSearch = Container:WaitForChild("MatchSearch");
task.delay(0.15, function() -- Line: 277
    -- upvalues: UserInputService (copy), Container (copy), MatchSearch (copy)
    if UserInputService.TouchEnabled then
        Container.LineStatus.Position = UDim2.new(0.5, 0, 1, -130);
        MatchSearch.Position = UDim2.new(0.5, 0, 1, -130);
    end;
end);
local ModeContainer = RankedOther:WaitForChild("ModeContainer");
local List = ModeContainer:WaitForChild("List");
local RankedSwitch = ModeContainer:WaitForChild("RankedSwitch");
local BACK = ModeContainer:WaitForChild("BACK");
local RegionVisible = ModeContainer:WaitForChild("RegionVisible");
local PlayerHolder = ModeContainer:WaitForChild("PlayerHolder");
local InviteUi = ModeContainer:WaitForChild("InviteUi");
local Receiver = InviteUi:WaitForChild("Receiver");
local ScrollingFrame = Receiver:WaitForChild("ScrollingFrame");
local TextBox = Receiver:WaitForChild("TextBox");
local Dominant = PlayerHolder:WaitForChild("Dominant");
local Counter = MatchSearch:WaitForChild("Counter");
local ModeWorker = MatchSearch:WaitForChild("ModeWorker");
local UIGradient = MatchSearch:WaitForChild("RealOverlay"):WaitForChild("UIGradient");
local Color3_fromRGB_ret = Color3.fromRGB(72, 72, 72);
Color3.fromRGB(236, 154, 57);
local Color3_fromRGB_ret2 = Color3.fromRGB(0, 125, 6);
local u49 = {
    ["1v1"] = "rbxassetid://133795601107199",
    ["1v1s"] = "rbxassetid://133795601107199",
    ["2v2"] = "rbxassetid://117169709077351",
    ["2v2s"] = "rbxassetid://117169709077351",
    ["3v3"] = "rbxassetid://139669726267144",
    ["3v3s"] = "rbxassetid://139669726267144"
};
spawn(function() -- Line: 351
    -- upvalues: u49 (copy)
    local table_clone_ret = table.clone(u49);

    for _, v in pairs({ "rbxassetid://93030332650834", "rbxassetid://89030584766632" }) do
        table.insert(table_clone_ret, v);
    end;

    if not game.Players.LocalPlayer.PlayerGui:FindFirstChild("MobileJunk") then
        return;
    end;

    for _, v in pairs(u49) do
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Image = v;
        ImageLabel.Size = UDim2.new(0, 0.001, 0, 0.001);
        ImageLabel.Parent = game.Players.LocalPlayer.PlayerGui.MobileJunk;
        game.Debris:AddItem(ImageLabel, 1);
    end;
end);
BACK.Visible = false;
RegionVisible.GameFrame.Visible = false;
local holder = ModeContainer:WaitForChild("holder");
local rankplate = script:WaitForChild("rankplate");
local RankVisibility = ModeContainer:WaitForChild("RankVisibility");
local fake = ModeContainer:WaitForChild("fake");
local rankplate2 = script:WaitForChild("rankplate2");
local u50 = {};

local function u55(p51) -- Line: 383
    local v52 = tonumber(p51) or 0;
    local math_floor_ret = math.floor(v52);
    local v53 = tostring(math_floor_ret);
    local v54;

    repeat
        v53, v54 = v53:gsub("^(-?%d+)(%d%d%d)", "%1,%2");
    until v54 == 0;

    return v53;
end;

local function u62(p56, p57) -- Line: 233
    -- upvalues: u38 (copy), u39 (copy), u26 (copy)
    if not p56 then
        return;
    end;

    local v58 = p56:FindFirstChildOfClass("UIGradient");

    if not v58 then
        return;
    end;

    local v59 = u38[p57];

    if v59 then
        v58.Color = v59.sequence;
        local v60 = u39[v58];

        if not v60 or v60.tier ~= p57 then
            u39[v58] = {
                tier = p57,
                phase = math.random() * 100
            };
        end;

        return;
    end;

    if u39[v58] then
        u39[v58] = nil;
        v58.Offset = Vector2.new(0, 0);
        v58.Rotation = 0;
    end;

    local v61 = u26[p57];

    if not v61 then
        return;
    end;

    v58.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, v61[1]), ColorSequenceKeypoint.new(1, v61[2]) });
end;

local u63 = {};
local u64 = false;
local u65 = nil;
local u66 = {};
local u67 = nil;
local u68 = {};
local u69 = "idle";
local u70 = 0;
local u71 = false;
local u72 = false;
local u73 = false;
local u74 = false;
local u75 = { "1v1s", "2v2s", "3v3s" };
local u76 = nil;
local u77 = {};
local u78 = {};
local u79 = false;
local u80 = nil;
local u81 = nil;
local u82 = 0;
local u83 = {};
local u84 = nil;

for _, child in ipairs(holder:GetChildren()) do
    if child:IsA("GuiObject") and (child.Name ~= "UIListLayout" and child.Name ~= "UIGridLayout") then
        child:Destroy();
    end;
end;

local line = script:WaitForChild("line");
local v85 = { "1v1s", "2v2s", "3v3s" };

for i, v in ipairs(v85) do
    local v86 = rankplate:Clone();
    v86.Name = v;
    v86.LayoutOrder = 2 * i - 1;
    v86.Parent = holder;
    u50[v] = v86;

    if v ~= "1v1s" then
        v86.mode.Position = UDim2.new(0.55, 0, 0.15, 0);
    end;

    if i < #v85 then
        local v87 = line:Clone();
        v87.LayoutOrder = 2 * i;
        v87.Parent = holder;
    end;
end;

local function u98(p88) -- Line: 429
    -- upvalues: u50 (copy), u5 (copy), LocalPlayer (copy), u24 (copy), u55 (copy), u62 (copy), u25 (copy), u63 (copy), TweenService (copy)
    local v89 = u50[p88];

    if not (v89 and v89.Parent) then
        return;
    end;

    local v90 = u5(LocalPlayer:GetAttribute("RankDatas"))[p88];
    local v91 = tonumber(v90) or 0;
    local v92 = u24(v91, p88);
    local v93 = v92 and (v92.name or "Unranked") or "Unranked";
    local mode = v89:FindFirstChild("mode");

    if mode then
        mode.Text = p88:gsub("s$", "");
    end;

    local elo = v89:FindFirstChild("elo");

    if elo then
        elo.Text = u55(v91);
        u62(elo, v93);
    end;

    local rank = v89:FindFirstChild("rank");

    if rank and (rank:IsA("ImageLabel") or rank:IsA("ImageButton")) then
        rank.Image = u25[v93] or "rbxassetid://125981469994303";
    end;

    local current = v89:FindFirstChild("current");

    if current then
        current.Text = v93:upper();
    end;

    local v94;

    if v92 then
        v94 = v92.next;
    else
        v94 = v92;
    end;

    local v95;

    if v92 then
        v95 = v92.nextmin;
    else
        v95 = v92;
    end;

    local target = v89:FindFirstChild("target");
    local data = v89:FindFirstChild("data");
    local v96;

    if v95 then
        if target then
            target.Text = v94 and v94:upper() or "";
        end;

        if data then
            data.Text = string.format("%d/%d", v91, v95);
        end;

        v96 = math.clamp(v91 / v95, 0, 1);
    else
        if target then
            target.Text = v94 and v94:upper() or "MAX";
        end;

        if data then
            data.Text = v92 and v92.top or u55(v91) .. " POINTS";
            v96 = 1;
        else
            v96 = 1;
        end;
    end;

    local v97 = v89:FindFirstChild("barback") and v89.barback:FindFirstChild("realfiller");

    if v97 then
        if u63[p88] then
            u63[p88]:Cancel();
        end;

        u63[p88] = TweenService:Create(v97, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(v96, 0, 1, 0)
        });
        u63[p88]:Play();
    end;
end;

local function u99() -- Line: 498
    -- upvalues: u50 (copy), u98 (copy)
    for i in pairs(u50) do
        u98(i);
    end;
end;

task.delay(1.5, function() -- Line: 505
    -- upvalues: LocalPlayer (copy), u99 (copy), Workspace (copy), u50 (copy), u98 (copy)
    local v100 = tick();

    repeat
        task.wait(0.25);
    until LocalPlayer:GetAttribute("RankDatas") or tick() - v100 >= 4.5;

    wait(0.5);
    LocalPlayer:GetAttributeChangedSignal("RankDatas"):Connect(u99);
    LocalPlayer:GetAttributeChangedSignal("RankPlacements"):Connect(u99);
    Workspace:GetAttributeChangedSignal("RankedGods"):Connect(u99);

    for i in pairs(u50) do
        u98(i);
    end;
end);
holder.Visible = false;
RankedSwitch.MouseButton1Click:Connect(function() -- Line: 520
    -- upvalues: Workspace (copy), holder (copy), fake (copy), u50 (copy), u98 (copy)
    shared.sfx({
        SoundId = "rbxassetid://6895079853",
        Volume = 0.5,
        Parent = Workspace
    }):Play();

    if holder.Visible then
        holder.Visible = false;

        return;
    end;

    fake.Visible = false;
    holder.Visible = true;

    for i in pairs(u50) do
        u98(i);
    end;
end);
local u101 = false;

local function u106() -- Line: 540
    -- upvalues: u101 (ref), fake (copy), u3 (copy), rankplate2 (copy), u55 (copy), u62 (copy), u25 (copy)
    if u101 then
        return;
    end;

    u101 = true;

    for _, child in ipairs(fake:GetChildren()) do
        if child:IsA("GuiObject") and (child.Name ~= "UIListLayout" and child.Name ~= "UIGridLayout") then
            child:Destroy();
        end;
    end;

    local v102 = u3["1v1s"];
    local v103 = #v102;

    for i = 1, v103 do
        local v104 = v102[v103 - i + 1];
        local v105 = rankplate2:Clone();
        v105.Name = v104.name;
        v105.LayoutOrder = i;
        v105.target.Text = v104.name:upper();
        v105.elo.Text = v104.top or u55(v104.min);
        u62(v105.elo, v104.name);
        u62(v105.target, v104.name);

        if v105:FindFirstChild("rank") and v105.rank:IsA("ImageLabel") then
            v105.rank.Image = u25[v104.name] or "rbxassetid://78355287626071";
        end;

        v105.Parent = fake;
        local _ = i;
    end;
end;

local u107 = fake:FindFirstChildOfClass("UIGridLayout") or fake:FindFirstChildOfClass("UIListLayout");
local u108 = fake:FindFirstChildOfClass("UIPadding");

local function _() -- Line: 577
    -- upvalues: u108 (copy)
    return not u108 and 0 or u108.PaddingTop.Offset + u108.PaddingBottom.Offset;
end;

local function v109() -- Line: 585
    -- upvalues: u107 (copy), fake (copy)
    if u107 then
        fake.CanvasSize = UDim2.new(0, 0, 0, u107.AbsoluteContentSize.Y + 20);
    end;
end;

if u107 then
    if u107 then
        fake.CanvasSize = UDim2.new(0, 0, 0, u107.AbsoluteContentSize.Y + 20);
    end;

    u107:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(v109);
end;

fake.Visible = false;
RankVisibility.MouseButton1Click:Connect(function() -- Line: 599
    -- upvalues: Workspace (copy), fake (copy), holder (copy), u101 (ref), u106 (copy)
    shared.sfx({
        SoundId = "rbxassetid://6895079853",
        Volume = 0.25,
        Parent = Workspace
    }):Play();

    if fake.Visible then
        fake.Visible = false;

        return;
    end;

    holder.Visible = false;

    if not u101 then
        u106();
    end;

    fake.Visible = true;
end);
holder:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 616
    -- upvalues: holder (copy), u45 (ref), u46 (ref), u41 (ref), RunService (copy), u44 (copy)
    u45 = holder.Visible;

    if u45 or u46 then
        if not u41 then
            u41 = RunService.Heartbeat:Connect(u44);
        end;
    elseif u41 then
        u41:Disconnect();
        u41 = nil;
    end;
end);
fake:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 620
    -- upvalues: fake (copy), u46 (ref), u45 (ref), u41 (ref), RunService (copy), u44 (copy)
    u46 = fake.Visible;

    if u45 or u46 then
        if not u41 then
            u41 = RunService.Heartbeat:Connect(u44);
        end;
    elseif u41 then
        u41:Disconnect();
        u41 = nil;
    end;
end);
u45 = holder.Visible;

if u45 or u46 then
    u41 = u41 or RunService.Heartbeat:Connect(u44);
elseif u41 then
    u41:Disconnect();
    u41 = nil;
end;

u46 = fake.Visible;

if u45 or u46 then
    if not u41 then
        u41 = RunService.Heartbeat:Connect(u44);
    end;
elseif u41 then
    u41:Disconnect();
    u41 = nil;
end;

for _, child in ipairs(PlayerHolder:GetChildren()) do
    if child:IsA("ImageButton") and child.Name ~= "Dominant" then
        u65 = child:Clone();
        u65.Parent = script;
        u65.Name = "SlotTemplate";
        u65.Image = "";
        local v110 = u65:FindFirstChildOfClass("TextLabel");

        if v110 then
            v110.Text = "+";
        end;

        break;
    end;
end;

local function _() -- Line: 643
    -- upvalues: LocalPlayer (copy)
    return not LocalPlayer:GetAttribute("TeleportingNow");
end;

local function _(u111) -- Line: 648
    -- upvalues: Players (copy)
    local success, result = pcall(function() -- Line: 649
        -- upvalues: Players (ref), u111 (copy)
        return Players:GetUserThumbnailAsync(u111, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420);
    end);

    return success and result and result or "";
end;

local function _(p112) -- Line: 656
    if typeof(p112) ~= "string" then
        return nil;
    end;

    local v113 = p112:match("FOUND MATCH vs (.+) %- WAITING FOR OPPONENT SYNC");

    if v113 and v113 ~= "" then
        return v113;
    end;

    return nil;
end;

local u114 = {
    token = 0,
    task = nil
};

local function _() -- Line: 673
    -- upvalues: u114 (copy)
    local v115 = u114;
    v115.token = v115.token + 1;

    if u114.task then
        task.cancel(u114.task);
        u114.task = nil;
    end;
end;

local function _(p116) -- Line: 681
    -- upvalues: u114 (copy), ModeWorker (copy)
    local v117 = u114;
    v117.token = v117.token + 1;

    if u114.task then
        task.cancel(u114.task);
        u114.task = nil;
    end;

    ModeWorker.Text = p116 or "";
end;

local function u125(p118, p119, p120) -- Line: 686
    -- upvalues: u114 (copy), ModeWorker (copy), MatchSearch (copy)
    local v121 = u114;
    v121.token = v121.token + 1;

    if u114.task then
        task.cancel(u114.task);
        u114.task = nil;
    end;

    local token = u114.token;
    local u122 = p119 or 0.6;
    local u123 = p120 or { p118 .. ".", p118 .. "..", p118 .. "..." };
    ModeWorker.Text = u123[1];
    u114.task = task.spawn(function() -- Line: 700
        -- upvalues: u114 (ref), token (copy), MatchSearch (ref), ModeWorker (ref), u123 (copy), u122 (copy)
        local v124 = 1;

        while u114.token == token and MatchSearch.Visible do
            ModeWorker.Text = u123[v124];
            v124 = v124 % #u123 + 1;
            task.wait(u122);
        end;
    end);
end;

local function u134(p126, p127, u128) -- Line: 711
    -- upvalues: LocalPlayer (copy), u83 (ref), ScrollingFrame (copy), u77 (ref), Players (copy), u78 (copy), u68 (ref), u1 (copy)
    if not (p126 and (p127 and (u128 and u128 ~= LocalPlayer.UserId))) then
        return;
    end;

    local v129 = u83[u128];

    if v129 and v129.Parent then
        return v129;
    end;

    local ImageButton = script:FindFirstChild("ImageButton");

    if ImageButton then
        local v130 = ImageButton:Clone();
        v130.Parent = ScrollingFrame;
        table.insert(u77, v130);
        u83[u128] = v130;
        v130:SetAttribute("Username", p126);
        v130:SetAttribute("DisplayName", p127);
        v130:SetAttribute("UserId", u128);
        v130.TextLabel.Text = p127;
        v130.TextLabel.TextLabel.Text = "(@" .. p126 .. ")";
        local success, result = pcall(function() -- Line: 734
            -- upvalues: Players (ref), u128 (copy)
            return Players:GetUserThumbnailAsync(u128, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100);
        end);

        if success then
            v130.Avatar.Image = result;
        end;

        v130.MouseButton1Up:Connect(function() -- Line: 739
            -- upvalues: u128 (copy), LocalPlayer (ref), Players (ref), u78 (ref), u68 (ref), u1 (ref)
            local v131 = "Invite_" .. u128;

            if LocalPlayer:GetAttribute("TeleportingNow") then
                if shared and shared.createNotification then
                    shared.createNotification({
                        Title = "RANKED",
                        Text = "You are currently being teleported..",
                        Duration = 2
                    });
                end;

                return;
            end;

            local PlayerByUserId = Players:GetPlayerByUserId(u128);

            if PlayerByUserId and PlayerByUserId:GetAttribute("InQueue") then
                if shared and shared.createNotification then
                    shared.createNotification({
                        Title = "PARTY",
                        Text = "Cannot invite - player is in queue",
                        Duration = 2
                    });
                end;

                return;
            end;

            if PlayerByUserId then
                local Character = PlayerByUserId.Character;
                local v132;

                if Character then
                    v132 = Character:FindFirstChildOfClass("Humanoid");
                else
                    v132 = Character;
                end;

                if Character then
                    if v132 then
                        if v132.Health > 0 then
                            v132 = not PlayerByUserId:GetAttribute("Lost");
                        else
                            v132 = false;
                        end;
                    end;
                else
                    v132 = Character;
                end;

                if not v132 then
                    if shared and shared.createNotification then
                        shared.createNotification({
                            Title = "PARTY",
                            Text = "Cannot invite - player is out of the match",
                            Duration = 2
                        });
                    end;

                    return;
                end;
            end;

            if not u78[v131] or tick() - u78[v131] >= 20 then
                for _, v in ipairs(u68) do
                    if v.UserId == u128 then
                        if shared and shared.createNotification then
                            shared.createNotification({
                                Title = "PARTY",
                                Text = "Already in your party",
                                Duration = 2
                            });
                        end;

                        return;
                    end;
                end;

                u1.queuehandler:FireServer("InvitePlayer", u128);

                return;
            end;

            local v133 = 20 - (tick() - u78[v131]);
            local math_ceil_ret = math.ceil(v133);

            if shared and shared.createNotification then
                shared.createNotification({
                    Title = "PARTY",
                    Duration = 2,
                    Text = "Recently rejected. Wait " .. math_ceil_ret .. " seconds"
                });
            end;
        end);

        return v130;
    end;
end;

local function v135() -- Line: 794
    -- upvalues: ScrollingFrame (copy), u77 (ref), u83 (ref), Players (copy), LocalPlayer (copy), u134 (copy)
    for _, child in ipairs(ScrollingFrame:GetChildren()) do
        if child:IsA("Frame") or child:IsA("ImageButton") then
            child:Destroy();
        end;
    end;

    u77 = {};
    u83 = {};

    for _, v in ipairs(Players:GetPlayers()) do
        if v ~= LocalPlayer then
            u134(v.Name, v.DisplayName, v.UserId);
        end;
    end;
end;

Players.PlayerRemoving:Connect(function(p136) -- Line: 812
    -- upvalues: u83 (ref), u77 (ref)
    if not p136 then
        return;
    end;

    local v137 = u83[p136.UserId];

    for i = #u77, 1, -1 do
        local v138 = u77[i];

        if v138 == v137 or v138 and v138:GetAttribute("UserId") == p136.UserId then
            if v138 then
                v138:Destroy();
            end;

            table.remove(u77, i);
            u83[p136.UserId] = nil;

            return;
        end;

        local _ = i;
    end;
end);
Players.PlayerAdded:Connect(function(u139) -- Line: 830
    -- upvalues: LocalPlayer (copy), Receiver (copy), u134 (copy)
    if u139 ~= LocalPlayer then
        task.delay(0.5, function() -- Line: 832
            -- upvalues: u139 (copy), Receiver (ref), u134 (ref)
            if u139.Parent and Receiver.Visible then
                u134(u139.Name, u139.DisplayName, u139.UserId);
            end;
        end);
    end;
end);
local v140 = ScrollingFrame:FindFirstChildOfClass("UIGridLayout");

local function v141() -- Line: 843
    -- upvalues: ScrollingFrame (copy)
    local UIGridLayout = ScrollingFrame.UIGridLayout;

    if UIGridLayout then
        ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, UIGridLayout.AbsoluteContentSize.Y);
    end;
end;

if v140 then
    local UIGridLayout = ScrollingFrame.UIGridLayout;

    if UIGridLayout then
        ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, UIGridLayout.AbsoluteContentSize.Y);
    end;

    v140:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(v141);
end;

local function u143(p142) -- Line: 856
    return tostring(p142 or ""):match("^%s*(.-)%s*$");
end;

local function u146(p144, p145) -- Line: 861
    if p145 == "" then
        return true;
    end;

    local Attribute = p144:GetAttribute("Username");
    local Attribute2 = p144:GetAttribute("DisplayName");

    if not (Attribute and Attribute2) and p144:FindFirstChild("TextLabel") then
        Attribute2 = Attribute2 or p144.TextLabel.Text;

        if p144.TextLabel:FindFirstChild("TextLabel") then
            Attribute = Attribute or p144.TextLabel.TextLabel.Text:match("@(.+)%)");
        end;
    end;

    local string_lower_ret = string.lower((tostring(Attribute or "")));
    local string_lower_ret2 = string.lower((tostring(Attribute2 or "")));

    return string.sub(string_lower_ret, 1, #p145) == p145 and true or string.sub(string_lower_ret2, 1, #p145) == p145;
end;

local function u150(p147) -- Line: 881
    -- upvalues: u143 (copy), ScrollingFrame (copy), u77 (ref), u146 (copy)
    local string_lower_ret = string.lower(u143(p147));
    ScrollingFrame.CanvasPosition = Vector2.new(0, 0);

    for i = #u77, 1, -1 do
        local v148 = u77[i];
        local v149;

        if v148 and v148.Parent then
            v148.Visible = u146(v148, string_lower_ret);
            v149 = i;
        else
            table.remove(u77, i);
            v149 = i;
        end;
    end;

    local UIGridLayout = ScrollingFrame.UIGridLayout;

    if UIGridLayout then
        ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, UIGridLayout.AbsoluteContentSize.Y);
    end;
end;

TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 899
    -- upvalues: u150 (copy), TextBox (copy)
    u150(TextBox.Text);
end);

for _, v in ipairs({ List:WaitForChild("DUELS"), List:WaitForChild("BATTLE ROYALE"), List:WaitForChild("HUB") }) do
    u66[v.Name] = {
        Text = v:WaitForChild("TextLabel").Text,
        TextSize = v:WaitForChild("TextLabel").TextSize,
        Image = v:WaitForChild("ImageLabel").Image
    };
end;

local TextColor3 = Counter.TextColor3;
local u151 = 0;
local u152 = {
    threadtoken = 0,
    colortween = nil
};

local function _() -- Line: 922
    -- upvalues: u152 (copy)
    if u152.colortween then
        u152.colortween:Cancel();
        u152.colortween = nil;
    end;
end;

local function _(p153, p154) -- Line: 929
    -- upvalues: u152 (copy), TweenService (copy), Counter (copy)
    if u152.colortween then
        u152.colortween:Cancel();
        u152.colortween = nil;
    end;

    if not p154 or p154 <= 0 then
        Counter.TextColor3 = p153;

        return;
    end;

    u152.colortween = TweenService:Create(Counter, TweenInfo.new(p154), {
        TextColor3 = p153
    });
    u152.colortween:Play();
end;

local function _(p155) -- Line: 941
    return string.format("%02d:%02d", math.floor(p155 / 60), p155 % 60);
end;

local function u160(p156) -- Line: 946
    -- upvalues: u152 (copy), u151 (ref), Counter (copy), TextColor3 (copy)
    local v157 = u152;
    v157.threadtoken = v157.threadtoken + 1;
    local threadtoken = u152.threadtoken;
    u151 = 0;
    Counter.Text = "00:00";
    local v158 = p156 and Color3.fromRGB(209, 61, 64) or TextColor3;

    if u152.colortween then
        u152.colortween:Cancel();
        u152.colortween = nil;
    end;

    Counter.TextColor3 = v158;
    task.spawn(function() -- Line: 955
        -- upvalues: u152 (ref), threadtoken (copy), Counter (ref), u151 (ref)
        while u152.threadtoken == threadtoken do
            local v159 = u151;
            Counter.Text = string.format("%02d:%02d", math.floor(v159 / 60), v159 % 60);
            u151 = u151 + 1;
            task.wait(1);
        end;
    end);
end;

local function _() -- Line: 965
    -- upvalues: PlayerHolder (copy)
    for _, child in ipairs(PlayerHolder:GetChildren()) do
        if child:IsA("ImageButton") and child.Name ~= "Dominant" then
            local v161 = child:FindFirstChildOfClass("UIStroke") or child:FindFirstChild("UIStroke", true);

            if v161 then
                v161.Color = Color3.new(1, 1, 1);
            end;
        end;
    end;
end;

local function _(p162, p163) -- Line: 977
    -- upvalues: u152 (copy), Counter (copy), TextColor3 (copy), u151 (ref)
    local v164 = u152;
    v164.threadtoken = v164.threadtoken + 1;

    if not p163 then
        if u152.colortween then
            u152.colortween:Cancel();
            u152.colortween = nil;
        end;

        Counter.TextColor3 = TextColor3;
    end;

    if not p162 then
        Counter.Text = "00:00";
        u151 = 0;
    end;
end;

local function u170(u165, p166) -- Line: 992
    -- upvalues: UIGradient (copy), RunService (copy)
    local Value = UIGradient.Color.Keypoints[1].Value;

    if Value == u165 then
        return;
    end;

    if p166 then
        UIGradient.Color = ColorSequence.new(u165);

        return;
    end;

    local u167 = tick();
    local u168 = nil;
    u168 = RunService.Heartbeat:Connect(function() -- Line: 1005
        -- upvalues: u167 (copy), UIGradient (ref), Value (copy), u165 (copy), u168 (ref)
        local v169 = (tick() - u167) / 0.2;
        local math_min_ret = math.min(v169, 1);
        UIGradient.Color = ColorSequence.new(Value:Lerp(u165, math_min_ret));

        if math_min_ret >= 1 and u168 then
            u168:Disconnect();
        end;
    end);
    task.delay(0.35, function() -- Line: 1011
        -- upvalues: u168 (ref)
        if u168 then
            u168:Disconnect();
        end;
    end);
end;

local function u174(p171, p172) -- Line: 1017
    -- upvalues: TweenService (copy), Debris (copy)
    if p171.Image == p172 then
        return;
    end;

    local v173 = p171:Clone();
    v173.Parent = p171.Parent;
    v173.Image = p171.Image;
    v173.ZIndex = p171.ZIndex + 1;
    p171.Image = p172;
    p171.ImageTransparency = 1;
    TweenService:Create(p171, TweenInfo.new(0.2), {
        ImageTransparency = 0
    }):Play();
    TweenService:Create(v173, TweenInfo.new(0.2), {
        ImageTransparency = 1
    }):Play();
    Debris:AddItem(v173, 0.2);
end;

local function _(p175) -- Line: 1033
    -- upvalues: u69 (ref), u73 (ref), Color3_fromRGB_ret (copy), UIGradient (copy), u114 (copy), ModeWorker (copy), RankedOther (copy), MatchSearch (copy), Container (copy), u160 (copy)
    u69 = "queued";
    u73 = false;
    local v176 = Color3_fromRGB_ret;

    if UIGradient.Color.Keypoints[1].Value ~= v176 then
        UIGradient.Color = ColorSequence.new(v176);
    end;

    local v177 = u114;
    v177.token = v177.token + 1;

    if u114.task then
        task.cancel(u114.task);
        u114.task = nil;
    end;

    ModeWorker.Text = p175 or "";
    RankedOther.Visible = false;
    MatchSearch.Visible = true;
    local realholder = Container:FindFirstChild("realholder");

    if realholder then
        realholder.Visible = false;
    end;

    u160();
end;

local function u182() -- Line: 1046
    -- upvalues: u114 (copy), u67 (ref), u152 (copy), Counter (copy), TextColor3 (copy), u151 (ref), MatchSearch (copy), u69 (ref), u73 (ref), LocalPlayer (copy), RankedOther (copy), ModeWorker (copy), Color3_fromRGB_ret (copy), UIGradient (copy)
    local v178 = u114;
    v178.token = v178.token + 1;

    if u114.task then
        task.cancel(u114.task);
        u114.task = nil;
    end;

    if u67 then
        u67();
        u67 = nil;
    end;

    local v179 = u152;
    v179.threadtoken = v179.threadtoken + 1;

    if u152.colortween then
        u152.colortween:Cancel();
        u152.colortween = nil;
    end;

    Counter.TextColor3 = TextColor3;
    Counter.Text = "00:00";
    u151 = 0;
    MatchSearch.Visible = false;
    u69 = "idle";
    u73 = false;
    local v180 = not (shared and shared.globalswitch == false);
    local Character = LocalPlayer.Character;

    if Character:FindFirstChild("Freeze") or (Character:FindFirstChild("Ragdoll") or Character:FindFirstChild("Slowed")) then
        v180 = false;
    end;

    RankedOther.Visible = v180;
    ModeWorker.Text = "";
    local v181 = Color3_fromRGB_ret;

    if UIGradient.Color.Keypoints[1].Value == v181 then
        return;
    end;

    UIGradient.Color = ColorSequence.new(v181);
end;

local function u199(u183) -- Line: 1072
    -- upvalues: u67 (ref), u170 (copy), u73 (ref), LocalPlayer (copy), u114 (copy), ModeWorker (copy), MatchSearch (copy), UserInputService (copy), GuiService (copy), PlayerGui (copy), u68 (ref), u152 (copy), TweenService (copy), Counter (copy), u151 (ref), u69 (ref), u1 (copy), u79 (ref), u125 (copy), u64 (ref), u84 (ref), Color3_fromRGB_ret (copy)
    if u67 then
        u67();
    end;

    local u184 = {};
    local u185 = {};

    u67 = function() -- Line: 1078
        -- upvalues: u184 (copy), u185 (copy)
        for _, v in pairs(u184) do
            v:Disconnect();
        end;

        for _, v in pairs(u185) do
            task.cancel(v);
        end;
    end;

    local u186 = false;
    local Color3_fromRGB_ret3 = Color3.fromRGB(135, 0, 2);
    local Color3_fromRGB_ret4 = Color3.fromRGB(72, 72, 72);
    local u187 = tick();
    local u188 = false;
    u170(Color3_fromRGB_ret4);

    local function u191() -- Line: 1096
        -- upvalues: u73 (ref), LocalPlayer (ref), u186 (ref), u188 (ref), u187 (copy), u170 (ref), Color3_fromRGB_ret3 (copy), u114 (ref), ModeWorker (ref), u185 (copy), Color3_fromRGB_ret4 (copy)
        if u73 then
            return;
        end;

        if LocalPlayer:GetAttribute("TeleportingNow") or (u186 or (u188 or tick() - u187 <= 0.8265)) then
            return;
        end;

        u188 = true;
        u170(Color3_fromRGB_ret3);
        script["tsb UI 1v1 queue exit hover (1)"]:Play();
        local v189 = u114;
        v189.token = v189.token + 1;

        if u114.task then
            task.cancel(u114.task);
            u114.task = nil;
        end;

        ModeWorker.Text = "Exit Queue?";

        if u185[1] then
            task.cancel(u185[1]);
        end;

        u185[1] = task.delay(3, function() -- Line: 1108
            -- upvalues: u186 (ref), u170 (ref), Color3_fromRGB_ret4 (ref), u114 (ref), ModeWorker (ref)
            if not u186 then
                u170(Color3_fromRGB_ret4);
                local v190 = u114;
                v190.token = v190.token + 1;

                if u114.task then
                    task.cancel(u114.task);
                    u114.task = nil;
                end;

                ModeWorker.Text = "Exit Queue?";
            end;
        end);
    end;

    u184[1] = MatchSearch.MouseEnter:Connect(u191);
    u184[2] = MatchSearch.MouseLeave:Connect(function() -- Line: 1119
        -- upvalues: u73 (ref), u186 (ref), u187 (copy), u188 (ref), u185 (copy), u170 (ref), Color3_fromRGB_ret4 (copy), ModeWorker (ref), u183 (copy)
        if u73 then
            return;
        end;

        if u186 or tick() - u187 <= 0.8265 then
            return;
        end;

        u188 = false;

        if u185[1] then
            task.cancel(u185[1]);
        end;

        u170(Color3_fromRGB_ret4);
        ModeWorker.Text = u183;
    end);
    task.delay(0.8265, function() -- Line: 1130
        -- upvalues: UserInputService (ref), GuiService (ref), PlayerGui (ref), MatchSearch (ref), u191 (copy)
        local v192 = UserInputService:GetMouseLocation() - GuiService:GetGuiInset();
        local GuiObjectsAtPosition = PlayerGui:GetGuiObjectsAtPosition(v192.X, v192.Y);

        for _, v in pairs(GuiObjectsAtPosition) do
            if tostring(v) == tostring(MatchSearch) then
                u191();

                return;
            end;
        end;
    end);

    local function u194() -- Line: 1143
        -- upvalues: u68 (ref), LocalPlayer (ref)
        local v193 = true;

        for _, v in ipairs(u68) do
            if v.UserId == LocalPlayer.UserId then
                v193 = v.IsLeader;
                break;
            end;
        end;

        if v193 then
            return true;
        end;

        if shared and shared.createNotification then
            shared.createNotification({
                Title = "PARTY",
                Text = "You are not the party leader",
                Duration = 3
            });
        end;

        return false;
    end;

    u184[3] = MatchSearch.MouseButton1Up:Connect(function() -- Line: 1164
        -- upvalues: u73 (ref), u187 (copy), u194 (copy), LocalPlayer (ref), u186 (ref), u114 (ref), ModeWorker (ref), u185 (copy), u183 (copy), u170 (ref), Color3_fromRGB_ret4 (copy), u152 (ref), TweenService (ref), Counter (ref), u151 (ref), u184 (copy), u69 (ref), u1 (ref), u79 (ref), u125 (ref), u64 (ref), u84 (ref), Color3_fromRGB_ret (ref)
        if u73 then
            return;
        end;

        if tick() - u187 <= 0.8265 or (not u194() or LocalPlayer:GetAttribute("TeleportingNow")) then
            return;
        end;

        if not u186 then
            u186 = true;
            script["tsb UI 1v1 queue exit first click (1)"]:Play();
            local v195 = u114;
            v195.token = v195.token + 1;

            if u114.task then
                task.cancel(u114.task);
                u114.task = nil;
            end;

            ModeWorker.Text = "Sure?";

            if u185[1] then
                task.cancel(u185[1]);
            end;

            if u185[2] then
                task.cancel(u185[2]);
            end;

            u185[2] = task.delay(3, function() -- Line: 1177
                -- upvalues: u186 (ref), u183 (ref), u114 (ref), ModeWorker (ref), u170 (ref), Color3_fromRGB_ret4 (ref)
                u186 = false;
                local v196 = u114;
                v196.token = v196.token + 1;

                if u114.task then
                    task.cancel(u114.task);
                    u114.task = nil;
                end;

                ModeWorker.Text = u183 or "";
                u170(Color3_fromRGB_ret4);
            end);

            return;
        end;

        local Color3_fromRGB_ret5 = Color3.fromRGB(209, 61, 64);

        if u152.colortween then
            u152.colortween:Cancel();
            u152.colortween = nil;
        end;

        u152.colortween = TweenService:Create(Counter, TweenInfo.new(0.5), {
            TextColor3 = Color3_fromRGB_ret5
        });
        u152.colortween:Play();
        local v197 = u152;
        v197.threadtoken = v197.threadtoken + 1;
        Counter.Text = "00:00";
        u151 = 0;

        for _, v in pairs(u184) do
            if v then
                v:Disconnect();
            end;
        end;

        if u185[2] then
            task.cancel(u185[2]);
        end;

        if u69 == "teleporting" then
            return;
        end;

        u1.queuehandler:FireServer("LeaveQueue");
        u79 = true;
        u73 = true;
        u69 = "leaving";
        u125("Leaving", 0.45, { "Leaving.", "Leaving..", "Leaving..." });
        task.delay(3, function() -- Line: 1201
            -- upvalues: u69 (ref), u79 (ref), u73 (ref), u64 (ref), u84 (ref), u114 (ref), ModeWorker (ref), u170 (ref), Color3_fromRGB_ret (ref)
            if u69 == "leaving" then
                u79 = false;
                u73 = false;

                if u64 then
                    u69 = "queued";

                    if u84 then
                        local v198 = u114;
                        v198.token = v198.token + 1;

                        if u114.task then
                            task.cancel(u114.task);
                            u114.task = nil;
                        end;

                        ModeWorker.Text = u84 or "";
                    end;

                    u170(Color3_fromRGB_ret);

                    return;
                end;

                u69 = "idle";
            end;
        end);
        script["tsb UI 1v1 queue exit confirm (1)"]:Play();
        u170(Color3.fromRGB(125, 0, 2));
    end);
end;

local function u205(p200, p201, p202) -- Line: 1225
    -- upvalues: u80 (ref), u70 (ref)
    local v203 = tostring(p200) .. "::" .. tostring(p201);
    local v204 = tick();

    if u80 == v203 and v204 - u70 < 1.2 then
        return;
    end;

    u80 = v203;
    u70 = v204;

    if shared and shared.createNotification then
        shared.createNotification({
            Title = p200,
            Text = p201,
            Duration = p202 or 2
        });
    end;
end;

local function u208() -- Line: 1242
    -- upvalues: u68 (ref), LocalPlayer (copy)
    local v206 = u68 and #u68 or 0;
    local v207;

    if v206 > 1 then
        v207 = false;

        for _, v in ipairs(u68) do
            if v.UserId == LocalPlayer.UserId then
                return v206, v.IsLeader == true;
            end;
        end;
    else
        v207 = true;
    end;

    return v206, v207;
end;

local function u215(p209) -- Line: 1260
    -- upvalues: u79 (ref), u64 (ref), LocalPlayer (copy), u208 (copy), u205 (copy), u84 (ref), u1 (copy), u69 (ref), u73 (ref), Color3_fromRGB_ret (copy), UIGradient (copy), u114 (copy), ModeWorker (copy), RankedOther (copy), MatchSearch (copy), Container (copy), u160 (copy), u125 (copy), u81 (ref), u182 (copy)
    if u79 or (u64 or LocalPlayer:GetAttribute("TeleportingNow")) then
        return;
    end;

    if not p209 then
        return;
    end;

    local v210, v211 = u208();

    if v210 > 1 and not v211 then
        u205("PARTY", "Only the party leader can queue.", 3);

        return;
    end;

    if p209 == "1v1s" and v210 > 1 then
        u205("QUEUE", "Party too big for 1v1s.", 3);

        return;
    end;

    if p209 == "2v2s" and v210 > 2 then
        u205("QUEUE", "Party too big for 2v2s.", 3);

        return;
    end;

    if p209 == "3v3s" and v210 > 3 then
        u205("QUEUE", "Party too big for 3v3s.", 3);

        return;
    end;

    if p209 == "BR Solos" and v210 > 1 then
        u205("QUEUE", "BR Solos can\'t be queued with a party.", 3);

        return;
    end;

    if p209 == "BR Duos" and v210 > 2 then
        u205("QUEUE", "Party too big for BR Duos.", 3);

        return;
    end;

    local v212;

    if p209 == "BR Solos" then
        v212 = false;
    else
        v212 = p209 ~= "BR Duos";
    end;

    u79 = true;
    u84 = p209;
    u1.queuehandler:FireServer("JoinQueue", {
        Mode = p209,
        IsRanked = v212
    });
    u69 = "queued";
    u73 = false;
    local v213 = Color3_fromRGB_ret;

    if UIGradient.Color.Keypoints[1].Value ~= v213 then
        UIGradient.Color = ColorSequence.new(v213);
    end;

    local v214 = u114;
    v214.token = v214.token + 1;

    if u114.task then
        task.cancel(u114.task);
        u114.task = nil;
    end;

    ModeWorker.Text = "Joining Queue..";
    RankedOther.Visible = false;
    MatchSearch.Visible = true;
    local realholder = Container:FindFirstChild("realholder");

    if realholder then
        realholder.Visible = false;
    end;

    u160();
    u125("Joining", 0.6);

    if u81 then
        task.cancel(u81);
    end;

    u81 = task.delay(11, function() -- Line: 1307
        -- upvalues: u79 (ref), u64 (ref), u182 (ref), u205 (ref)
        if u79 then
            u64 = false;
            u79 = false;
            u182();
            u205("QUEUE", "Queue request timed out. Try again.", 3);
        end;
    end);
end;

local u222 = {
    DUELS = function() -- Line: 1321
        -- upvalues: u74 (ref), u215 (copy), List (copy), BACK (copy), u66 (copy), UserInputService (copy), GuiService (copy), PlayerGui (copy), u174 (copy), u49 (copy), u75 (copy)
        if u74 then
            u215(List.DUELS:GetAttribute("Mode") or "1v1s");

            return;
        end;

        u74 = true;
        BACK.Visible = true;
        List["BATTLE ROYALE"].ImageLabel.ImageColor3 = Color3.fromRGB(255, 255, 255);
        List["BATTLE ROYALE"].TextLabel.TextTransparency = 0;
        local comingsoon = List["BATTLE ROYALE"]:FindFirstChild("comingsoon");

        if comingsoon then
            comingsoon.Visible = false;
        end;

        local v216 = { List.DUELS, List["BATTLE ROYALE"], List.HUB };
        local TextSize = u66.DUELS.TextSize;
        local v217 = UserInputService:GetMouseLocation() - GuiService:GetGuiInset();
        local GuiObjectsAtPosition = PlayerGui:GetGuiObjectsAtPosition(v217.X, v217.Y);

        for _, v in pairs(GuiObjectsAtPosition) do
            if tostring(v) == tostring("DUELS") then
                BACK.Position = UDim2.new(0.0355, 0, 0.6945, 0);
                break;
            end;
        end;

        script["tsb ui icon fade"]:Play();

        for i, v in ipairs(v216) do
            local TextLabel = v.TextLabel;
            u174(v.ImageLabel, u49[u75[i]]);
            TextLabel.Text = u75[i];
            TextLabel.TextSize = TextSize;
            v:SetAttribute("Duel", true);
            v:SetAttribute("Mode", u75[i]);
        end;
    end,

    ["BATTLE ROYALE"] = function() -- Line: 1361
        -- upvalues: List (copy), u215 (copy)
        local v218 = List["BATTLE ROYALE"];

        if v218:GetAttribute("Duel") then
            u215(v218:GetAttribute("Mode"));
        end;
    end,

    HUB = function() -- Line: 1369
        -- upvalues: List (copy), u215 (copy), u68 (ref), LocalPlayer (copy), u82 (ref), u76 (ref), TweenService (copy), Workspace (copy)
        local HUB = List.HUB;

        if HUB:GetAttribute("Duel") then
            u215(HUB:GetAttribute("Mode"));

            return;
        end;

        if #u68 > 1 then
            local v219 = false;

            for _, v in ipairs(u68) do
                if v.UserId == LocalPlayer.UserId and v.IsLeader then
                    v219 = true;
                    break;
                end;
            end;

            if not v219 then
                if shared and shared.createNotification then
                    shared.createNotification({
                        Title = "PARTY",
                        Text = "Only the party leader can perform this action",
                        Duration = 3
                    });
                end;

                return;
            end;
        end;

        local TextLabel = HUB.TextLabel;
        local TweenInfo_new_ret = TweenInfo.new(0.065);

        if u82 ~= 0 then
            u82 = 0;

            if u76 then
                task.cancel(u76);
            end;

            TweenService:Create(TextLabel, TweenInfo_new_ret, {
                TextTransparency = 1
            }):Play();
            task.delay(0.065, function() -- Line: 1423
                -- upvalues: TextLabel (copy), Workspace (ref), TweenService (ref), TweenInfo_new_ret (copy)
                TextLabel.Text = (Workspace:GetAttribute("RankedOnes") or (Workspace:GetAttribute("RankedTwos") or Workspace:GetAttribute("RankedThrees"))) and "MAIN GAME" or "HUB";
                TweenService:Create(TextLabel, TweenInfo_new_ret, {
                    TextTransparency = 0
                }):Play();
            end);

            return;
        end;

        u82 = 1;

        if u76 then
            task.cancel(u76);
        end;

        TweenService:Create(TextLabel, TweenInfo_new_ret, {
            TextTransparency = 1
        }):Play();
        task.delay(0.065, function() -- Line: 1405
            -- upvalues: TextLabel (copy), TweenService (ref), TweenInfo_new_ret (copy)
            TextLabel.Text = "SURE?";
            TweenService:Create(TextLabel, TweenInfo_new_ret, {
                TextTransparency = 0
            }):Play();
        end);
        u76 = task.delay(5, function() -- Line: 1410
            -- upvalues: u82 (ref), TweenService (ref), TextLabel (copy), TweenInfo_new_ret (copy), Workspace (ref)
            u82 = 0;
            TweenService:Create(TextLabel, TweenInfo_new_ret, {
                TextTransparency = 1
            }):Play();
            task.delay(0.065, function() -- Line: 1413
                -- upvalues: TextLabel (ref), Workspace (ref), TweenService (ref), TweenInfo_new_ret (ref)
                TextLabel.Text = (Workspace:GetAttribute("RankedOnes") or (Workspace:GetAttribute("RankedTwos") or Workspace:GetAttribute("RankedThrees"))) and "MAIN GAME" or "HUB";
                TweenService:Create(TextLabel, TweenInfo_new_ret, {
                    TextTransparency = 0
                }):Play();
            end);
        end);
    end,

    BACK = function() -- Line: 1431
        -- upvalues: u74 (ref), BACK (copy), u82 (ref), u71 (ref), List (copy), u66 (copy), u174 (copy)
        if not u74 then
            return;
        end;

        script.Sounds.Click:Play();
        u74 = false;
        BACK.Visible = false;
        u82 = 0;
        u71 = false;
        List["BATTLE ROYALE"].ImageLabel.ImageColor3 = Color3.fromRGB(74, 74, 74);
        local v220 = { List.DUELS, List["BATTLE ROYALE"], List.HUB };
        script["tsb ui icon fade"]:Play();

        for _, v in ipairs(v220) do
            local v221 = u66[v.Name];

            if v221 then
                local TextLabel = v.TextLabel;
                u174(v.ImageLabel, v221.Image);

                if v.Name ~= "BATTLE ROYALE" then
                    TextLabel.Text = v221.Text;
                end;

                TextLabel.TextSize = v221.TextSize;
                v:SetAttribute("Duel", nil);
                v:SetAttribute("Mode", nil);
            end;
        end;

        List["BATTLE ROYALE"].TextLabel.Text = "???";
        List["BATTLE ROYALE"].TextLabel.TextTransparency = 0.9;
        local comingsoon = List["BATTLE ROYALE"]:FindFirstChild("comingsoon");

        if comingsoon then
            comingsoon.Visible = true;
        end;
    end
};
RankedOther:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 1467
    -- upvalues: RankedOther (copy), u222 (copy)
    if not RankedOther.Visible then
        u222.BACK();
    end;
end);
local script_Type = require(script.Type);
local u223 = {};

local function v226() -- Line: 1489
    -- upvalues: Workspace (copy), HttpService (copy), LocalPlayer (copy), RegionVisible (copy), TweenService (copy), ModeContainer (copy), MatchSearch (copy), u64 (ref), u69 (ref), u223 (copy), script_Type (copy)
    local Attribute = Workspace:GetAttribute("AllDown");
    local Attribute2 = Workspace:GetAttribute("DownRegions");
    local v224 = {};

    if Attribute ~= true and Attribute2 then
        local success, result = pcall(function() -- Line: 1497
            -- upvalues: HttpService (ref), Attribute2 (copy)
            return HttpService:JSONDecode(Attribute2);
        end);

        if success and result then
            for _, v in pairs(result) do
                table.insert(v224, v);
            end;
        end;
    end;

    local Attribute3 = LocalPlayer:GetAttribute("ServerRegion");
    local live = RegionVisible.live;

    if Attribute3 and table.find(v224, Attribute3) then
        TweenService:Create(live, TweenInfo.new(0.25), {
            ImageColor3 = Color3.fromRGB(255, 55, 55)
        }):Play();

        if ModeContainer.Visible or MatchSearch.Visible then
            local v225 = not u64;

            if v225 then
                if u69 == "waiting_sync" then
                    v225 = false;
                else
                    v225 = u69 ~= "teleporting";
                end;
            end;

            if v225 and not u223[Attribute3] then
                u223[Attribute3] = true;
                shared.createNotification({
                    Title = "QUEUE",
                    Text = "Your region is currently down, please swap for now.",
                    Duration = 3
                });
            end;
        end;
    elseif live.ImageColor3 ~= Color3.fromRGB(151, 255, 133) then
        TweenService:Create(live, TweenInfo.new(0.25), {
            ImageColor3 = Color3.fromRGB(151, 255, 133)
        }):Play();
    end;

    for _, child in pairs(RegionVisible.GameFrame.ScrollingFrame:GetChildren()) do
        if child:IsA("TextButton") then
            if table.find(v224, string.upper(child.Name)) then
                TweenService:Create(child.ImageLabel, TweenInfo.new(0.25), {
                    ImageColor3 = Color3.fromRGB(255, 55, 55)
                }):Play();

                if RegionVisible.GameFrame.Visible then
                    script_Type.play(child.isactive, "INACTIVE", {
                        cps = 70,
                        NoSound = false
                    });
                else
                    child.isactive.Text = "INACTIVE";
                end;
            else
                if RegionVisible.GameFrame.Visible then
                    script_Type.play(child.isactive, "ACTIVE", {
                        cps = 70,
                        NoSound = false
                    });
                else
                    child.isactive.Text = "ACTIVE";
                end;

                TweenService:Create(child.ImageLabel, TweenInfo.new(0.25), {
                    ImageColor3 = Color3.fromRGB(151, 255, 133)
                }):Play();
            end;
        end;
    end;
end;

local function v264() -- Line: 1558
    -- upvalues: ReplicatedStorage (copy), SoundService (copy), Info (copy), ModeContainer (copy), script_Type (copy), BACK (copy), List (copy), u74 (ref), InviteUi (copy), Players (copy), LocalPlayer (copy), u134 (copy), u150 (copy), TextBox (copy), TweenService (copy), u68 (ref), PlayerHolder (copy), u1 (copy), u205 (copy), RegionVisible (copy), Debris (copy), u72 (ref), RankedOther (copy)
    local library = require(ReplicatedStorage.library);
    local script_Pulse = require(script.Pulse);
    local PlayTween = library.PlayTween;

    local function v228(p227) -- Line: 1567
        -- upvalues: SoundService (ref)
        if not (p227:IsA("TextButton") or p227:IsA("ImageButton")) then
            return;
        end;

        p227.MouseButton1Up:Connect(function() -- Line: 1573
            script.Sounds.Click:Play();
        end);
        p227.MouseEnter:Connect(function() -- Line: 1574
            -- upvalues: SoundService (ref)
            SoundService:PlayLocalSound(script.Sounds.Hover);
        end);
    end;

    local PlayerGui2 = game.Players.LocalPlayer.PlayerGui;

    function shared.rankedgui(p229, p230) -- Line: 1580
        -- upvalues: PlayerGui2 (copy), Info (ref), ModeContainer (ref), script_Type (ref)
        local RankedOther2 = PlayerGui2.Ranked:FindFirstChild("Container"):FindFirstChild("RankedOther");

        if not RankedOther2 then
            return;
        end;

        if p230 then
            return RankedOther2.Visible;
        end;

        if RankedOther2.Visible then
            shared.virtualcursor();
        else
            Info.hideGUI(PlayerGui2.Ranked);
            shared.virtualcursor(PlayerGui2.Ranked);
        end;

        if p229 == nil then
            RankedOther2.Visible = not RankedOther2.Visible;
        else
            RankedOther2.Visible = p229;
        end;

        if RankedOther2.Visible then
            for _, child in pairs(ModeContainer.List:GetChildren()) do
                if child:IsA("ImageButton") then
                    child.TextLabel.Text = "";
                    script_Type.play(child.TextLabel, child.Name == "BATTLE ROYALE" and "???" or child.Name, {
                        cps = 70,
                        NoSound = false
                    });

                    if child.Name == "BATTLE ROYALE" then
                        child.TextLabel.TextTransparency = 0.9;
                    end;
                end;
            end;
        end;
    end;

    local Size = BACK.Size;
    BACK.MouseEnter:Connect(function() -- Line: 1620
        -- upvalues: BACK (ref)
        script.Sounds.Hover:Play();
        BACK:TweenSize(UDim2.new(0.136, 0, 0.094, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.15, true);
    end);
    BACK.MouseLeave:Connect(function() -- Line: 1625
        -- upvalues: BACK (ref), Size (copy)
        BACK:TweenSize(Size, Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.15, true);
    end);
    local u231 = false;
    local u232 = false;

    for _, child in pairs(List:GetChildren()) do
        if child:IsA("ImageButton") then
            local u233 = child.Name == "BATTLE ROYALE";
            local ImageLabel = child:FindFirstChild("ImageLabel");
            local u234 = ImageLabel:FindFirstChildOfClass("UIGradient");

            if u233 then
                child.MouseButton1Up:Connect(function() -- Line: 1637
                    -- upvalues: u74 (ref)
                    if u74 then
                        script.Sounds.Click:Play();
                    end;
                end);
                child.MouseEnter:Connect(function() -- Line: 1640
                    -- upvalues: u74 (ref), SoundService (ref)
                    if u74 then
                        SoundService:PlayLocalSound(script.Sounds.Hover);
                    end;
                end);
            else
                v228(child);
            end;

            local Transparency = u234.Transparency;
            local Color = u234.Color;
            child:SetAttribute("OGSize", child.Size);
            local UDim2_new_ret = UDim2.new(0.048, 0, 0.668, 0);
            child.MouseEnter:Connect(function() -- Line: 1653
                -- upvalues: u233 (copy), u74 (ref), BACK (ref), child (copy), PlayTween (copy), u234 (copy), ImageLabel (copy)
                if u233 and not u74 then
                    return;
                end;

                if u74 and BACK then
                    BACK:TweenPosition(UDim2.new(0.0355, 0, tostring(child) == "DUELS" and 0.6945 or 0.668, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.115, true);
                end;

                child:TweenSize(UDim2.new(0.31, 0, 0.697, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.15, true);
                PlayTween(u234, {
                    EasingStyle = "Sine",
                    Time = 0.2,
                    Goal = {
                        Transparency = NumberSequence.new(0),
                        Color = ColorSequence.new(Color3.new(1, 1, 1))
                    }
                });
                ImageLabel:TweenSize(UDim2.new(1.1, 0, 1.1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.3, true);
            end);
            child.MouseLeave:Connect(function() -- Line: 1665
                -- upvalues: u233 (copy), u74 (ref), BACK (ref), UDim2_new_ret (copy), child (copy), PlayTween (copy), u234 (copy), Transparency (copy), Color (copy), ImageLabel (copy)
                if u233 and not u74 then
                    return;
                end;

                if u74 and BACK then
                    BACK:TweenPosition(UDim2_new_ret, Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.15, true);
                end;

                child:TweenSize(child:GetAttribute("OGSize"), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.15, true);
                PlayTween(u234, {
                    EasingStyle = "Sine",
                    Time = 0.2,
                    Goal = {
                        Transparency = Transparency,
                        Color = Color
                    }
                });
                ImageLabel:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.3, true);
            end);
        end;
    end;

    local function _() -- Line: 1680
        -- upvalues: InviteUi (ref)
        InviteUi.Receiver.Visible = false;
    end;

    local function u235() -- Line: 1684
        -- upvalues: InviteUi (ref), Players (ref), LocalPlayer (ref), u134 (ref), u150 (ref), TextBox (ref)
        InviteUi.Receiver.Visible = true;

        for _, v in pairs(Players:GetPlayers()) do
            if v ~= LocalPlayer then
                u134(v.Name, v.DisplayName, v.UserId);
            end;
        end;

        u150(TextBox.Text);
    end;

    local u236 = {};

    local function u241(u237, p238, p239) -- Line: 1698
        -- upvalues: u236 (copy), TweenService (ref)
        if u236[u237] then
            u236[u237]:Cancel();
            u236[u237] = nil;
        end;

        local u240 = TweenService:Create(u237, p238, p239);
        u236[u237] = u240;
        u240:Play();
        u240.Completed:Connect(function() -- Line: 1708
            -- upvalues: u236 (ref), u237 (copy), u240 (copy)
            if u236[u237] == u240 then
                u236[u237] = nil;
            end;
        end);
    end;

    local function _() -- Line: 1716
        -- upvalues: u68 (ref), LocalPlayer (ref)
        for _, v in ipairs(u68) do
            if v.UserId == LocalPlayer.UserId then
                return v.IsLeader == true;
            end;
        end;

        return true;
    end;

    for _, child in pairs(PlayerHolder:GetChildren()) do
        if child:IsA("ImageButton") and child.Name ~= "Dominant" then
            v228(child);
            local u242 = child:FindFirstChildOfClass("UIStroke") or child:FindFirstChild("UIStroke", true);
            local u243 = u242 and u242.Color or Color3.new(1, 1, 1);
            local u244 = u242 and (u242.Transparency or 0) or 0;

            local function _() -- Line: 1739
                -- upvalues: child (copy)
                local v245 = child:FindFirstChildOfClass("TextLabel");

                return v245 and v245.Text == "+" and true or (child.Image == "" and true or child.Image == nil);
            end;

            local function u248(p246) -- Line: 1744
                -- upvalues: u242 (ref), u243 (copy), u241 (copy), u244 (copy)
                if not u242 then
                    return;
                end;

                local v247 = p246 and Color3.fromRGB(255, 70, 70) or u243;
                u241(u242, TweenInfo.new(0.12, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Color = v247,
                    Transparency = u244
                });
            end;

            child.MouseButton1Up:Connect(function() -- Line: 1756
                -- upvalues: child (copy), u231 (ref), u235 (copy), InviteUi (ref), LocalPlayer (ref), u1 (ref), u242 (ref), u243 (copy), u241 (copy), u244 (copy), u68 (ref), u205 (ref)
                local v249 = child:FindFirstChildOfClass("TextLabel");

                if v249 and v249.Text == "+" and true or (child.Image == "" and true or child.Image == nil) then
                    u231 = not u231;

                    if u231 then
                        u235();

                        return;
                    end;

                    InviteUi.Receiver.Visible = false;

                    return;
                end;

                local Attribute = child:GetAttribute("MemberUserId");

                if not Attribute then
                    return;
                end;

                if Attribute == LocalPlayer.UserId then
                    u1.queuehandler:FireServer("LeaveParty");

                    if not u242 then
                        return;
                    end;

                    u241(u242, TweenInfo.new(0.12, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Color = u243,
                        Transparency = u244
                    });

                    return;
                end;

                local v250 = true;

                for _, v in ipairs(u68) do
                    if v.UserId == LocalPlayer.UserId then
                        v250 = v.IsLeader == true;
                        break;
                    end;
                end;

                if v250 then
                    u1.queuehandler:FireServer("KickPartyMember", Attribute);

                    return;
                end;

                u205("PARTY", "Only party leader can do this", 3);
            end);
            child.MouseEnter:Connect(function() -- Line: 1780
                -- upvalues: child (copy), LocalPlayer (ref), u68 (ref), u248 (copy)
                local Attribute = child:GetAttribute("MemberUserId");

                if not Attribute then
                    return;
                end;

                if Attribute == LocalPlayer.UserId then
                    u248(true);
                else
                    local v251 = true;

                    for _, v in ipairs(u68) do
                        if v.UserId == LocalPlayer.UserId then
                            v251 = v.IsLeader == true;
                            break;
                        end;
                    end;

                    if v251 then
                        u248(true);
                    end;
                end;
            end);
            child.MouseLeave:Connect(function() -- Line: 1789
                -- upvalues: u242 (ref), u243 (copy), u241 (copy), u244 (copy)
                if not u242 then
                    return;
                end;

                u241(u242, TweenInfo.new(0.12, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Color = u243,
                    Transparency = u244
                });
            end);
        end;
    end;

    local GameFrame = RegionVisible:WaitForChild("GameFrame");
    local ScrollingFrame2 = GameFrame:WaitForChild("ScrollingFrame");

    local function u258(p252, p253, p254, p255) -- Line: 1800
        -- upvalues: GameFrame (copy), TweenService (ref)
        local v256 = { p252 };

        for _, descendant in ipairs(p252:GetDescendants()) do
            table.insert(v256, descendant);
        end;

        for _, v in ipairs(v256) do
            if v:IsA("GuiObject") then
                local v257 = {};

                if v:IsA("Frame") then
                    v.BackgroundTransparency = v.BackgroundTransparency;
                    v257.BackgroundTransparency = v == GameFrame and 0.5 or 0.6;
                end;

                if v:IsA("TextLabel") or (v:IsA("TextButton") or v:IsA("TextBox")) then
                    v.TextTransparency = v.TextTransparency;
                    v257.TextTransparency = p254;
                end;

                if next(v257) then
                    TweenService:Create(v, TweenInfo.new(p255, Enum.EasingStyle.Sine), v257):Play();
                end;
            end;
        end;
    end;

    local function u259() -- Line: 1828
        -- upvalues: SoundService (ref), u232 (ref), GameFrame (copy), RegionVisible (ref), u258 (copy), ScrollingFrame2 (copy), Debris (ref), TweenService (ref)
        SoundService:PlayLocalSound(script.Sounds.RegionClick);
        u232 = true;
        GameFrame.Visible = true;
        RegionVisible.ImageLabel.Rotation = 180;
        u258(GameFrame, 1, 0, 0.2);
        GameFrame.Size = UDim2.new(1.001, 0, 0, 0);
        GameFrame:TweenSize(UDim2.new(1.001, 0, 6.378, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.1, true);

        for _, child in pairs(ScrollingFrame2:GetChildren()) do
            if child:IsA("TextButton") then
                local Frame = Instance.new("Frame");
                Frame.Size = UDim2.new(1.07, 0, 1, 0);
                Frame.Position = UDim2.new(-0.07, 0, 0, 0);
                Frame.BorderSizePixel = 0;
                Frame.BackgroundColor3 = Color3.new(1, 1, 1);
                Frame.Parent = child;
                Debris:AddItem(Frame, 0.2);
                TweenService:Create(Frame, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                    BackgroundTransparency = 1
                }):Play();
                SoundService:PlayLocalSound(script.Sounds.Load);
                task.wait(Random.new():NextNumber(0.025, 0.065));
            end;
        end;
    end;

    local function u260() -- Line: 1858
        -- upvalues: u232 (ref), RegionVisible (ref), u258 (copy), GameFrame (copy)
        u232 = false;
        RegionVisible.ImageLabel.Rotation = 0;
        u258(GameFrame, 0, 1, 0.2);
        GameFrame:TweenSize(UDim2.new(1.001, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.1, true);
        task.delay(0.1, function() -- Line: 1865
            -- upvalues: u232 (ref), GameFrame (ref)
            if not u232 then
                GameFrame.Visible = false;
            end;
        end);
    end;

    RegionVisible.MouseEnter:Connect(function() -- Line: 1873
        -- upvalues: RegionVisible (ref)
        script.Sounds.Hover:Play();
        RegionVisible.Frame:TweenSize(UDim2.new(1.1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.2, true);
    end);
    RegionVisible.MouseLeave:Connect(function() -- Line: 1878
        -- upvalues: RegionVisible (ref)
        RegionVisible.Frame:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.2, true);
    end);
    RegionVisible.MouseButton1Up:Connect(function() -- Line: 1882
        -- upvalues: u232 (ref), u260 (copy), u259 (copy)
        script.Sounds.ogclick:Play();

        if u232 then
            u260();

            return;
        end;

        u259();
    end);

    local function u262(p261) -- Line: 1888
        -- upvalues: RegionVisible (ref), script_Type (ref), TweenService (ref)
        if RegionVisible.TextLabel.Text ~= p261 then
            RegionVisible.TextLabel.Text = "";
            script_Type.play(RegionVisible.TextLabel, p261, {
                cps = 12
            });
            local live = RegionVisible.live;

            if live.ImageColor3 ~= Color3.fromRGB(151, 255, 133) then
                TweenService:Create(live, TweenInfo.new(0.25), {
                    ImageColor3 = Color3.fromRGB(151, 255, 133)
                }):Play();
            end;
        end;
    end;

    LocalPlayer:GetAttributeChangedSignal("ServerRegion"):Connect(function() -- Line: 1902
        -- upvalues: u262 (copy), LocalPlayer (ref)
        u262(LocalPlayer:GetAttribute("ServerRegion"));
    end);

    for _, child in pairs(ScrollingFrame2:GetChildren()) do
        if child:IsA("TextButton") then
            child.MouseEnter:Connect(function() -- Line: 1909
                -- upvalues: SoundService (ref)
                SoundService:PlayLocalSound(script.Sounds.Hover);
            end);
            child.MouseButton1Up:Connect(function() -- Line: 1913
                -- upvalues: u72 (ref), SoundService (ref), LocalPlayer (ref), child (copy), u1 (ref), u260 (copy)
                if u72 then
                    return;
                end;

                u72 = true;
                SoundService:PlayLocalSound(script.Sounds.Click);
                task.delay(1, function() -- Line: 1919
                    -- upvalues: u72 (ref)
                    u72 = false;
                end);

                if LocalPlayer:GetAttribute("ServerRegion") == tostring(child.Name) then
                    if shared and shared.createNotification then
                        shared.createNotification({
                            Title = "REGION",
                            Text = "You already have this region selected",
                            Duration = 2
                        });
                    end;

                    return;
                end;

                u1.queuehandler:FireServer({
                    Type = "RegionFire",
                    Region = tostring(child.Name)
                });
                u260();
            end);
        end;
    end;

    local v263 = {};

    for _, child in pairs(ScrollingFrame2:GetChildren()) do
        if child:IsA("TextButton") and child:FindFirstChild("ImageLabel") then
            table.insert(v263, child.ImageLabel);
        end;
    end;

    script_Pulse.start({ RegionVisible.live }, {
        min = 0.3,
        max = 0.9,
        speed = 0.4,
        property = "ImageTransparency",
        syncGroup = "global",

        active = function() -- Line: 1943, Name: active
            -- upvalues: RankedOther (ref)
            return RankedOther.Visible;
        end
    });

    if #v263 > 0 then
        script_Pulse.start(v263, {
            min = 0.3,
            max = 0.9,
            speed = 0.4,
            property = "ImageTransparency",
            syncGroup = "global",

            active = function() -- Line: 1945, Name: active
                -- upvalues: GameFrame (copy)
                return GameFrame.Visible;
            end
        });
    end;
end;

(function(p265) -- Line: 1474
    -- upvalues: u222 (copy)
    for _, descendant in pairs(p265:GetDescendants()) do
        if descendant:IsA("TextButton") or descendant:IsA("ImageButton") then
            local v266 = u222[descendant.Name];

            if v266 then
                descendant.MouseButton1Up:Connect(v266);
            end;
        end;
    end;
end)(Ranked2);
v264();
v226();

if Receiver.Visible then
    task.spawn(v135);
end;

local UserId = LocalPlayer.UserId;
local success, result = pcall(function() -- Line: 649
    -- upvalues: Players (copy), UserId (copy)
    return Players:GetUserThumbnailAsync(UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420);
end);
Dominant.Image = success and result and result or "";
Workspace:GetAttributeChangedSignal("AllDown"):Connect(v226);
Workspace:GetAttributeChangedSignal("DownRegions"):Connect(v226);
u1.receiver.OnClientEvent:Connect(function(p267, p268) -- Line: 1961
    -- upvalues: u152 (copy), Counter (copy), TextColor3 (copy), u151 (ref), TweenService (copy), u68 (ref), Dominant (copy), LocalPlayer (copy), Players (copy), PlayerHolder (copy), u65 (ref), u78 (copy), u64 (ref), u79 (ref), u69 (ref), u73 (ref), u170 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), u81 (ref), u84 (ref), UIGradient (copy), u114 (copy), ModeWorker (copy), RankedOther (copy), MatchSearch (copy), Container (copy), u160 (copy), u199 (copy), u125 (copy), Workspace (copy), u182 (copy), u205 (copy)
    if not p267 then
        return;
    end;

    if p267 == "RegionUpdate" then
        return;
    end;

    if p267 == "QueueLeftSoon" then
        local v269 = u152;
        v269.threadtoken = v269.threadtoken + 1;

        if u152.colortween then
            u152.colortween:Cancel();
            u152.colortween = nil;
        end;

        Counter.TextColor3 = TextColor3;
        Counter.Text = "00:00";
        u151 = 0;
        local Color3_fromRGB_ret3 = Color3.fromRGB(209, 61, 64);

        if u152.colortween then
            u152.colortween:Cancel();
            u152.colortween = nil;
        end;

        u152.colortween = TweenService:Create(Counter, TweenInfo.new(0.5), {
            TextColor3 = Color3_fromRGB_ret3
        });
        u152.colortween:Play();

        return;
    end;

    if p267 ~= "PartyUpdate" then
        if p267 ~= "PartyLeft" then
            if p267 == "PartyOwner" then
                if shared and shared.createNotification then
                    shared.createNotification({
                        Title = "PARTY",
                        Text = "YOU CREATED A NEW PARTY",
                        Duration = 3
                    });

                    return;
                end;
            elseif p267 == "InviteRejected" then
                local UserId2 = p268.UserId;

                if UserId2 then
                    u78["Invite_" .. UserId2] = tick();
                    task.delay(20, function() -- Line: 2109
                        -- upvalues: u78 (ref), UserId2 (copy)
                        u78["Invite_" .. UserId2] = nil;
                    end);

                    return;
                end;
            elseif p267 == "QueueJoined" then
                u64 = true;
                u79 = false;
                u69 = "queued";
                u73 = false;
                script.Parent.Container.realholder.Visible = false;
                script["tsb UI 1v1 queue green (1)"]:Play();
                u170(Color3_fromRGB_ret2);
                task.delay(0.35, function() -- Line: 2126
                    -- upvalues: u170 (ref), Color3_fromRGB_ret (ref)
                    u170(Color3_fromRGB_ret);
                end);

                if u81 then
                    task.cancel(u81);
                end;

                local v270;

                if p268 then
                    v270 = p268.Mode;
                else
                    v270 = p268;
                end;

                local v271;

                if p268 then
                    v271 = p268.IsRanked;
                else
                    v271 = p268;
                end;

                if not v270 then
                    return;
                end;

                u84 = v270;

                if v270 == "1v1s" or (v270 == "2v2s" or v270 == "3v3s") then
                    v270 = v271 and v270 .. " Ranked" or (v270 .. " Unranked" or v270);
                end;

                st = tick();
                u69 = "queued";
                u73 = false;
                local v272 = Color3_fromRGB_ret;

                if UIGradient.Color.Keypoints[1].Value ~= v272 then
                    UIGradient.Color = ColorSequence.new(v272);
                end;

                local v273 = u114;
                v273.token = v273.token + 1;

                if u114.task then
                    task.cancel(u114.task);
                    u114.task = nil;
                end;

                ModeWorker.Text = v270 or "";
                RankedOther.Visible = false;
                MatchSearch.Visible = true;
                local realholder = Container:FindFirstChild("realholder");

                if realholder then
                    realholder.Visible = false;
                end;

                u160();
                u199(v270);

                if p268.IsPartyMember and (shared and shared.createNotification) then
                    shared.createNotification({
                        Title = "QUEUE",
                        Duration = 3,
                        Text = p268.PartyLeader .. " queued the party for " .. v270
                    });

                    return;
                end;
            elseif p267 == "QueueRequeued" then
                u64 = true;
                u79 = false;
                u69 = "queued";
                u73 = false;

                if u81 then
                    task.cancel(u81);
                end;

                local u274;

                if p268 then
                    u274 = p268.Mode;
                else
                    u274 = p268;
                end;

                if p268 then
                    p268 = p268.IsRanked;
                end;

                if u274 then
                    u84 = u274;
                    local u275;

                    if u274 == "1v1s" or (u274 == "2v2s" or u274 == "3v3s") then
                        u275 = p268 and u274 .. " Ranked" or (u274 .. " Unranked" or u274);
                    else
                        u275 = u274;
                    end;

                    u69 = "queued";
                    u73 = false;
                    local v276 = Color3_fromRGB_ret;

                    if UIGradient.Color.Keypoints[1].Value ~= v276 then
                        UIGradient.Color = ColorSequence.new(v276);
                    end;

                    local v277 = u114;
                    v277.token = v277.token + 1;

                    if u114.task then
                        task.cancel(u114.task);
                        u114.task = nil;
                    end;

                    ModeWorker.Text = u275 or "";
                    RankedOther.Visible = false;
                    MatchSearch.Visible = true;
                    local realholder = Container:FindFirstChild("realholder");

                    if realholder then
                        realholder.Visible = false;
                    end;

                    u160();
                    u199(u275);
                    u125("Requeueing", 0.45, { "Requeueing.", "Requeueing..", "Requeueing..." });
                    task.delay(1.8, function() -- Line: 2164
                        -- upvalues: u64 (ref), u69 (ref), u73 (ref), u84 (ref), u274 (copy), u275 (copy), u114 (ref), ModeWorker (ref)
                        if u64 and (u69 == "queued" and (not u73 and u84 == u274)) then
                            local v278 = u114;
                            v278.token = v278.token + 1;

                            if u114.task then
                                task.cancel(u114.task);
                                u114.task = nil;
                            end;

                            ModeWorker.Text = u275 or "";
                        end;
                    end);

                    return;
                end;
            else
                if p267 == "QueueWin" then
                    if u81 then
                        task.cancel(u81);
                    end;

                    u64 = false;
                    u79 = false;

                    if not MatchSearch.Visible then
                        u69 = "queued";
                        u73 = false;
                        local v279 = Color3_fromRGB_ret;

                        if UIGradient.Color.Keypoints[1].Value ~= v279 then
                            UIGradient.Color = ColorSequence.new(v279);
                        end;

                        local v280 = u114;
                        v280.token = v280.token + 1;

                        if u114.task then
                            task.cancel(u114.task);
                            u114.task = nil;
                        end;

                        ModeWorker.Text = u84 or "Queue" or "";
                        RankedOther.Visible = false;
                        MatchSearch.Visible = true;
                        local realholder = Container:FindFirstChild("realholder");

                        if realholder then
                            realholder.Visible = false;
                        end;

                        u160();
                    end;

                    u69 = "teleporting";
                    u73 = true;
                    local v281 = u114;
                    v281.token = v281.token + 1;

                    if u114.task then
                        task.cancel(u114.task);
                        u114.task = nil;
                    end;

                    shared.sfx({
                        SoundId = "rbxassetid://121123673885020",
                        Volume = 0.35,
                        Parent = Workspace
                    }):Play();
                    u125("TELEPORTING", 0.33, { "TELEPORTING.", "TELEPORTING..", "TELEPORTING..." });

                    if u152.colortween then
                        u152.colortween:Cancel();
                        u152.colortween = nil;
                    end;

                    u152.colortween = TweenService:Create(Counter, TweenInfo.new(0.2), {
                        TextColor3 = Color3_fromRGB_ret2
                    });
                    u152.colortween:Play();
                    u170(Color3_fromRGB_ret2);

                    return;
                end;

                if p267 == "QueueLeft" then
                    if p268 and p268.Delay then
                        task.wait(p268.Delay);
                    end;

                    u64 = false;
                    u79 = false;
                    u84 = nil;
                    u69 = "idle";
                    u73 = false;

                    if u81 then
                        task.cancel(u81);
                    end;

                    u182();
                    local v282 = p268 and (p268.Message or p268.IsParty and "Party has left the queue");

                    if v282 then
                        u205("QUEUE", v282, p268.Message and 3 or 2);
                    end;
                end;
            end;

            return;
        end;

        local UserId2 = LocalPlayer.UserId;
        local success2, result2 = pcall(function() -- Line: 649
            -- upvalues: Players (ref), UserId2 (copy)
            return Players:GetUserThumbnailAsync(UserId2, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420);
        end);
        Dominant.Image = success2 and result2 and result2 or "";
        u68 = {};

        if p268 then
            p268 = p268.Reason;
        end;

        local v283, v284;

        if p268 == "PartyDisbanded" then
            v283 = "PARTY HAS BEEN DISBANDED";
            v284 = 4;
        elseif p268 == "Kicked" then
            v283 = "YOU HAVE BEEN KICKED";
            v284 = 4;
        else
            v283 = "YOU HAVE LEFT THE PARTY";
            v284 = 3;
        end;

        if shared and shared.createNotification then
            shared.createNotification({
                Title = "PARTY",
                Text = v283,
                Duration = v284
            });
        end;

        for _, child in ipairs(PlayerHolder:GetChildren()) do
            if child:IsA("ImageButton") and child.Name ~= "Dominant" then
                child.Image = "";
                child.ImageColor3 = Color3.new(1, 1, 1);
                child:SetAttribute("MemberUserId", nil);
                local v285 = child:FindFirstChildOfClass("TextLabel");

                if v285 then
                    v285.Text = "+";
                end;
            end;
        end;

        return;
    end;

    local v286 = p268.Members or {};
    local Event = p268.Event;
    local LeftPlayer = p268.LeftPlayer;
    u68 = v286;
    local v287 = nil;

    for _, v in ipairs(v286) do
        if v.IsLeader then
            v287 = v.UserId;
            break;
        end;
    end;

    local u288 = v287 or LocalPlayer.UserId;
    local success2, result2 = pcall(function() -- Line: 649
        -- upvalues: Players (ref), u288 (copy)
        return Players:GetUserThumbnailAsync(u288, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420);
    end);
    Dominant.Image = success2 and result2 and result2 or "";

    if Event == "LeaderLeft" then
        local v289 = false;

        for _, v in ipairs(v286) do
            if v.UserId == LocalPlayer.UserId and v.IsLeader then
                v289 = true;
                break;
            end;
        end;

        if v289 and (shared and shared.createNotification) then
            shared.createNotification({
                Title = "PARTY",
                Text = "YOU ARE NOW THE LEADER OF THIS PARTY",
                Duration = 5
            });
        elseif LeftPlayer and (shared and shared.createNotification) then
            shared.createNotification({
                Title = "PARTY",
                Duration = 4,
                Text = LeftPlayer .. " LEFT. NEW LEADER ASSIGNED"
            });
        end;
    elseif Event == "MemberLeft" then
        if LeftPlayer and (shared and shared.createNotification) then
            shared.createNotification({
                Title = "PARTY",
                Duration = 3,
                Text = LeftPlayer .. " HAS LEFT THE PARTY"
            });
        end;
    elseif Event ~= "AutoParty" then
        local v290 = v286[#v286];

        if v290 and (#v286 > 1 and (v290.UserId ~= LocalPlayer.UserId and (shared and shared.createNotification))) then
            shared.createNotification({
                Title = "PARTY",
                Duration = 3,
                Text = v290.DisplayName .. " HAS JOINED THE PARTY"
            });
        end;
    end;

    local v291 = {};

    for _, child in ipairs(PlayerHolder:GetChildren()) do
        if child:IsA("ImageButton") and child.Name ~= "Dominant" then
            table.insert(v291, child);
        end;
    end;

    while #v291 < 2 and u65 do
        local v292 = u65:Clone();
        v292.Parent = PlayerHolder;
        table.insert(v291, v292);
    end;

    local v293 = 1;

    for _, v in ipairs(v291) do
        local v294 = v;
        local v295 = nil;

        while v293 <= #v286 and v286[v293].IsLeader do
            v293 = v293 + 1;
        end;

        if v293 <= #v286 then
            v295 = v286[v293];
            v293 = v293 + 1;
        end;

        local v296 = v294:FindFirstChildOfClass("TextLabel");

        if v295 then
            local UserId2 = v295.UserId;
            local success3, result3 = pcall(function() -- Line: 649
                -- upvalues: Players (ref), UserId2 (copy)
                return Players:GetUserThumbnailAsync(UserId2, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420);
            end);
            v294.Image = success3 and result3 and result3 or "";
            v294:SetAttribute("MemberUserId", v295.UserId);

            if v296 then
                v296.Text = "";
            end;
        else
            v294.Image = "";
            v294:SetAttribute("MemberUserId", nil);

            if v296 then
                v296.Text = "+";
            end;
        end;
    end;
end);
local realholder = Container:WaitForChild("realholder");
realholder.Visible = false;
local Info2 = realholder:WaitForChild("Info");
local elocount = realholder:WaitForChild("elocount");
local barback = realholder:WaitForChild("barback");
local realfiller = barback:WaitForChild("realfiller");
local visualizedcontainer = realholder:WaitForChild("visualizedcontainer");
local rank = visualizedcontainer:WaitForChild("rank");
local Info3 = visualizedcontainer:WaitForChild("Info");
local rematch = realholder:WaitForChild("rematch");
local Info4 = rematch:WaitForChild("Info");
local newgame = realholder:WaitForChild("newgame");
local maingame = realholder:WaitForChild("maingame");
local hub = realholder:WaitForChild("hub");
local readyup = Container:WaitForChild("readyup");
local Info5 = readyup:WaitForChild("Info");
local u297 = {
    visualizedcontainer,
    barback,
    rematch,
    newgame,
    maingame,
    hub
};

local function v299(p298) -- Line: 2261
    local AnchorPoint = p298.AnchorPoint;
    local Position = p298.Position;
    local Size = p298.Size;

    return UDim2.new(Position.X.Scale + Size.X.Scale * (0.5 - AnchorPoint.X), Position.X.Offset + Size.X.Offset * (0.5 - AnchorPoint.X), Position.Y.Scale + Size.Y.Scale * (0.5 - AnchorPoint.Y), Position.Y.Offset + Size.Y.Offset * (0.5 - AnchorPoint.Y));
end;

local u300 = {};
local u301 = "1v1s";
local u302 = nil;

local function v303() -- Line: 2244
    -- upvalues: Workspace (copy)
    if shared and shared.sfx then
        shared.sfx({
            SoundId = "rbxassetid://6895079853",
            Volume = 0.5,
            Parent = Workspace
        }):Play();
    end;
end;

for _, v in pairs(u297) do
    v.Position = v299(v);
    v.AnchorPoint = Vector2.new(0.5, 0.5);
    local v304 = v:FindFirstChildOfClass("UIScale") or Instance.new("UIScale");
    v304.Parent = v;
    u300[v] = v304;
end;

rank.Position = v299(rank);
rank.AnchorPoint = Vector2.new(0.5, 0.5);
local u305 = rank:FindFirstChildOfClass("UIScale") or Instance.new("UIScale");
u305.Parent = rank;
local u306 = 0;
local u307 = game:GetService("RunService"):IsStudio();
local u308 = nil;

local function _(p309, p310) -- Line: 2290
    local math_ceil_ret = math.ceil((p310 - p309) / 5);

    return math.max(1, math_ceil_ret);
end;

local function u322() -- Line: 2294
    -- upvalues: u308 (ref), u301 (ref), u5 (copy), LocalPlayer (copy), u24 (copy)
    local v311 = u308;

    if not v311 then
        local v312 = u5(LocalPlayer:GetAttribute("RankDatas"))[u301];
        v311 = tonumber(v312) or 0;
    end;

    local v313 = u5(LocalPlayer:GetAttribute("RankPlacements"))[u301];
    local v314 = tonumber(v313) or 0;
    local v315;

    if u308 == nil then
        v315 = v314 < 0;
    else
        v315 = false;
    end;

    local v316 = u24(v311, u301);
    local v317 = v316 and (v316.name or "Unranked") or "Unranked";
    local v318;

    if v315 then
        v318 = v316 and (v316.nextmin or 100) or 100;
    elseif v316 then
        v318 = v316.nextmin or nil;
    else
        v318 = nil;
    end;

    local v319 = v318 and (math.clamp(v311 / v318, 0, 1) or 1) or 1;
    local v320, v321;

    if v318 then
        v320 = string.format("%d / %d POINTS", v311, v318);

        if v315 then
            v321 = string.format("%d/%d MATCHES", v314, 0);
        else
            local math_ceil_ret = math.ceil((v318 - v311) / 5);
            local math_max_ret = math.max(1, math_ceil_ret);
            v321 = string.format("%d WIN%s TO RANK", math_max_ret, math_max_ret == 1 and "" or "S");
        end;
    else
        v320 = string.format("%d POINTS", v311);
        v321 = v316 and v316.top and "REACH THE TOP 10" or "MAX RANK";
    end;

    return {
        pct = v319,
        name = v317,
        et = v320,
        mt = v321
    };
end;

local u323 = {};

local function u324() -- Line: 2329
    -- upvalues: u323 (ref)
    for _, v in pairs(u323) do
        pcall(function() -- Line: 2331
            -- upvalues: v (copy)
            v:stop();
        end);
    end;

    u323 = {};
end;

local function u329(p325) -- Line: 2336
    -- upvalues: u324 (copy), Info3 (copy), elocount (copy), Info2 (copy), script_Type (copy), u323 (ref)
    u324();
    Info3.Text = "";
    elocount.Text = "";
    Info2.Text = "";
    local v326 = script_Type.play(Info3, p325.name:upper(), {
        cps = 35
    });
    local v327 = script_Type.play(elocount, p325.et, {
        cps = 35
    });
    local v328 = script_Type.play(Info2, p325.mt, {
        cps = 35
    });

    if v326 then
        table.insert(u323, v326);
    end;

    if v327 then
        table.insert(u323, v327);
    end;

    if v328 then
        table.insert(u323, v328);
    end;
end;

local function u331(p330) -- Line: 2358
    -- upvalues: u302 (ref), TweenService (copy), realfiller (copy)
    if u302 then
        u302:Cancel();
    end;

    u302 = TweenService:Create(realfiller, TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Size = UDim2.new(p330.pct, 0, 1, 0)
    });
    u302:Play();
end;

local function u333(p332) -- Line: 2371
    -- upvalues: rank (copy), u25 (copy), u62 (copy), Info3 (copy), elocount (copy), Info2 (copy), realfiller (copy)
    rank.Image = u25[p332.name] or "rbxassetid://125981469994303";
    u62(Info3, p332.name);
    Info3.Text = p332.name:upper();
    elocount.Text = p332.et;
    Info2.Text = p332.mt;
    realfiller.Size = UDim2.new(p332.pct, 0, 1, 0);
end;

local u334 = nil;

local function u336(p335) -- Line: 2383
    -- upvalues: u334 (ref), u324 (copy), Workspace (copy), TweenService (copy), u305 (copy), rank (copy), u25 (copy), u62 (copy), Info3 (copy), elocount (copy), Info2 (copy), realfiller (copy), u331 (copy)
    u334 = p335.name;
    u324();
    shared.sfx({
        SoundId = "rbxassetid://4612386227",
        Volume = 2,
        Parent = Workspace
    }):Play();
    TweenService:Create(u305, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = 0
    }):Play();
    task.wait(0.1);
    rank.Image = u25[p335.name] or "rbxassetid://125981469994303";
    u62(Info3, p335.name);
    Info3.Text = p335.name:upper();
    elocount.Text = p335.et;
    Info2.Text = p335.mt;
    realfiller.Size = UDim2.new(0, 0, 1, 0);
    TweenService:Create(u305, TweenInfo.new(0.085, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = 1.3
    }):Play();
    task.wait(0.08);
    u331(p335);
    TweenService:Create(u305, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
end;

local function u341(p337) -- Line: 2423
    -- upvalues: u324 (copy), u302 (ref), u308 (ref), u322 (copy), u306 (ref), u336 (copy), u333 (copy)
    u324();

    if u302 then
        u302:Cancel();
    end;

    u308 = 0;
    local name = u322().name;
    local v338 = tick();

    while u306 == p337 do
        local v339 = (tick() - v338) / 1.5;
        local math_clamp_ret = math.clamp(v339, 0, 1);
        u308 = math.floor(math_clamp_ret * 100 + 0.5);
        local v340 = u322();

        if v340.name ~= name then
            u336(v340);
            break;
        end;

        u333(v340);

        if math_clamp_ret >= 1 then
            break;
        end;

        task.wait();
    end;

    if u306 == p337 then
        u308 = nil;
    end;
end;

local function u343() -- Line: 2457
    -- upvalues: u322 (copy), u334 (ref), u336 (copy), rank (copy), u25 (copy), u62 (copy), Info3 (copy), u324 (copy), elocount (copy), Info2 (copy), u331 (copy)
    local v342 = u322();

    if u334 and u334 ~= v342.name then
        u336(v342);

        return;
    end;

    u334 = v342.name;
    rank.Image = u25[v342.name] or "rbxassetid://125981469994303";
    u62(Info3, v342.name);
    u324();
    Info3.Text = v342.name:upper();
    elocount.Text = v342.et;
    Info2.Text = v342.mt;
    u331(v342);
end;

local function u348(p344) -- Line: 2482
    -- upvalues: u306 (ref), u307 (copy), u308 (ref), u322 (copy), u334 (ref), u297 (copy), u300 (copy), realfiller (copy), u324 (copy), Info3 (copy), elocount (copy), Info2 (copy), rank (copy), u25 (copy), u62 (copy), TweenService (copy), u329 (copy), u331 (copy), u341 (copy)
    u306 = u306 + 1;
    local u345 = u306;

    if p344 and u307 then
        u308 = 0;
    end;

    local u346 = u322();
    u334 = u346.name;

    for _, v in pairs(u297) do
        u300[v].Scale = 0;
    end;

    realfiller.Size = UDim2.new(0, 0, 1, 0);
    u324();
    Info3.Text = "";
    elocount.Text = "";
    Info2.Text = "";
    rank.Image = u25[u346.name] or "rbxassetid://125981469994303";
    u62(Info3, u346.name);

    for _, v in pairs(u297) do
        TweenService:Create(u300[v], TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
    end;

    task.delay(0.15, function() -- Line: 2512
        -- upvalues: u306 (ref), u345 (copy), u329 (ref), u346 (copy)
        if u306 ~= u345 then
            return;
        end;

        u329(u346);
    end);
    task.delay(0.04999999999999999, function() -- Line: 2517
        -- upvalues: u306 (ref), u345 (copy), u331 (ref), u346 (copy)
        if u306 ~= u345 then
            return;
        end;

        u331(u346);
    end);
    local v347 = 0.95;

    if p344 and u307 then
        task.delay(v347, function() -- Line: 2525
            -- upvalues: u306 (ref), u345 (copy), u341 (ref)
            if u306 ~= u345 then
                return;
            end;

            u341(u345);
        end);
        v347 = v347 + 1.5 + 1;
    end;

    return v347;
end;

task.spawn(function() -- Line: 2536
    -- upvalues: LocalPlayer (copy), u343 (copy)
    repeat
        task.wait(0.1);
    until LocalPlayer:GetAttribute("RankDatas") and LocalPlayer:GetAttribute("RankPlacements");

    task.wait(0.05);
    u343();
end);
LocalPlayer:GetAttributeChangedSignal("RankDatas"):Connect(u343);
LocalPlayer:GetAttributeChangedSignal("RankPlacements"):Connect(u343);
Workspace:GetAttributeChangedSignal("RankedGods"):Connect(function() -- Line: 2545
    -- upvalues: Container (copy), u343 (copy)
    if Container.Visible then
        u343();
    end;
end);
Container:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 2549
    -- upvalues: Container (copy), u343 (copy)
    if Container.Visible then
        u343();
    end;
end);
Info4.Text = "0/2";
rematch.MouseButton1Click:Connect(v303);

local function _() -- Line: 2558
    -- upvalues: Workspace (copy)
    return Workspace:GetAttribute("RankedThrees") and "3v3s" or (Workspace:GetAttribute("RankedTwos") and "2v2s" or (Workspace:GetAttribute("RankedOnes") and "1v1s" or nil));
end;

local function _() -- Line: 2565
    -- upvalues: Workspace (copy), u301 (ref), u5 (copy), LocalPlayer (copy), u24 (copy), rank (copy), u25 (copy)
    local v349 = Workspace:GetAttribute("RankedThrees") and "3v3s" or (Workspace:GetAttribute("RankedTwos") and "2v2s" or (Workspace:GetAttribute("RankedOnes") and "1v1s" or nil)) or u301;
    local v350 = u5(LocalPlayer:GetAttribute("RankDatas"))[v349];
    local v351 = u24(tonumber(v350) or 0, v349);
    rank.Image = u25[v351 and v351.name or "Unranked"] or "rbxassetid://125981469994303";
end;

realholder:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 2573
    -- upvalues: realholder (copy), Workspace (copy), u301 (ref), u5 (copy), LocalPlayer (copy), u24 (copy), rank (copy), u25 (copy)
    if realholder.Visible then
        local v352 = Workspace:GetAttribute("RankedThrees") and "3v3s" or (Workspace:GetAttribute("RankedTwos") and "2v2s" or (Workspace:GetAttribute("RankedOnes") and "1v1s" or nil)) or u301;
        local v353 = u5(LocalPlayer:GetAttribute("RankDatas"))[v352];
        local v354 = u24(tonumber(v353) or 0, v352);
        rank.Image = u25[v354 and v354.name or "Unranked"] or u25.Unranked;
    end;
end);

local function u358(p355, u356) -- Line: 2579
    -- upvalues: LocalPlayer (copy)
    local v357 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Communicate");

    if v357 then
        v357:FireServer({
            Goal = "Ranked Return",
            To = p355
        });

        return;
    end;

    pcall(function() -- Line: 2584
        -- upvalues: u356 (copy), LocalPlayer (ref)
        game:GetService("TeleportService"):Teleport(u356, LocalPlayer);
    end);
end;

newgame.MouseButton1Click:Connect(function() -- Line: 2588
    -- upvalues: Workspace (copy), u358 (copy)
    if shared and shared.sfx then
        shared.sfx({
            SoundId = "rbxassetid://6895079853",
            Volume = 0.5,
            Parent = Workspace
        }):Play();
    end;

    if not (Workspace:GetAttribute("RankedThrees") or (Workspace:GetAttribute("RankedTwos") or Workspace:GetAttribute("RankedOnes"))) then
        return;
    end;

    u358("Queue", 12360882630);
end);
local u359 = nil;

local function v361() -- Line: 2595
    -- upvalues: Workspace (copy), u359 (ref), newgame (copy)
    local Attribute = Workspace:GetAttribute("QueueReturnAt");

    if not Attribute or u359 then
        return;
    end;

    u359 = task.spawn(function() -- Line: 2598
        -- upvalues: Attribute (copy), Workspace (ref), newgame (ref)
        while true do
            local v360 = Attribute - Workspace:GetServerTimeNow();
            local math_ceil_ret = math.ceil(v360);
            newgame.Text = math_ceil_ret > 0 and (("NEW GAME (%d)"):format(math_ceil_ret) or "NEW GAME") or "NEW GAME";

            if math_ceil_ret <= 0 then
                break;
            end;

            task.wait(0.25);
        end;
    end);
end;

Workspace:GetAttributeChangedSignal("QueueReturnAt"):Connect(v361);
v361();
hub.MouseButton1Click:Connect(function() -- Line: 2610
    -- upvalues: Workspace (copy), LocalPlayer (copy)
    if shared and shared.sfx then
        shared.sfx({
            SoundId = "rbxassetid://6895079853",
            Volume = 0.5,
            Parent = Workspace
        }):Play();
    end;

    pcall(function() -- Line: 2612
        -- upvalues: LocalPlayer (ref)
        game:GetService("TeleportService"):Teleport(12360882630, LocalPlayer);
    end);
end);
maingame.MouseButton1Click:Connect(function() -- Line: 2615
    -- upvalues: Workspace (copy), u358 (copy)
    if shared and shared.sfx then
        shared.sfx({
            SoundId = "rbxassetid://6895079853",
            Volume = 0.5,
            Parent = Workspace
        }):Play();
    end;

    u358("Main", 10449761463);
end);
readyup.Visible = false;
local u362 = false;

local function u367() -- Line: 2625
    -- upvalues: Workspace (copy), readyup (copy), Info5 (copy)
    local v363 = Workspace:GetAttribute("RankedReadyCount") or 0;
    local v364 = Workspace:GetAttribute("RankedReadyMax") or 0;
    local v365 = Workspace:GetAttribute("RankedReadyLocked") == true;
    local v366 = Workspace:GetAttribute("GameStarted") == true;

    if v364 <= 0 or (v365 or v366) then
        readyup.Visible = false;

        return;
    end;

    Info5.Text = string.format("%d/%d", v363, v364);
    readyup.Visible = true;
end;

task.delay(3.5, function() -- Line: 2641
    -- upvalues: Workspace (copy), readyup (copy), u367 (copy)
    if Workspace:GetAttribute("RankedReadyLocked") == true or (Workspace:GetAttribute("GameStarted") == true or (Workspace:GetAttribute("RankedReadyMax") or 0) <= 0) then
        return;
    end;

    repeat
        task.wait();
    until game:IsLoaded();

    readyup.Visible = true;
    u367();
end);
readyup.MouseButton1Click:Connect(function() -- Line: 2655
    -- upvalues: u362 (ref), Workspace (copy), LocalPlayer (copy)
    if u362 then
        return;
    end;

    if Workspace:GetAttribute("RankedReadyLocked") or Workspace:GetAttribute("GameStarted") then
        return;
    end;

    u362 = true;

    if shared and shared.sfx then
        shared.sfx({
            SoundId = "rbxassetid://6895079853",
            Volume = 0.5,
            Parent = Workspace
        }):Play();
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("Communicate");
    end;

    if Character then
        Character:FireServer({
            Goal = "Ranked Ready Up"
        });
    end;
end);
Workspace:GetAttributeChangedSignal("RankedReadyCount"):Connect(u367);
Workspace:GetAttributeChangedSignal("RankedReadyMax"):Connect(u367);
Workspace:GetAttributeChangedSignal("RankedReadyLocked"):Connect(u367);
Workspace:GetAttributeChangedSignal("GameStarted"):Connect(u367);

local function _() -- Line: 2678
    -- upvalues: Workspace (copy)
    return Workspace:GetAttribute("RankedOnes") or (Workspace:GetAttribute("RankedTwos") or Workspace:GetAttribute("RankedThrees"));
end;

local u368 = false;

local function u371() -- Line: 2686
    -- upvalues: u368 (ref), Workspace (copy), u64 (ref), u79 (ref), u73 (ref), u69 (ref), u114 (copy), u152 (copy), Counter (copy), TextColor3 (copy), u151 (ref), MatchSearch (copy), readyup (copy), RankedOther (copy), realholder (copy), u301 (ref), u348 (copy), Ranked2 (copy)
    if u368 then
        return;
    end;

    if not (Workspace:GetAttribute("RankedOnes") or (Workspace:GetAttribute("RankedTwos") or Workspace:GetAttribute("RankedThrees"))) then
        return;
    end;

    if not Workspace:GetAttribute("FoundWinner") then
        return;
    end;

    task.wait(6);
    u368 = true;
    u64 = false;
    u79 = false;
    u73 = false;
    u69 = "idle";
    local v369 = u114;
    v369.token = v369.token + 1;

    if u114.task then
        task.cancel(u114.task);
        u114.task = nil;
    end;

    local v370 = u152;
    v370.threadtoken = v370.threadtoken + 1;

    if u152.colortween then
        u152.colortween:Cancel();
        u152.colortween = nil;
    end;

    Counter.TextColor3 = TextColor3;
    Counter.Text = "00:00";
    u151 = 0;
    MatchSearch.Visible = false;
    readyup.Visible = false;
    RankedOther.Visible = false;
    realholder.Visible = true;
    u301 = Workspace:GetAttribute("RankedThrees") and "3v3s" or (Workspace:GetAttribute("RankedTwos") and "2v2s" or (Workspace:GetAttribute("RankedOnes") and "1v1s" or nil)) or u301;
    u348();

    if shared.virtualcursor then
        pcall(shared.virtualcursor, Ranked2);
    end;
end;

if Workspace:GetAttribute("FoundWinner") then
    u371();
end;

Workspace:GetAttributeChangedSignal("FoundWinner"):Connect(function() -- Line: 2720
    -- upvalues: Workspace (copy), u371 (copy)
    if Workspace:GetAttribute("FoundWinner") then
        u371();
    end;
end);