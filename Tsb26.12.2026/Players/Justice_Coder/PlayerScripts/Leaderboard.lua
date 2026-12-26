-- LocalScript: Leaderboard
-- Path: Players/Justice_Coder/PlayerScripts/Leaderboard

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local StarterGui = game:GetService("StarterGui");
local GuiService = game:GetService("GuiService");
local TweenService = game:GetService("TweenService");
local HttpService = game:GetService("HttpService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Teams = game:GetService("Teams");

while UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled do
    UserInputService:GetPropertyChangedSignal("KeyboardEnabled"):Wait();
end;

local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local TweenInfo_new_ret = TweenInfo.new(0.125, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.125, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local UDim2_fromOffset_ret = UDim2.fromOffset(35, 35);
local u1 = { "1v1s", "2v2s", "3v3s" };

local function _() -- Line: 47
    local shared_sfx = shared.sfx;

    if not shared_sfx then
        return;
    end;

    shared_sfx({
        SoundId = "rbxassetid://17582213219",
        Volume = 0.15,
        Parent = workspace
    }):Play();
end;

local function v2() -- Line: 59
    -- upvalues: StarterGui (copy)
    local success, result = pcall(StarterGui.GetCoreGuiEnabled, StarterGui, Enum.CoreGuiType.PlayerList);

    if success and result == false then
        return;
    end;

    pcall(StarterGui.SetCoreGuiEnabled, StarterGui, Enum.CoreGuiType.PlayerList, false);
end;

local success, result = pcall(StarterGui.GetCoreGuiEnabled, StarterGui, Enum.CoreGuiType.PlayerList);

if not success or result ~= false then
    pcall(StarterGui.SetCoreGuiEnabled, StarterGui, Enum.CoreGuiType.PlayerList, false);
end;

LocalPlayer.CharacterAdded:Connect(v2);
task.spawn(function() -- Line: 68
    -- upvalues: StarterGui (copy)
    local os_clock_ret = os.clock();

    repeat
        task.wait(0.1);
        local success2, result2 = pcall(StarterGui.GetCoreGuiEnabled, StarterGui, Enum.CoreGuiType.PlayerList);

        if not success2 or result2 ~= false then
            pcall(StarterGui.SetCoreGuiEnabled, StarterGui, Enum.CoreGuiType.PlayerList, false);
        end;
    until os.clock() - os_clock_ret > 5;

    while true do
        local v3, v4;

        repeat
            task.wait(3);
            v3, v4 = pcall(StarterGui.GetCoreGuiEnabled, StarterGui, Enum.CoreGuiType.PlayerList);
        until not v3 or v4 ~= false;

        pcall(StarterGui.SetCoreGuiEnabled, StarterGui, Enum.CoreGuiType.PlayerList, false);
    end;
end);
local LeaderboardUI = ReplicatedStorage:WaitForChild("LeaderboardUI");
local MainHolder = LeaderboardUI:WaitForChild("MainHolder");
local Templates = LeaderboardUI:WaitForChild("Templates");
local PlayerEntry = Templates:WaitForChild("PlayerEntry");
local GameStat = Templates:WaitForChild("GameStat");
local StatHeader = Templates:WaitForChild("StatHeader");
local TeamList = Templates:WaitForChild("TeamList");
local PlayerDropdown = Templates:WaitForChild("PlayerDropdown");
local AvatarImage = Templates:WaitForChild("AvatarImage");

local function _(p5, p6) -- Line: 94
    return p5 and p5:FindFirstChild(p6, true) or nil;
end;

local function u9(p7, p8) -- Line: 98
    if not p7 then
        return nil;
    end;

    for _, descendant in ipairs(p7:GetDescendants()) do
        if descendant.Name == p8 and descendant:IsA("TextLabel") then
            return descendant;
        end;
    end;

    return nil;
end;

local function _(p10) -- Line: 108
    local v11;

    if p10 == nil then
        v11 = false;
    else
        v11 = p10:IsA("GuiObject");
    end;

    return v11;
end;

local function _(p12) -- Line: 112
    return p12:FindFirstChild("PlayerEntryContentFrame") or p12 and p12:FindFirstChild("PlayerEntryContentFrame", true) or nil;
end;

local function _(p13) -- Line: 116
    local PlayerEntryContentFrame = p13:FindFirstChild("PlayerEntryContentFrame");

    if not PlayerEntryContentFrame then
        if p13 then
            PlayerEntryContentFrame = p13:FindFirstChild("PlayerEntryContentFrame", true) or nil;
        else
            PlayerEntryContentFrame = nil;
        end;
    end;

    return PlayerEntryContentFrame and PlayerEntryContentFrame:FindFirstChild("OverlayFrame") or (p13 and p13:FindFirstChild("OverlayFrame", true) or nil);
end;

local v14 = TeamList:FindFirstChildWhichIsA("UIListLayout", true);

if v14 then
    v14.Padding = UDim.new(0, 5);
end;

local v15;

if TeamList == nil then
    v15 = false;
else
    v15 = TeamList:IsA("GuiObject");
end;

if v15 then
    TeamList.AutomaticSize = Enum.AutomaticSize.Y;
end;

local v16;

if PlayerEntry then
    v16 = PlayerEntry:FindFirstChild("NameFrame", true) or nil;
else
    v16 = nil;
end;

if v16 then
    v16 = v16:FindFirstChild("Layout");
end;

if v16 and v16:IsA("UIListLayout") then
    v16.Padding = UDim.new(0, 5);
end;

local PlayerEntryContentFrame = PlayerEntry:FindFirstChild("PlayerEntryContentFrame");

if not PlayerEntryContentFrame then
    if PlayerEntry then
        PlayerEntryContentFrame = PlayerEntry:FindFirstChild("PlayerEntryContentFrame", true) or nil;
    else
        PlayerEntryContentFrame = nil;
    end;
end;

local v17 = PlayerEntryContentFrame and PlayerEntryContentFrame:FindFirstChild("OverlayFrame");

if not v17 then
    if PlayerEntry then
        v17 = PlayerEntry:FindFirstChild("OverlayFrame", true) or nil;
    else
        v17 = nil;
    end;
end;

if v17 then
    for _, child in ipairs(v17:GetChildren()) do
        if child.Name:sub(1, 9) == "GameStat_" then
            child:Destroy();
        end;
    end;
end;

local ScreenGui = Instance.new("ScreenGui");
ScreenGui.Name = "RankedPlayerList";
ScreenGui.ResetOnSpawn = false;
ScreenGui.IgnoreGuiInset = true;
ScreenGui.DisplayOrder = 5;
ScreenGui.Parent = PlayerGui;
local u18 = MainHolder:Clone();
u18.Parent = ScreenGui;
local Children = u18:FindFirstChild("Children");
local u19;

if u18 then
    u19 = u18:FindFirstChild("OffsetFrame", true) or nil;
else
    u19 = nil;
end;

local u20;

if u18 then
    u20 = u18:FindFirstChild("OffsetUndoFrame", true) or nil;
else
    u20 = nil;
end;

local u21;

if u18 then
    u21 = u18:FindFirstChild("ChildrenFrame", true) or nil;
else
    u21 = nil;
end;

local v22;

if u18 then
    v22 = u18:FindFirstChild("DismissButton", true) or nil;
else
    v22 = nil;
end;

local u23;

if u18 then
    u23 = u18:FindFirstChild("ScrollingFrameContainer", true) or nil;
else
    u23 = nil;
end;

local v24;

if u19 == nil then
    v24 = false;
else
    v24 = u19:IsA("GuiObject");
end;

local u25;

if v24 then
    u25 = u19.Position or nil;
else
    u25 = nil;
end;

local v26;

if u20 == nil then
    v26 = false;
else
    v26 = u20:IsA("GuiObject");
end;

if v26 then
    u20.AutomaticSize = Enum.AutomaticSize.Y;
end;

local v27;

if u23 == nil then
    v27 = false;
else
    v27 = u23:IsA("GuiObject");
end;

if v27 then
    u23.AutomaticSize = Enum.AutomaticSize.None;
    u23.Size = UDim2.new(1, 0, u23.Size.Y.Scale, u23.Size.Y.Offset);
end;

local v28;

if u18 then
    v28 = u18:FindFirstChild("SizeOffsetFrame", true) or nil;
else
    v28 = nil;
end;

local v29;

if v28 == nil then
    v29 = false;
else
    v29 = v28:IsA("GuiObject");
end;

if v29 then
    v28.AutomaticSize = Enum.AutomaticSize.XY;
    v28.Size = UDim2.new(v28.Size.X.Scale, 0, v28.Size.Y.Scale, 0);
end;

local v30;

if u18 then
    v30 = u18:FindFirstChild("TitleBar", true) or nil;
else
    v30 = nil;
end;

local v31;

if v30 == nil then
    v31 = false;
else
    v31 = v30:IsA("GuiObject");
end;

if v31 then
    v30.AutomaticSize = Enum.AutomaticSize.X;
    v30.Size = UDim2.new(v30.Size.X.Scale, 0, v30.Size.Y.Scale, v30.Size.Y.Offset);
end;

local v32;

if u21 == nil then
    v32 = false;
else
    v32 = u21:IsA("GuiObject");
end;

if v32 then
    u21.AutomaticSize = Enum.AutomaticSize.X;
    u21.Size = UDim2.new(u21.Size.X.Scale, 0, u21.Size.Y.Scale, u21.Size.Y.Offset);
end;

for _, v in ipairs({ "TopRoundedRect", "BottomRoundedRect" }) do
    local v33;

    if u18 then
        v33 = u18:FindFirstChild(v, true) or nil;
    else
        v33 = nil;
    end;

    local v34;

    if v33 == nil then
        v34 = false;
    else
        v34 = v33:IsA("GuiObject");
    end;

    if v34 then
        v33.Size = UDim2.new(1, 0, v33.Size.Y.Scale, v33.Size.Y.Offset);
    end;
end;

local u35;

if u18 then
    u35 = u18:FindFirstChild("ScrollingFrame", true) or nil;
else
    u35 = nil;
end;

local u36;

if u18 then
    u36 = u18:FindFirstChild("ScrollingFrameClippingFrame", true) or nil;
else
    u36 = nil;
end;

local u37;

if u20 then
    u37 = u20:FindFirstChildWhichIsA("UIListLayout");
end;

if u35 and u35:IsA("ScrollingFrame") then
    u35.AutomaticSize = Enum.AutomaticSize.None;
    u35.AutomaticCanvasSize = Enum.AutomaticSize.None;
end;

local v38;

if u36 == nil then
    v38 = false;
else
    v38 = u36:IsA("GuiObject");
end;

if v38 then
    u36.AutomaticSize = Enum.AutomaticSize.None;
end;

if u37 and (u35 and u35:IsA("ScrollingFrame")) then
    local function v43() -- Line: 217
        -- upvalues: u37 (copy), u35 (copy), u36 (copy), u23 (copy)
        local Y = u37.AbsoluteContentSize.Y;
        local math_min_ret = math.min(Y, 280);
        u35.Size = UDim2.new(u35.Size.X.Scale, u35.Size.X.Offset, 0, math_min_ret);
        u35.CanvasSize = UDim2.fromOffset(0, Y);
        local v39 = u36;
        local v40;

        if v39 == nil then
            v40 = false;
        else
            v40 = v39:IsA("GuiObject");
        end;

        if v40 then
            u36.Size = UDim2.new(1, 0, 0, math_min_ret);
        end;

        local v41 = u23;
        local v42;

        if v41 == nil then
            v42 = false;
        else
            v42 = v41:IsA("GuiObject");
        end;

        if v42 then
            u23.Size = UDim2.new(u23.Size.X.Scale, u23.Size.X.Offset, 0, math_min_ret);
        end;
    end;

    u37:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(v43);
    v43();
end;

local u44 = {};
local u45 = {};
local u46 = {};
local u47 = true;
local u48 = nil;
local u49 = {};
local u50 = {};
local u51 = {};
local u52 = {};
local u53 = {};
local u54 = setmetatable({}, {
    __mode = "k"
});

local function _(p55) -- Line: 254
    -- upvalues: u54 (copy)
    local v56 = u54[p55];

    if v56 then
        v56:Cancel();
        u54[p55] = nil;
    end;
end;

local function u64(u57, p58, p59, u60) -- Line: 262
    -- upvalues: u54 (copy), TweenService (copy)
    local v61 = u54[u57];

    if v61 then
        v61:Cancel();
        u54[u57] = nil;
    end;

    local u62 = TweenService:Create(u57, p58, p59);
    u54[u57] = u62;
    u62.Completed:Connect(function(p63) -- Line: 268
        -- upvalues: u54 (ref), u57 (copy), u62 (copy), u60 (copy)
        if u54[u57] == u62 then
            u54[u57] = nil;
        end;

        if u60 and p63 == Enum.PlaybackState.Completed then
            u60();
        end;
    end);
    u62:Play();

    return u62;
end;

local function _(p65) -- Line: 281
    for _, v in ipairs(p65) do
        v:Disconnect();
    end;

    table.clear(p65);
end;

local u66 = {
    [3350014406] = true,
    [747447782] = true,
    [1001242712] = true,
    [56721213] = true,
    [1446694201] = true,
    [76707998] = true
};
local u67 = {
    [422755031] = true,
    [117723419] = true,
    [971193650] = true,
    [278097946] = true,
    [1526501409] = true,
    [3350014406] = true,
    [41022405] = true,
    [156112298] = true,
    [9684094059] = true,
    [77342385] = true,
    [292707170] = true,
    [38307780] = true,
    [221681529] = true,
    [2544664287] = true,
    [66105529] = true,
    [60862201] = true,
    [123755248] = true,
    [1974829690] = true
};
local u68 = {
    [292707170] = true,
    [278097946] = true
};

local function _(p69) -- Line: 330
    -- upvalues: u66 (copy), u67 (copy)
    return u66[p69.UserId] and "dev" or (u67[p69.UserId] and "tester" or nil);
end;

local v70 = { {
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
local u71 = {
    ["1v1s"] = v70,
    ["2v2s"] = v70,
    ["3v3s"] = v70
};
local u72 = {
    Unranked = "rbxassetid://125981469994303",
    Wolf = "rbxassetid://78355287626071",
    Tiger = "rbxassetid://76227211350676",
    Demon = "rbxassetid://83066656945371",
    Dragon = "rbxassetid://104728265939518",
    ["Cosmic Threat"] = "rbxassetid://111531290254363",
    Calamity = "rbxassetid://98907003282973",
    God = "rbxassetid://106265317134078"
};
local u73 = {
    Unranked = { Color3.fromRGB(200, 200, 200), Color3.fromRGB(120, 120, 120) },
    Wolf = { Color3.fromRGB(225, 235, 245), Color3.fromRGB(110, 135, 165) },
    Tiger = { Color3.fromRGB(255, 170, 55), Color3.fromRGB(170, 70, 20) },
    Demon = { Color3.fromRGB(225, 50, 50), Color3.fromRGB(75, 8, 14) },
    Dragon = { Color3.fromRGB(255, 205, 70), Color3.fromRGB(35, 130, 70) },
    ["Cosmic Threat"] = { Color3.fromRGB(170, 100, 240), Color3.fromRGB(55, 90, 220) },
    Calamity = { Color3.fromRGB(255, 100, 30), Color3.fromRGB(212, 19, 22) },
    God = { Color3.fromRGB(255, 255, 240), Color3.fromRGB(255, 210, 75) }
};
local u74 = {
    Unranked = 0,
    Wolf = 1,
    Tiger = 2,
    Demon = 3,
    Dragon = 4,
    ["Cosmic Threat"] = 5,
    Calamity = 6,
    God = 7
};

local function u76(p75) -- Line: 387
    -- upvalues: HttpService (copy)
    if typeof(p75) ~= "string" or p75 == "" then
        return {};
    end;

    local success2, result2 = pcall(HttpService.JSONDecode, HttpService, p75);

    return (not success2 or typeof(result2) ~= "table") and {} or result2;
end;

local function u81(p77, p78) -- Line: 401
    -- upvalues: u71 (copy)
    local v79 = u71[p78];

    if not v79 then
        return "Unranked";
    end;

    local v80 = tonumber(p77) or 0;
    local math_max_ret = math.max(0, v80);

    for _, v in ipairs(v79) do
        if v.min <= math_max_ret then
            return v.name;
        end;
    end;

    return "Unranked";
end;

local u82 = "";
local u83 = {};

local function _(p84, p85) -- Line: 418
    -- upvalues: u82 (ref), u83 (ref), u76 (copy)
    local v86 = workspace:GetAttribute("RankedGods") or "";

    if v86 ~= u82 then
        local v87 = u76(v86);
        u82 = v86;
        u83 = v87;
    end;

    local v88 = u83[p85];
    local v89;

    if typeof(v88) == "table" then
        v89 = table.find(v88, p84.UserId) ~= nil;
    else
        v89 = false;
    end;

    return v89;
end;

local function u105(p90) -- Line: 430
    -- upvalues: u53 (copy), u76 (copy), u1 (copy), u81 (copy), u82 (ref), u83 (ref), u74 (copy)
    local Attribute = p90:GetAttribute("RankDatas");
    local Attribute2 = p90:GetAttribute("RankPlacements");
    local v91 = typeof(Attribute) == "string" and Attribute and Attribute or "";
    local v92 = typeof(Attribute2) == "string" and Attribute2 and Attribute2 or "";
    local v93 = v91 .. "|" .. v92 .. "|" .. (workspace:GetAttribute("RankedGods") or "");
    local v94 = u53[p90.UserId];

    if v94 and v94.key == v93 then
        return v94.result;
    end;

    local v95 = u76(v91);
    local v96 = u76(v92);
    local v97 = nil;

    for _, v in ipairs(u1) do
        local v98 = tonumber(v95[v]) or 0;
        local v99 = (tonumber(v96[v]) or 0) >= 0 and (u81(v98, v) or "Unranked") or "Unranked";

        if v99 == "Calamity" then
            local v100 = workspace:GetAttribute("RankedGods") or "";

            if v100 ~= u82 then
                local v101 = u76(v100);
                u82 = v100;
                u83 = v101;
            end;

            local v102 = u83[v];
            local v103;

            if typeof(v102) == "table" then
                v103 = table.find(v102, p90.UserId) ~= nil;
            else
                v103 = false;
            end;

            v99 = v103 and "God" or v99;
        end;

        local v104 = u74[v99] or 0;

        if not (v97 and (v97.tieridx >= v104 and (v104 ~= v97.tieridx or v97.elo >= v98))) then
            v97 = {
                name = v99,
                elo = v98,
                mode = v,
                tieridx = v104
            };
        end;
    end;

    u53[p90.UserId] = {
        key = v93,
        result = v97
    };

    return v97;
end;

local function u109(p106, p107) -- Line: 464
    -- upvalues: u73 (copy)
    if p106 then
        p106 = p106:FindFirstChildOfClass("UIGradient");
    end;

    local v108 = u73[p107];

    if not (p106 and v108) then
        return;
    end;

    p106.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, v108[1]), ColorSequenceKeypoint.new(1, v108[2]) });
end;

local function u113(p110) -- Line: 476
    if typeof(p110) ~= "number" then
        return tostring(p110);
    end;

    local math_floor_ret = math.floor(p110 + 0.5);
    local v111 = tostring(math_floor_ret);
    local v112;

    repeat
        v111, v112 = string.gsub(v111, "^(-?%d+)(%d%d%d)", "%1,%2");
    until v112 == 0;

    return v111;
end;

local function _(p114) -- Line: 492
    local PlayerStatDisplay = p114:FindFirstChild("PlayerStatDisplay");

    if PlayerStatDisplay and PlayerStatDisplay:IsA("TextLabel") then
        return PlayerStatDisplay;
    end;

    return p114:FindFirstChildWhichIsA("TextLabel", true);
end;

local function _(p115, p116) -- Line: 499
    local v117 = p115:IsA("TextLabel") and p115 and p115 or p115:FindFirstChildWhichIsA("TextLabel", true);

    if v117 then
        v117.Text = p116;
    end;
end;

local function _(p118) -- Line: 505
    return tonumber(p118:GetAttribute("LeaderboardOrder")) or (1 / 0);
end;

local function u121(p119, p120) -- Line: 509
    if p119.order == p120.order then
        return p119.name < p120.name;
    end;

    return p119.order < p120.order;
end;

local function u125(p122) -- Line: 515
    -- upvalues: u121 (copy)
    local v123 = {};

    for _, child in ipairs(p122:GetChildren()) do
        if child:IsA("ValueBase") then
            local v124 = {
                instance = child,
                name = child.Name,
                order = tonumber(child:GetAttribute("LeaderboardOrder")) or (1 / 0)
            };
            table.insert(v123, v124);
        end;
    end;

    table.sort(v123, u121);

    return v123;
end;

local function u130() -- Line: 530
    -- upvalues: Players (copy), u121 (copy)
    local v126 = {};

    for _, v in ipairs(Players:GetPlayers()) do
        local leaderstats = v:FindFirstChild("leaderstats");

        if leaderstats then
            for _, child in ipairs(leaderstats:GetChildren()) do
                if child:IsA("ValueBase") then
                    local v127 = tonumber(child:GetAttribute("LeaderboardOrder")) or (1 / 0);
                    local v128 = v126[child.Name];

                    if v128 == nil or v127 < v128 then
                        v126[child.Name] = v127;
                    end;
                end;
            end;
        end;
    end;

    local v129 = {};

    for i, v in pairs(v126) do
        table.insert(v129, {
            name = i,
            order = v
        });
    end;

    table.sort(v129, u121);

    return v129;
end;

local u131 = false;

local function u134(p132, p133) -- Line: 564
    if p132.kills ~= p133.kills then
        return p132.kills > p133.kills;
    end;

    if p132.sortname == p133.sortname then
        return p132.uid < p133.uid;
    end;

    return p132.sortname < p133.sortname;
end;

local function u137() -- Line: 570
    -- upvalues: u44 (copy), u134 (copy)
    local v135 = {};

    for _, v in pairs(u44) do
        local Parent = v.row.Parent;

        if Parent then
            v.sortname = string.lower(v.player.DisplayName);
            local v136 = v135[Parent];

            if not v136 then
                v136 = {};
                v135[Parent] = v136;
            end;

            table.insert(v136, v);
        end;
    end;

    for _, v in pairs(v135) do
        table.sort(v, u134);

        for i, v3 in ipairs(v) do
            v3.row.LayoutOrder = i;
        end;
    end;
end;

local function u138() -- Line: 595
    -- upvalues: u131 (ref), u137 (copy)
    if u131 then
        return;
    end;

    u131 = true;
    task.defer(function() -- Line: 598
        -- upvalues: u131 (ref), u137 (ref)
        u131 = false;
        u137();
    end);
end;

local function u142() -- Line: 606
    -- upvalues: Children (copy), u21 (copy)
    local v139 = Children;
    local v140;

    if v139 == nil then
        v140 = false;
    else
        v140 = v139:IsA("GuiObject");
    end;

    if not (v140 and u21) then
        return;
    end;

    local v141 = 0;

    for _, child in ipairs(u21:GetChildren()) do
        if child:IsA("GuiObject") and child.Visible then
            v141 = v141 + child.Size.X.Offset;
        end;
    end;

    if v141 <= 0 then
        return;
    end;

    Children.Size = UDim2.new(0, v141 + 8, Children.Size.Y.Scale, Children.Size.Y.Offset);
end;

local function u147() -- Line: 622
    -- upvalues: u21 (copy), u130 (copy), u45 (copy), StatHeader (copy), u142 (copy)
    if not u21 then
        return;
    end;

    local v143 = u130();
    local v144 = {};

    for _, v in ipairs(v143) do
        v144[v.name] = true;
    end;

    for i, v in pairs(u45) do
        if not v144[i] then
            v:Destroy();
            u45[i] = nil;
        end;
    end;

    for i, v in ipairs(v143) do
        local v145 = u45[v.name];

        if not v145 then
            v145 = StatHeader:Clone();
            v145.Name = "stat_" .. v.name;
            local name = v.name;
            local v146 = v145:IsA("TextLabel") and v145 and v145 or v145:FindFirstChildWhichIsA("TextLabel", true);

            if v146 then
                v146.Text = name;
            end;

            v145.Parent = u21;
            u45[v.name] = v145;
        end;

        if v145:IsA("GuiObject") then
            v145.LayoutOrder = i + 1;
        end;
    end;

    u142();
end;

local u148 = false;

local function u149() -- Line: 663
    -- upvalues: u148 (ref), u147 (copy)
    if u148 then
        return;
    end;

    u148 = true;
    task.defer(function() -- Line: 666
        -- upvalues: u148 (ref), u147 (ref)
        u148 = false;
        u147();
    end);
end;

local function _(p150) -- Line: 674
    local Team = p150.Team;

    return Team and Team.Name or "Neutral";
end;

local function _(p151) -- Line: 679
    -- upvalues: Teams (copy)
    if not p151 then
        return 999;
    end;

    for i, v in ipairs(Teams:GetTeams()) do
        if v == p151 then
            return i;
        end;
    end;

    return 1;
end;

local function _(p152) -- Line: 688
    -- upvalues: u46 (copy), TeamList (copy), Teams (copy), u20 (copy)
    local Team = p152.Team;
    local v153 = Team and Team.Name or "Neutral";
    local v154 = u46[v153];

    if v154 and v154.Parent then
        return v154;
    end;

    local v155 = TeamList:Clone();
    v155.Name = "TeamList_" .. v153;
    local v156;

    if v155 == nil then
        v156 = false;
    else
        v156 = v155:IsA("GuiObject");
    end;

    if v156 then
        local Team2 = p152.Team;
        local v157;

        if Team2 then
            v157 = 1;

            for i, v in ipairs(Teams:GetTeams()) do
                if v == Team2 then
                    v157 = i;
                    break;
                end;
            end;
        else
            v157 = 999;
        end;

        v155.LayoutOrder = v157;
    end;

    v155.Parent = u20;
    u46[v153] = v155;

    return v155;
end;

local function u161() -- Line: 708
    -- upvalues: u46 (copy)
    for i, v in pairs(u46) do
        if v.Parent then
            local v158 = i;
            local v159 = v;
            local v160 = false;

            for _, child in ipairs(v:GetChildren()) do
                if child.Name:sub(1, 12) == "PlayerEntry_" then
                    v160 = true;
                    break;
                end;
            end;

            if not v160 then
                v159:Destroy();
                u46[v158] = nil;
            end;
        else
            u46[i] = nil;
        end;
    end;
end;

local u162 = nil;

local function u164(p163) -- Line: 735
    for _, v in ipairs(p163.statconns) do
        v:Disconnect();
    end;

    table.clear(p163.statconns);

    for _, v in ipairs(p163.statcells) do
        v:Destroy();
    end;

    table.clear(p163.statcells);
    p163.kills = 0;
end;

local function u169(u165) -- Line: 750
    -- upvalues: u125 (copy), GameStat (copy), u113 (copy), u138 (ref), u162 (ref)
    local leaderstats = u165.player:FindFirstChild("leaderstats");

    if not (leaderstats and u165.overlay) then
        return;
    end;

    for i, v in ipairs((u125(leaderstats))) do
        local v166 = GameStat:Clone();
        v166.Name = "GameStat_" .. v.name;
        local v167;

        if v166 == nil then
            v167 = false;
        else
            v167 = v166:IsA("GuiObject");
        end;

        if v167 then
            v166.LayoutOrder = i;
        end;

        local PlayerStatDisplay = v166:FindFirstChild("PlayerStatDisplay");

        if not (PlayerStatDisplay and PlayerStatDisplay:IsA("TextLabel")) then
            PlayerStatDisplay = v166:FindFirstChildWhichIsA("TextLabel", true);
        end;

        local instance = v.instance;
        local u168 = v.name == "Kills";

        if PlayerStatDisplay then
            PlayerStatDisplay.Text = u113(instance.Value);
        end;

        if u168 then
            u165.kills = tonumber(instance.Value) or 0;
        end;

        v166.Parent = u165.overlay;
        table.insert(u165.statcells, v166);
        local statconns = u165.statconns;
        local PropertyChangedSignal = instance:GetPropertyChangedSignal("Value");
        table.insert(statconns, PropertyChangedSignal:Connect(function() -- Line: 776
            -- upvalues: instance (copy), PlayerStatDisplay (copy), u113 (ref), u168 (copy), u165 (copy), u138 (ref)
            local Value = instance.Value;

            if PlayerStatDisplay then
                PlayerStatDisplay.Text = u113(Value);
            end;

            if u168 then
                u165.kills = tonumber(Value) or 0;
                u138();
            end;
        end));
        local statconns2 = u165.statconns;
        local PropertyChangedSignal2 = instance:GetPropertyChangedSignal("Name");
        table.insert(statconns2, PropertyChangedSignal2:Connect(function() -- Line: 788
            -- upvalues: u162 (ref), u165 (copy)
            u162(u165);
        end));
    end;

    u138();
end;

local function _(p170) -- Line: 797
    -- upvalues: u164 (copy), u169 (copy)
    u164(p170);
    u169(p170);
end;

u162 = function(u171) -- Line: 803
    -- upvalues: u44 (copy), u164 (copy), u169 (copy), u149 (ref)
    if u171.rebuildpending then
        return;
    end;

    u171.rebuildpending = true;
    task.defer(function() -- Line: 807
        -- upvalues: u171 (copy), u44 (ref), u164 (ref), u169 (ref), u149 (ref)
        u171.rebuildpending = false;

        if u44[u171.uid] ~= u171 then
            return;
        end;

        local v172 = u171;
        u164(v172);
        u169(v172);
        u149();
    end);
end;

local function u177(u173, p174) -- Line: 817
    -- upvalues: u164 (copy), u169 (copy), u149 (ref), u162 (ref)
    local lsconns = u173.lsconns;

    for _, v in ipairs(lsconns) do
        v:Disconnect();
    end;

    table.clear(lsconns);
    u164(u173);
    u169(u173);
    u149();

    local function v176(p175) -- Line: 823
        -- upvalues: u162 (ref), u173 (copy)
        if p175:IsA("ValueBase") then
            u162(u173);
        end;
    end;

    table.insert(u173.lsconns, p174.ChildAdded:Connect(v176));
    table.insert(u173.lsconns, p174.ChildRemoved:Connect(v176));
end;

local function _(p178) -- Line: 834
    return p178.HasVerifiedBadge == true;
end;

local function _(u179) -- Line: 838
    local success2, result2 = pcall(function() -- Line: 839
        -- upvalues: u179 (copy)
        return u179.HasRobloxSubscription;
    end);

    if success2 then
        success2 = result2 == true;
    end;

    return success2;
end;

local function _(u180, p181) -- Line: 844
    local DisplayName = u180.DisplayName;

    if p181 and u180.HasVerifiedBadge == true then
        return DisplayName .. " ";
    end;

    local success2, result2 = pcall(function() -- Line: 839
        -- upvalues: u180 (copy)
        return u180.HasRobloxSubscription;
    end);

    if success2 then
        success2 = result2 == true;
    end;

    if success2 then
        return DisplayName .. string.format(
            " <font family=\"%s\">premium</font>",
            "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
        );
    end;

    return DisplayName;
end;

local function _(p182, u183, p184) -- Line: 857
    p182.RichText = true;
    p182.TextTruncate = Enum.TextTruncate.AtEnd;
    local DisplayName = u183.DisplayName;

    if p184 and u183.HasVerifiedBadge == true then
        DisplayName = DisplayName .. " ";
    else
        local success2, result2 = pcall(function() -- Line: 839
            -- upvalues: u183 (copy)
            return u183.HasRobloxSubscription;
        end);

        if success2 then
            success2 = result2 == true;
        end;

        if success2 then
            DisplayName = DisplayName .. string.format(
                " <font family=\"%s\">premium</font>",
                "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
            );
        end;
    end;

    p182.Text = DisplayName;
end;

local function u208(u185, u186, u187, p188) -- Line: 865
    local function _(p189) -- Line: 866
        -- upvalues: u185 (copy), u187 (copy), u186 (copy)
        local v190 = u185;
        local v191;

        if v190 == nil then
            v191 = false;
        else
            v191 = v190:IsA("GuiObject");
        end;

        if v191 then
            u185.Visible = u187.HasVerifiedBadge == true and not p189;
        end;

        local v192 = u186;
        local u193 = u187;
        v192.RichText = true;
        v192.TextTruncate = Enum.TextTruncate.AtEnd;
        local DisplayName = u193.DisplayName;

        if p189 and u193.HasVerifiedBadge == true then
            DisplayName = DisplayName .. " ";
        else
            local success2, result2 = pcall(function() -- Line: 839
                -- upvalues: u193 (copy)
                return u193.HasRobloxSubscription;
            end);

            if success2 then
                success2 = result2 == true;
            end;

            if success2 then
                DisplayName = DisplayName .. string.format(
                    " <font family=\"%s\">premium</font>",
                    "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
                );
            end;
        end;

        v192.Text = DisplayName;
    end;

    local u194 = false;

    local function v207() -- Line: 874
        -- upvalues: u194 (ref), u186 (copy), u187 (copy), u185 (copy)
        if u194 or not u186.Parent then
            return;
        end;

        if u187.HasVerifiedBadge ~= true then
            local v195 = u185;
            local v196;

            if v195 == nil then
                v196 = false;
            else
                v196 = v195:IsA("GuiObject");
            end;

            if v196 then
                u185.Visible = u187.HasVerifiedBadge == true and true;
            end;

            local v197 = u186;
            local u198 = u187;
            v197.RichText = true;
            v197.TextTruncate = Enum.TextTruncate.AtEnd;
            local DisplayName = u198.DisplayName;
            local success2, result2 = pcall(function() -- Line: 839
                -- upvalues: u198 (copy)
                return u198.HasRobloxSubscription;
            end);

            if success2 then
                success2 = result2 == true;
            end;

            if success2 then
                DisplayName = DisplayName .. string.format(
                    " <font family=\"%s\">premium</font>",
                    "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
                );
            end;

            v197.Text = DisplayName;

            return;
        end;

        u194 = true;
        local v199 = u185;
        local v200;

        if v199 == nil then
            v200 = false;
        else
            v200 = v199:IsA("GuiObject");
        end;

        if v200 then
            u185.Visible = u187.HasVerifiedBadge == true and true;
        end;

        local v201 = u186;
        local u202 = u187;
        v201.RichText = true;
        v201.TextTruncate = Enum.TextTruncate.AtEnd;
        local DisplayName = u202.DisplayName;
        local success2, result2 = pcall(function() -- Line: 839
            -- upvalues: u202 (copy)
            return u202.HasRobloxSubscription;
        end);

        if success2 then
            success2 = result2 == true;
        end;

        if success2 then
            DisplayName = DisplayName .. string.format(
                " <font family=\"%s\">premium</font>",
                "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
            );
        end;

        v201.Text = DisplayName;
        task.defer(function() -- Line: 885
            -- upvalues: u186 (ref), u185 (ref), u187 (ref), u194 (ref)
            if u186.Parent and not u186.TextFits then
                local v203 = u185;
                local v204;

                if v203 == nil then
                    v204 = false;
                else
                    v204 = v203:IsA("GuiObject");
                end;

                if v204 then
                    u185.Visible = u187.HasVerifiedBadge == true and false;
                end;

                local v205 = u186;
                local u206 = u187;
                v205.RichText = true;
                v205.TextTruncate = Enum.TextTruncate.AtEnd;
                local DisplayName2 = u206.DisplayName;

                if u206.HasVerifiedBadge == true then
                    DisplayName2 = DisplayName2 .. " ";
                else
                    local success3, result3 = pcall(function() -- Line: 839
                        -- upvalues: u206 (copy)
                        return u206.HasRobloxSubscription;
                    end);

                    if success3 then
                        success3 = result3 == true;
                    end;

                    if success3 then
                        DisplayName2 = DisplayName2 .. string.format(
                            " <font family=\"%s\">premium</font>",
                            "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
                        );
                    end;
                end;

                v205.Text = DisplayName2;
            end;

            u194 = false;
        end);
    end;

    v207();

    if p188 then
        local PropertyChangedSignal = u186:GetPropertyChangedSignal("AbsoluteSize");
        table.insert(p188, PropertyChangedSignal:Connect(v207));
    end;

    return v207;
end;

local function u215(p209, p210) -- Line: 903
    -- upvalues: u68 (copy), AvatarImage (copy)
    local icon = p209.icon;
    local v211;

    if icon == nil then
        v211 = false;
    else
        v211 = icon:IsA("GuiObject");
    end;

    if v211 then
        icon.Visible = false;
    end;

    if not (p210 and p209.nameframe) then
        return;
    end;

    local v212 = u68[p209.uid] and "rbxassetid://113461886527989" or (p210 == "dev" and "rbxassetid://110353950052677" or "rbxassetid://106336800379939");
    local v213 = AvatarImage:Clone();
    v213.Name = "SpecialBadge";
    v213.Image = v212;
    v213.Size = p210 == "dev" and UDim2.fromOffset(31, 31) or UDim2.fromOffset(37, 37);
    v213.Parent = p209.nameframe;
    p209.badge = v213;
    local v214 = p209.nameframe:FindFirstChildOfClass("UIListLayout");

    if v214 then
        v214.Padding = UDim.new(0, 3);
    end;
end;

local function u218(p216) -- Line: 930
    -- upvalues: UDim2_fromOffset_ret (copy), u72 (copy), u105 (copy), LocalPlayer (copy)
    local icon = p216.icon;
    local v217;

    if icon == nil then
        v217 = false;
    else
        v217 = icon:IsA("GuiObject");
    end;

    if not v217 then
        return nil;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "AvatarImage";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Size = UDim2_fromOffset_ret;
    ImageLabel.Position = icon.Position;
    ImageLabel.AnchorPoint = icon.AnchorPoint;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.ZIndex = icon.ZIndex;
    ImageLabel.Image = u72[u105(p216.player).name] or "rbxassetid://125981469994303";
    ImageLabel.Visible = LocalPlayer:GetAttribute("S_HideRanks") ~= true;
    ImageLabel.Parent = icon.Parent;
    icon.ZIndex = icon.ZIndex + 1;

    return ImageLabel;
end;

local function _(p219) -- Line: 953
    -- upvalues: u72 (copy), u105 (copy)
    local avatar = p219.avatar;

    if not avatar then
        return;
    end;

    avatar.Image = u72[u105(p219.player).name] or "rbxassetid://125981469994303";
end;

local function u223(p220) -- Line: 960
    local icon = p220.icon;

    if not (icon and icon:IsA("TextLabel")) then
        return nil;
    end;

    local v221 = p220.avatar or icon;
    local v222 = icon:Clone();
    v222.Name = "FriendIcon";
    v222.Text = "person-fill";
    v222.Visible = false;
    v222.AnchorPoint = v221.AnchorPoint;
    v222.Position = v221.Position + UDim2.fromOffset(v221.Size.X.Offset + 6, 0);
    v222.ZIndex = v221.ZIndex + 1;
    v222.Parent = icon.Parent;

    return v222;
end;

local function _(p224) -- Line: 979
    -- upvalues: u51 (copy), u50 (copy)
    local friendicon = p224.friendicon;

    if not friendicon then
        return;
    end;

    local v225;

    if u51[p224.uid] == true then
        v225 = not u50[p224.uid];
    else
        v225 = false;
    end;

    friendicon.Visible = v225;
end;

local u226 = {};
local u227 = false;
local u228 = nil;

local function _() -- Line: 990
    -- upvalues: u227 (ref), u226 (copy), u44 (copy), u51 (copy), LocalPlayer (copy), u52 (copy), u50 (copy), u228 (ref)
    if u227 then
        return;
    end;

    u227 = true;
    task.spawn(function() -- Line: 994
        -- upvalues: u226 (ref), u44 (ref), u51 (ref), LocalPlayer (ref), u52 (ref), u50 (ref), u228 (ref), u227 (ref)
        while true do
            local table_remove_ret = table.remove(u226, 1);

            if not table_remove_ret then
                break;
            end;

            local UserId = table_remove_ret.UserId;

            if u44[UserId] and u51[UserId] == nil then
                local success2, result2 = pcall(LocalPlayer.IsFriendsWithAsync, LocalPlayer, UserId);

                if success2 then
                    u51[UserId] = result2 == true;
                    u52[UserId] = nil;
                    local v229 = u44[UserId];
                    local v230 = v229 and v229.friendicon;

                    if v230 then
                        local v231;

                        if u51[v229.uid] == true then
                            v231 = not u50[v229.uid];
                        else
                            v231 = false;
                        end;

                        v230.Visible = v231;
                    end;
                else
                    local v232 = (u52[UserId] or 0) + 1;
                    u52[UserId] = v232;
                    local v233 = 2 ^ math.min(v232 - 1, 6) * 0.5;
                    local math_min_ret = math.min(v233, 30);
                    task.delay(math_min_ret, function() -- Line: 1015
                        -- upvalues: u44 (ref), UserId (copy), u51 (ref), u228 (ref), table_remove_ret (copy)
                        if u44[UserId] and u51[UserId] == nil then
                            u228(table_remove_ret);
                        end;
                    end);
                end;
            end;

            task.wait(0.15);
        end;

        u227 = false;
    end);
end;

u228 = function(p234) -- Line: 1030
    -- upvalues: u226 (copy), u227 (ref), u44 (copy), u51 (copy), LocalPlayer (copy), u52 (copy), u50 (copy), u228 (ref)
    if table.find(u226, p234) then
        return;
    end;

    table.insert(u226, p234);

    if u227 then
        return;
    end;

    u227 = true;
    task.spawn(function() -- Line: 994
        -- upvalues: u226 (ref), u44 (ref), u51 (ref), LocalPlayer (ref), u52 (ref), u50 (ref), u228 (ref), u227 (ref)
        while true do
            local table_remove_ret = table.remove(u226, 1);

            if not table_remove_ret then
                break;
            end;

            local UserId = table_remove_ret.UserId;

            if u44[UserId] and u51[UserId] == nil then
                local success2, result2 = pcall(LocalPlayer.IsFriendsWithAsync, LocalPlayer, UserId);

                if success2 then
                    u51[UserId] = result2 == true;
                    u52[UserId] = nil;
                    local v235 = u44[UserId];
                    local v236 = v235 and v235.friendicon;

                    if v236 then
                        local v237;

                        if u51[v235.uid] == true then
                            v237 = not u50[v235.uid];
                        else
                            v237 = false;
                        end;

                        v236.Visible = v237;
                    end;
                else
                    local v238 = (u52[UserId] or 0) + 1;
                    u52[UserId] = v238;
                    local v239 = 2 ^ math.min(v238 - 1, 6) * 0.5;
                    local math_min_ret = math.min(v239, 30);
                    task.delay(math_min_ret, function() -- Line: 1015
                        -- upvalues: u44 (ref), UserId (copy), u51 (ref), u228 (ref), table_remove_ret (copy)
                        if u44[UserId] and u51[UserId] == nil then
                            u228(table_remove_ret);
                        end;
                    end);
                end;
            end;

            task.wait(0.15);
        end;

        u227 = false;
    end);
end;

local function _(p240) -- Line: 1036
    -- upvalues: LocalPlayer (copy), u51 (copy), u228 (ref)
    if p240 == LocalPlayer or u51[p240.UserId] ~= nil then
        return;
    end;

    u228(p240);
end;

local function _(p241, p242) -- Line: 1042
    local v243;

    if p241 == nil then
        v243 = false;
    else
        v243 = p241:IsA("GuiObject");
    end;

    if v243 then
        p241.Visible = p242;
    end;
end;

local function _(p244) -- Line: 1049
    if p244:IsA("GuiButton") then
        return p244;
    end;

    local DismissInputHandler = p244:FindFirstChild("DismissInputHandler", true);

    if DismissInputHandler and DismissInputHandler:IsA("GuiButton") then
        return DismissInputHandler;
    end;

    return p244:FindFirstChildWhichIsA("GuiButton", true);
end;

local function _(p245) -- Line: 1059
    local Text = p245:FindFirstChild("Text", true);

    if Text and Text:IsA("TextLabel") then
        return Text;
    end;

    return p245:FindFirstChildWhichIsA("TextLabel", true);
end;

local function _(p246, p247) -- Line: 1065
    local Text = p246:FindFirstChild("Text", true);

    if not (Text and Text:IsA("TextLabel")) then
        Text = p246:FindFirstChildWhichIsA("TextLabel", true);
    end;

    if Text then
        Text.Text = p247;
    end;
end;

local function _(p248, p249) -- Line: 1070
    local Icon = p248:FindFirstChild("Icon", true);

    if Icon and Icon:IsA("TextLabel") then
        Icon.Text = p249;
    end;
end;

local function u252(p250, p251) -- Line: 1078
    -- upvalues: u50 (copy), u51 (copy), u49 (copy)
    local UserId = p251.UserId;

    if u50[UserId] then
        local Text = p250:FindFirstChild("Text", true);

        if not (Text and Text:IsA("TextLabel")) then
            Text = p250:FindFirstChildWhichIsA("TextLabel", true);
        end;

        if Text then
            Text.Text = "BLOCKED";
        end;

        local Icon = p250:FindFirstChild("Icon", true);

        if Icon and Icon:IsA("TextLabel") then
            Icon.Text = "shield-lock";
        end;
    elseif u51[UserId] == true then
        local Text = p250:FindFirstChild("Text", true);

        if not (Text and Text:IsA("TextLabel")) then
            Text = p250:FindFirstChildWhichIsA("TextLabel", true);
        end;

        if Text then
            Text.Text = "Unfriend";
        end;

        local Icon = p250:FindFirstChild("Icon", true);

        if Icon and Icon:IsA("TextLabel") then
            Icon.Text = "person-circle-slash";
        end;
    elseif u49[UserId] then
        local Text = p250:FindFirstChild("Text", true);

        if not (Text and Text:IsA("TextLabel")) then
            Text = p250:FindFirstChildWhichIsA("TextLabel", true);
        end;

        if Text then
            Text.Text = "Cancel Request";
        end;

        local Icon = p250:FindFirstChild("Icon", true);

        if Icon and Icon:IsA("TextLabel") then
            Icon.Text = "circle-slash";
        end;
    else
        local Text = p250:FindFirstChild("Text", true);

        if not (Text and Text:IsA("TextLabel")) then
            Text = p250:FindFirstChildWhichIsA("TextLabel", true);
        end;

        if Text then
            Text.Text = "Friend request";
        end;

        local Icon = p250:FindFirstChild("Icon", true);

        if Icon and Icon:IsA("TextLabel") then
            Icon.Text = "person-plus";
        end;
    end;
end;

local function _(p253, p254) -- Line: 1100
    -- upvalues: u50 (copy)
    if u50[p254.UserId] then
        local Text = p253:FindFirstChild("Text", true);

        if not (Text and Text:IsA("TextLabel")) then
            Text = p253:FindFirstChildWhichIsA("TextLabel", true);
        end;

        if Text then
            Text.Text = "Unblock";
        end;

        local Icon = p253:FindFirstChild("Icon", true);

        if Icon and Icon:IsA("TextLabel") then
            Icon.Text = "shield-check";
        end;
    else
        local Text = p253:FindFirstChild("Text", true);

        if not (Text and Text:IsA("TextLabel")) then
            Text = p253:FindFirstChildWhichIsA("TextLabel", true);
        end;

        if Text then
            Text.Text = "Block";
        end;

        local Icon = p253:FindFirstChild("Icon", true);

        if Icon and Icon:IsA("TextLabel") then
            Icon.Text = "circle-slash";
        end;
    end;
end;

local function _() -- Line: 1111
    -- upvalues: u48 (ref), u252 (copy), u50 (copy)
    local v255 = u48;

    if not (v255 and v255.instance.Parent) then
        return;
    end;

    if v255.fb then
        u252(v255.fb, v255.player);
    end;

    if v255.bb then
        local bb = v255.bb;

        if u50[v255.player.UserId] then
            local Text = bb:FindFirstChild("Text", true);

            if not (Text and Text:IsA("TextLabel")) then
                Text = bb:FindFirstChildWhichIsA("TextLabel", true);
            end;

            if Text then
                Text.Text = "Unblock";
            end;

            local Icon = bb:FindFirstChild("Icon", true);

            if Icon and Icon:IsA("TextLabel") then
                Icon.Text = "shield-check";
            end;
        else
            local Text = bb:FindFirstChild("Text", true);

            if not (Text and Text:IsA("TextLabel")) then
                Text = bb:FindFirstChildWhichIsA("TextLabel", true);
            end;

            if Text then
                Text.Text = "Block";
            end;

            local Icon = bb:FindFirstChild("Icon", true);

            if Icon and Icon:IsA("TextLabel") then
                Icon.Text = "circle-slash";
            end;
        end;
    end;
end;

local function _(u256, u257) -- Line: 1120
    -- upvalues: StarterGui (copy)
    task.spawn(function() -- Line: 1121
        -- upvalues: StarterGui (ref), u256 (copy), u257 (copy)
        local os_clock_ret = os.clock();

        while not pcall(StarterGui.SetCore, StarterGui, u256, u257) do
            task.wait(0.1);

            if os.clock() - os_clock_ret > 1 then
                return;
            end;
        end;
    end);
end;

local function _(p258, p259) -- Line: 1131
    local AbsolutePosition = p258.AbsolutePosition;
    local AbsoluteSize = p258.AbsoluteSize;
    local v260;

    if p259.X >= AbsolutePosition.X and (p259.X <= AbsolutePosition.X + AbsoluteSize.X and p259.Y >= AbsolutePosition.Y) then
        v260 = p259.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
    else
        v260 = false;
    end;

    return v260;
end;

local function u263(p261) -- Line: 1137
    -- upvalues: u64 (copy), TweenInfo_new_ret (copy)
    local v262;

    if p261 == nil then
        v262 = false;
    else
        v262 = p261:IsA("GuiObject");
    end;

    if not v262 then
        return;
    end;

    local Size = p261.Size;
    p261.Size = UDim2.new(Size.X.Scale, 0, Size.Y.Scale, Size.Y.Offset);
    u64(p261, TweenInfo_new_ret, {
        Size = Size
    });
end;

local function u267(p264, p265) -- Line: 1147
    -- upvalues: u64 (copy), TweenInfo_new_ret2 (copy)
    local v266;

    if p264 == nil then
        v266 = false;
    else
        v266 = p264:IsA("GuiObject");
    end;

    if not v266 then
        if p265 then
            p265();
        end;

        return;
    end;

    local Size = p264.Size;
    u64(p264, TweenInfo_new_ret2, {
        Size = UDim2.new(Size.X.Scale, 0, Size.Y.Scale, Size.Y.Offset)
    }, p265);
end;

local function _(p268, p269) -- Line: 1158
    -- upvalues: u64 (copy), TweenInfo_new_ret (copy)
    local content = p268.content;
    local v270;

    if content == nil then
        v270 = false;
    else
        v270 = content:IsA("GuiObject");
    end;

    if v270 then
        u64(p268.content, TweenInfo_new_ret, {
            BackgroundTransparency = p269 and 0.85 or 1
        });
    end;
end;

local u271 = nil;

local function u351(p272) -- Line: 1168
    -- upvalues: u48 (ref), u271 (ref), PlayerDropdown (copy), LocalPlayer (copy), u105 (copy), u109 (copy), u72 (copy), GuiService (copy), u252 (copy), u50 (copy), u51 (copy), StarterGui (copy), u49 (copy), u228 (ref), u23 (copy), u263 (copy), u64 (copy), TweenInfo_new_ret (copy), UserInputService (copy), Children (copy)
    local player = p272.player;

    if u48 and (u48.player == player and u48.instance.Parent) then
        u271(true);

        return;
    end;

    u271(true);
    local u273 = PlayerDropdown:Clone();
    u273.Name = "ActiveDropdown";
    local InnerFrame = u273:FindFirstChild("InnerFrame", true);

    if not InnerFrame then
        u273:Destroy();

        return;
    end;

    local v274 = {};
    local v275 = player == LocalPlayer;
    local PlayerHeader = InnerFrame:FindFirstChild("PlayerHeader", true);

    if PlayerHeader then
        local AvatarImage2 = PlayerHeader:FindFirstChild("AvatarImage", true);

        if AvatarImage2 and (AvatarImage2:IsA("ImageLabel") or AvatarImage2:IsA("ImageButton")) then
            AvatarImage2.Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=420&h=420"):format(player.UserId);
        end;

        local DisplayName = PlayerHeader:FindFirstChild("DisplayName", true);
        local Emoji = PlayerHeader:FindFirstChild("Emoji", true);

        if DisplayName and DisplayName:IsA("TextLabel") then
            local function _(p276) -- Line: 866
                -- upvalues: Emoji (copy), player (copy), DisplayName (copy)
                local v277 = Emoji;
                local v278;

                if v277 == nil then
                    v278 = false;
                else
                    v278 = v277:IsA("GuiObject");
                end;

                if v278 then
                    Emoji.Visible = player.HasVerifiedBadge == true and not p276;
                end;

                local v279 = DisplayName;
                local u280 = player;
                v279.RichText = true;
                v279.TextTruncate = Enum.TextTruncate.AtEnd;
                local DisplayName2 = u280.DisplayName;

                if p276 and u280.HasVerifiedBadge == true then
                    DisplayName2 = DisplayName2 .. " ";
                else
                    local success2, result2 = pcall(function() -- Line: 839
                        -- upvalues: u280 (copy)
                        return u280.HasRobloxSubscription;
                    end);

                    if success2 then
                        success2 = result2 == true;
                    end;

                    if success2 then
                        DisplayName2 = DisplayName2 .. string.format(
                            " <font family=\"%s\">premium</font>",
                            "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
                        );
                    end;
                end;

                v279.Text = DisplayName2;
            end;

            local u281 = false;
            (function() -- Line: 874
                -- upvalues: u281 (ref), DisplayName (copy), player (copy), Emoji (copy)
                if u281 or not DisplayName.Parent then
                    return;
                end;

                if player.HasVerifiedBadge ~= true then
                    local v282 = Emoji;
                    local v283;

                    if v282 == nil then
                        v283 = false;
                    else
                        v283 = v282:IsA("GuiObject");
                    end;

                    if v283 then
                        Emoji.Visible = player.HasVerifiedBadge == true and true;
                    end;

                    local v284 = DisplayName;
                    local u285 = player;
                    v284.RichText = true;
                    v284.TextTruncate = Enum.TextTruncate.AtEnd;
                    local DisplayName2 = u285.DisplayName;
                    local success2, result2 = pcall(function() -- Line: 839
                        -- upvalues: u285 (copy)
                        return u285.HasRobloxSubscription;
                    end);

                    if success2 then
                        success2 = result2 == true;
                    end;

                    if success2 then
                        DisplayName2 = DisplayName2 .. string.format(
                            " <font family=\"%s\">premium</font>",
                            "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
                        );
                    end;

                    v284.Text = DisplayName2;

                    return;
                end;

                u281 = true;
                local v286 = Emoji;
                local v287;

                if v286 == nil then
                    v287 = false;
                else
                    v287 = v286:IsA("GuiObject");
                end;

                if v287 then
                    Emoji.Visible = player.HasVerifiedBadge == true and true;
                end;

                local v288 = DisplayName;
                local u289 = player;
                v288.RichText = true;
                v288.TextTruncate = Enum.TextTruncate.AtEnd;
                local DisplayName2 = u289.DisplayName;
                local success2, result2 = pcall(function() -- Line: 839
                    -- upvalues: u289 (copy)
                    return u289.HasRobloxSubscription;
                end);

                if success2 then
                    success2 = result2 == true;
                end;

                if success2 then
                    DisplayName2 = DisplayName2 .. string.format(
                        " <font family=\"%s\">premium</font>",
                        "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
                    );
                end;

                v288.Text = DisplayName2;
                task.defer(function() -- Line: 885
                    -- upvalues: DisplayName (ref), Emoji (ref), player (ref), u281 (ref)
                    if DisplayName.Parent and not DisplayName.TextFits then
                        local v290 = Emoji;
                        local v291;

                        if v290 == nil then
                            v291 = false;
                        else
                            v291 = v290:IsA("GuiObject");
                        end;

                        if v291 then
                            Emoji.Visible = player.HasVerifiedBadge == true and false;
                        end;

                        local v292 = DisplayName;
                        local u293 = player;
                        v292.RichText = true;
                        v292.TextTruncate = Enum.TextTruncate.AtEnd;
                        local DisplayName3 = u293.DisplayName;

                        if u293.HasVerifiedBadge == true then
                            DisplayName3 = DisplayName3 .. " ";
                        else
                            local success3, result3 = pcall(function() -- Line: 839
                                -- upvalues: u293 (copy)
                                return u293.HasRobloxSubscription;
                            end);

                            if success3 then
                                success3 = result3 == true;
                            end;

                            if success3 then
                                DisplayName3 = DisplayName3 .. string.format(
                                    " <font family=\"%s\">premium</font>",
                                    "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
                                );
                            end;
                        end;

                        v292.Text = DisplayName3;
                    end;

                    u281 = false;
                end);
            end)();
        else
            local v294;

            if Emoji == nil then
                v294 = false;
            else
                v294 = Emoji:IsA("GuiObject");
            end;

            if v294 then
                Emoji.Visible = player.HasVerifiedBadge == true;
            end;
        end;

        local PlayerName = PlayerHeader:FindFirstChild("PlayerName", true);

        if PlayerName and PlayerName:IsA("TextLabel") then
            PlayerName.Text = "@" .. player.Name;
        end;
    end;

    local FriendButton = InnerFrame:FindFirstChild("FriendButton");
    local InspectButton = InnerFrame:FindFirstChild("InspectButton");
    local BlockButton = InnerFrame:FindFirstChild("BlockButton");
    local v295 = not v275;
    local v296;

    if FriendButton == nil then
        v296 = false;
    else
        v296 = FriendButton:IsA("GuiObject");
    end;

    if v296 then
        FriendButton.Visible = v295;
    end;

    local v297 = not v275;
    local v298;

    if BlockButton == nil then
        v298 = false;
    else
        v298 = BlockButton:IsA("GuiObject");
    end;

    if v298 then
        BlockButton.Visible = v297;
    end;

    local v299;

    if InspectButton == nil then
        v299 = false;
    else
        v299 = InspectButton:IsA("GuiObject");
    end;

    if v299 then
        InspectButton.Visible = true;
    end;

    local Info = InnerFrame:FindFirstChild("Info");

    if Info then
        local realrank = Info:FindFirstChild("realrank", true);
        local rank = Info:FindFirstChild("rank", true);

        if realrank and not (realrank:IsA("TextLabel") or (realrank:IsA("TextButton") or realrank:IsA("TextBox"))) then
            realrank = nil;
        end;

        if rank and not (rank:IsA("ImageLabel") or rank:IsA("ImageButton")) then
            rank = nil;
        end;

        if realrank or rank then
            local function v301() -- Line: 1238
                -- upvalues: u105 (ref), player (copy), realrank (ref), u109 (ref), rank (ref), u72 (ref)
                local v300 = u105(player);

                if realrank then
                    realrank.Text = string.format("%s · %d", v300.name == "Cosmic Threat" and "COSMIC" or v300.name:upper(), v300.elo);
                    u109(realrank, v300.name);
                end;

                if rank then
                    rank.Image = u72[v300.name] or "rbxassetid://125981469994303";
                end;
            end;

            v301();
            local AttributeChangedSignal = player:GetAttributeChangedSignal("RankDatas");
            table.insert(v274, AttributeChangedSignal:Connect(v301));
            local AttributeChangedSignal2 = player:GetAttributeChangedSignal("RankPlacements");
            table.insert(v274, AttributeChangedSignal2:Connect(v301));
            local AttributeChangedSignal3 = workspace:GetAttributeChangedSignal("RankedGods");
            table.insert(v274, AttributeChangedSignal3:Connect(v301));
        end;

        local DeviceIcon = Info:FindFirstChild("DeviceIcon", true);

        if DeviceIcon and DeviceIcon:IsA("ImageLabel") then
            local u302 = {
                console = "rbxassetid://129198507017926",
                mobile = "rbxassetid://133053870869209",
                pc = "rbxassetid://82272812405182"
            };

            local function v303() -- Line: 1268
                -- upvalues: player (copy), DeviceIcon (copy), u302 (copy)
                DeviceIcon.Image = u302[player:GetAttribute("Console") and "console" or (player:GetAttribute("Mobile") and "mobile" or "pc")];
            end;

            DeviceIcon.Image = u302[player:GetAttribute("Console") and "console" or (player:GetAttribute("Mobile") and "mobile" or "pc")];
            local AttributeChangedSignal = player:GetAttributeChangedSignal("Console");
            table.insert(v274, AttributeChangedSignal:Connect(v303));
            local AttributeChangedSignal2 = player:GetAttributeChangedSignal("Mobile");
            table.insert(v274, AttributeChangedSignal2:Connect(v303));
        end;

        local Ping = Info:FindFirstChild("Ping", true);

        if Ping and Ping:IsA("TextLabel") then
            for _, child in ipairs(Ping:GetChildren()) do
                if child:IsA("UIGradient") then
                    child.Enabled = false;
                end;
            end;

            local Color3_fromRGB_ret = Color3.fromRGB(80, 220, 100);
            local Color3_fromRGB_ret2 = Color3.fromRGB(230, 200, 60);
            local Color3_fromRGB_ret3 = Color3.fromRGB(230, 80, 80);
            local Color3_fromRGB_ret4 = Color3.fromRGB(200, 200, 200);

            local function _(p304) -- Line: 1294
                -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy)
                if p304 <= 30 then
                    return Color3_fromRGB_ret;
                end;

                if p304 <= 70 then
                    return Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, (p304 - 30) / 40);
                end;

                if p304 <= 180 then
                    return Color3_fromRGB_ret2:Lerp(Color3_fromRGB_ret3, (p304 - 70) / 110);
                end;

                return Color3_fromRGB_ret3;
            end;

            Ping.RichText = true;

            local function v306() -- Line: 1303
                -- upvalues: player (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Ping (copy), Color3_fromRGB_ret4 (copy)
                local Attribute = player:GetAttribute("Ping");

                if typeof(Attribute) ~= "number" then
                    Ping.Text = "— ms";
                    Ping.TextColor3 = Color3_fromRGB_ret4;

                    return;
                end;

                local math_ceil_ret = math.ceil(Attribute);
                local v305;

                if math_ceil_ret <= 30 then
                    v305 = Color3_fromRGB_ret;
                elseif math_ceil_ret <= 70 then
                    v305 = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, (math_ceil_ret - 30) / 40);
                elseif math_ceil_ret <= 180 then
                    v305 = Color3_fromRGB_ret2:Lerp(Color3_fromRGB_ret3, (math_ceil_ret - 70) / 110);
                else
                    v305 = Color3_fromRGB_ret3;
                end;

                Ping.Text = string.format("<font color=\"rgb(%d,%d,%d)\">%d ms</font>", math.floor(v305.R * 255 + 0.5), math.floor(v305.G * 255 + 0.5), math.floor(v305.B * 255 + 0.5), math_ceil_ret);
                Ping.TextColor3 = v305;
            end;

            v306();
            local AttributeChangedSignal = player:GetAttributeChangedSignal("Ping");
            table.insert(v274, AttributeChangedSignal:Connect(v306));
        end;
    end;

    if InspectButton then
        local v307;

        if InspectButton:IsA("GuiButton") then
            v307 = InspectButton;
        else
            v307 = InspectButton:FindFirstChild("DismissInputHandler", true);

            if not (v307 and v307:IsA("GuiButton")) then
                v307 = InspectButton:FindFirstChildWhichIsA("GuiButton", true);
            end;
        end;

        if v307 then
            table.insert(v274, v307.Activated:Connect(function() -- Line: 1331
                -- upvalues: GuiService (ref), player (copy), u271 (ref)
                local shared_sfx = shared.sfx;

                if shared_sfx then
                    shared_sfx({
                        SoundId = "rbxassetid://17582213219",
                        Volume = 0.15,
                        Parent = workspace
                    }):Play();
                end;

                pcall(GuiService.InspectPlayerFromUserId, GuiService, player.UserId);
                u271(true);
            end));
        end;
    end;

    if FriendButton and not v275 then
        u252(FriendButton, player);
        local CurrentButtonContainer = FriendButton:FindFirstChild("CurrentButtonContainer");
        local v308 = CurrentButtonContainer and CurrentButtonContainer:FindFirstChild("DropDownButton") or nil;

        if v308 and v308:IsA("GuiButton") then
            table.insert(v274, v308.Activated:Connect(function() -- Line: 1347
                -- upvalues: player (copy), u50 (ref), u51 (ref), StarterGui (ref), u49 (ref), LocalPlayer (ref), u228 (ref), u271 (ref), u252 (ref), FriendButton (copy)
                local UserId = player.UserId;

                if u50[UserId] then
                    return;
                end;

                local shared_sfx = shared.sfx;

                if shared_sfx then
                    shared_sfx({
                        SoundId = "rbxassetid://17582213219",
                        Volume = 0.15,
                        Parent = workspace
                    }):Play();
                end;

                if u51[UserId] == true then
                    local u309 = player;
                    local u310 = "PromptUnfriend";
                    task.spawn(function() -- Line: 1121
                        -- upvalues: StarterGui (ref), u310 (copy), u309 (copy)
                        local os_clock_ret = os.clock();

                        while not pcall(StarterGui.SetCore, StarterGui, u310, u309) do
                            task.wait(0.1);

                            if os.clock() - os_clock_ret > 1 then
                                return;
                            end;
                        end;
                    end);
                    u49[UserId] = nil;
                    u51[UserId] = nil;
                    local v311 = player;

                    if v311 ~= LocalPlayer and u51[v311.UserId] == nil then
                        u228(v311);
                    end;

                    u271(true);

                    return;
                end;

                if u49[UserId] then
                    u49[UserId] = nil;
                    u51[UserId] = nil;
                    local v312 = player;

                    if v312 ~= LocalPlayer and u51[v312.UserId] == nil then
                        u228(v312);
                    end;

                    u252(FriendButton, player);

                    return;
                end;

                local u313 = player;
                local u314 = "PromptSendFriendRequest";
                task.spawn(function() -- Line: 1121
                    -- upvalues: StarterGui (ref), u314 (copy), u313 (copy)
                    local os_clock_ret = os.clock();

                    while not pcall(StarterGui.SetCore, StarterGui, u314, u313) do
                        task.wait(0.1);

                        if os.clock() - os_clock_ret > 1 then
                            return;
                        end;
                    end;
                end);
                u49[UserId] = true;
                u51[UserId] = nil;
                local v315 = player;

                if v315 ~= LocalPlayer and u51[v315.UserId] == nil then
                    u228(v315);
                end;

                u252(FriendButton, player);
            end));
        end;
    end;

    if BlockButton and not v275 then
        if u50[player.UserId] then
            local Text = BlockButton:FindFirstChild("Text", true);

            if not (Text and Text:IsA("TextLabel")) then
                Text = BlockButton:FindFirstChildWhichIsA("TextLabel", true);
            end;

            if Text then
                Text.Text = "Unblock";
            end;

            local Icon = BlockButton:FindFirstChild("Icon", true);

            if Icon and Icon:IsA("TextLabel") then
                Icon.Text = "shield-check";
            end;
        else
            local Text = BlockButton:FindFirstChild("Text", true);

            if not (Text and Text:IsA("TextLabel")) then
                Text = BlockButton:FindFirstChildWhichIsA("TextLabel", true);
            end;

            if Text then
                Text.Text = "Block";
            end;

            local Icon = BlockButton:FindFirstChild("Icon", true);

            if Icon and Icon:IsA("TextLabel") then
                Icon.Text = "circle-slash";
            end;
        end;

        local v316;

        if BlockButton:IsA("GuiButton") then
            v316 = BlockButton;
        else
            v316 = BlockButton:FindFirstChild("DismissInputHandler", true);

            if not (v316 and v316:IsA("GuiButton")) then
                v316 = BlockButton:FindFirstChildWhichIsA("GuiButton", true);
            end;
        end;

        if v316 then
            table.insert(v274, v316.Activated:Connect(function() -- Line: 1383
                -- upvalues: u50 (ref), player (copy), StarterGui (ref), u271 (ref)
                local shared_sfx = shared.sfx;

                if shared_sfx then
                    shared_sfx({
                        SoundId = "rbxassetid://17582213219",
                        Volume = 0.15,
                        Parent = workspace
                    }):Play();
                end;

                local u317 = u50[player.UserId] and "PromptUnblockPlayer" or "PromptBlockPlayer";
                local u318 = player;
                task.spawn(function() -- Line: 1121
                    -- upvalues: StarterGui (ref), u317 (copy), u318 (copy)
                    local os_clock_ret = os.clock();

                    while not pcall(StarterGui.SetCore, StarterGui, u317, u318) do
                        task.wait(0.1);

                        if os.clock() - os_clock_ret > 1 then
                            return;
                        end;
                    end;
                end);
                u271(true);
            end));
        end;
    end;

    if BlockButton and ((LocalPlayer.UserId == 3350014406 and true or workspace:GetAttribute("VIPServer") == LocalPlayer.UserId) and (not v275 and player.UserId ~= 3350014406)) then
        local u319 = BlockButton:Clone();
        u319.Name = "BanButton";
        u319.LayoutOrder = BlockButton.LayoutOrder + 1;
        u319.Visible = true;
        local Text = u319:FindFirstChild("Text", true);

        if not (Text and Text:IsA("TextLabel")) then
            Text = u319:FindFirstChildWhichIsA("TextLabel", true);
        end;

        if Text then
            Text.Text = "Ban";
        end;

        local Icon = u319:FindFirstChild("Icon", true);

        if Icon and Icon:IsA("TextLabel") then
            Icon.Text = "person-circle-slash";
        end;

        u319.Parent = InnerFrame;
        local v320;

        if u273 == nil then
            v320 = false;
        else
            v320 = u273:IsA("GuiObject");
        end;

        if v320 then
            local Size = u273.Size;
            local UDim2_fromOffset = UDim2.fromOffset;
            local v321;

            if u319 == nil then
                v321 = false;
            else
                v321 = u319:IsA("GuiObject");
            end;

            u273.Size = Size + UDim2_fromOffset(0, v321 and (u319.Size.Y.Offset or 56) or 56);
        end;

        local Text2 = u319:FindFirstChild("Text", true);

        if not (Text2 and Text2:IsA("TextLabel")) then
            Text2 = u319:FindFirstChildWhichIsA("TextLabel", true);
        end;

        local u322;

        if Text2 then
            u322 = Text2.TextColor3;
        else
            u322 = Text2;
        end;

        local u323 = false;
        local v324;

        if u319:IsA("GuiButton") then
            v324 = u319;
        else
            v324 = u319:FindFirstChild("DismissInputHandler", true);

            if not (v324 and v324:IsA("GuiButton")) then
                v324 = u319:FindFirstChildWhichIsA("GuiButton", true);
            end;
        end;

        if v324 then
            table.insert(v274, v324.Activated:Connect(function() -- Line: 1413
                -- upvalues: u323 (ref), u319 (copy), Text2 (copy), u322 (copy), LocalPlayer (ref), player (copy), u271 (ref)
                local shared_sfx = shared.sfx;

                if shared_sfx then
                    shared_sfx({
                        SoundId = "rbxassetid://17582213219",
                        Volume = 0.15,
                        Parent = workspace
                    }):Play();
                end;

                if u323 then
                    local Character = LocalPlayer.Character;

                    if Character then
                        Character = Character:FindFirstChild("Communicate");
                    end;

                    if Character then
                        Character:FireServer({
                            Goal = "VIP Ban",
                            Target = player.UserId
                        });
                    end;

                    u271(true);

                    return;
                end;

                u323 = true;
                local v325 = u319;
                local Text3 = v325:FindFirstChild("Text", true);

                if not (Text3 and Text3:IsA("TextLabel")) then
                    Text3 = v325:FindFirstChildWhichIsA("TextLabel", true);
                end;

                if Text3 then
                    Text3.Text = "Sure?";
                end;

                if Text2 then
                    Text2.TextColor3 = Color3.fromRGB(255, 90, 90);
                end;

                task.delay(3, function() -- Line: 1421
                    -- upvalues: u323 (ref), u319 (ref), Text2 (ref), u322 (ref)
                    if u323 and u319.Parent then
                        u323 = false;
                        local v326 = u319;
                        local Text4 = v326:FindFirstChild("Text", true);

                        if not (Text4 and Text4:IsA("TextLabel")) then
                            Text4 = v326:FindFirstChildWhichIsA("TextLabel", true);
                        end;

                        if Text4 then
                            Text4.Text = "Ban";
                        end;

                        if Text2 then
                            Text2.TextColor3 = u322;
                        end;
                    end;
                end);
            end));
        end;
    end;

    u273.Parent = u23;
    local v327;

    if u273 == nil then
        v327 = false;
    else
        v327 = u273:IsA("GuiObject");
    end;

    if v327 then
        u273.ZIndex = 50;
    end;

    local content = p272.content;
    local v328;

    if content == nil then
        v328 = false;
    else
        v328 = content:IsA("GuiObject");
    end;

    local u329 = v328 and p272.content or p272.row;
    local v330;

    if u273 == nil then
        v330 = false;
    else
        v330 = u273:IsA("GuiObject");
    end;

    local u331;

    if v330 then
        u331 = u273.Position or nil;
    else
        u331 = nil;
    end;

    local function v334() -- Line: 1453
        -- upvalues: u331 (copy), u273 (copy), u23 (ref), u329 (copy)
        if u331 and u273.Parent then
            local v332 = u23;
            local v333;

            if v332 == nil then
                v333 = false;
            else
                v333 = v332:IsA("GuiObject");
            end;

            if v333 then
                u273.Position = UDim2.new(u331.X.Scale, u331.X.Offset, 0, u329.AbsolutePosition.Y - u23.AbsolutePosition.Y);
            end;
        end;
    end;

    task.defer(function() -- Line: 1458
        -- upvalues: u273 (copy), u331 (copy), u23 (ref), u329 (copy), u263 (ref)
        if u273.Parent then
            local v335 = u273;
            local v336;

            if v335 == nil then
                v336 = false;
            else
                v336 = v335:IsA("GuiObject");
            end;

            if v336 then
                if u331 and u273.Parent then
                    local v337 = u23;
                    local v338;

                    if v337 == nil then
                        v338 = false;
                    else
                        v338 = v337:IsA("GuiObject");
                    end;

                    if v338 then
                        u273.Position = UDim2.new(u331.X.Scale, u331.X.Offset, 0, u329.AbsolutePosition.Y - u23.AbsolutePosition.Y);
                    end;
                end;

                u263(u273);
            end;
        end;
    end);
    local v339;

    if u329 == nil then
        v339 = false;
    else
        v339 = u329:IsA("GuiObject");
    end;

    if v339 then
        local PropertyChangedSignal = u329:GetPropertyChangedSignal("AbsolutePosition");
        table.insert(v274, PropertyChangedSignal:Connect(v334));
    end;

    local content2 = p272.content;
    local v340;

    if content2 == nil then
        v340 = false;
    else
        v340 = content2:IsA("GuiObject");
    end;

    if v340 then
        u64(p272.content, TweenInfo_new_ret, {
            BackgroundTransparency = 0.85
        });
    end;

    table.insert(v274, UserInputService.InputBegan:Connect(function(p341, p342) -- Line: 1472
        -- upvalues: u271 (ref), u273 (copy), Children (ref)
        local KeyCode = p341.KeyCode;

        if KeyCode == Enum.KeyCode.Escape or KeyCode == Enum.KeyCode.ButtonB then
            if not p342 then
                u271(true);
            end;

            return;
        end;

        local UserInputType = p341.UserInputType;

        if UserInputType ~= Enum.UserInputType.MouseButton1 and UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        if u273.Parent then
            local v343 = u273;
            local v344;

            if v343 == nil then
                v344 = false;
            else
                v344 = v343:IsA("GuiObject");
            end;

            if v344 then
                local Position = p341.Position;
                local v345 = Children;
                local v346;

                if v345 == nil then
                    v346 = false;
                else
                    v346 = v345:IsA("GuiObject");
                end;

                if v346 then
                    local v347 = Children;
                    local AbsolutePosition = v347.AbsolutePosition;
                    local AbsoluteSize = v347.AbsoluteSize;
                    local v348;

                    if Position.X >= AbsolutePosition.X and (Position.X <= AbsolutePosition.X + AbsoluteSize.X and Position.Y >= AbsolutePosition.Y) then
                        v348 = Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
                    else
                        v348 = false;
                    end;

                    if v348 then
                        return;
                    end;
                end;

                local v349 = u273;
                local AbsolutePosition = v349.AbsolutePosition;
                local AbsoluteSize = v349.AbsoluteSize;
                local v350;

                if Position.X >= AbsolutePosition.X and (Position.X <= AbsolutePosition.X + AbsoluteSize.X and Position.Y >= AbsolutePosition.Y) then
                    v350 = Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
                else
                    v350 = false;
                end;

                if v350 then
                    return;
                end;

                u271(true);
            end;
        end;
    end));
    u48 = {
        instance = u273,
        player = player,
        conns = v274,
        fb = FriendButton,
        bb = BlockButton
    };
end;

u271 = function(p352) -- Line: 1509
    -- upvalues: u48 (ref), u44 (copy), u64 (copy), TweenInfo_new_ret (copy), u267 (copy)
    local v353 = u48;

    if not v353 then
        return;
    end;

    u48 = nil;
    local conns = v353.conns;

    for _, v in ipairs(conns) do
        v:Disconnect();
    end;

    table.clear(conns);
    local v354 = u44[v353.player.UserId];

    if v354 then
        local content = v354.content;
        local v355;

        if content == nil then
            v355 = false;
        else
            v355 = content:IsA("GuiObject");
        end;

        if v355 then
            u64(v354.content, TweenInfo_new_ret, {
                BackgroundTransparency = 1
            });
        end;
    end;

    local instance = v353.instance;
    local u356 = false;

    local function v357() -- Line: 1524
        -- upvalues: u356 (ref), instance (copy)
        if u356 then
            return;
        end;

        u356 = true;
        instance:Destroy();
    end;

    local v358;

    if p352 then
        local v359;

        if instance == nil then
            v359 = false;
        else
            v359 = instance:IsA("GuiObject");
        end;

        if v359 then
            u267(instance, v357);
            task.delay(0.225, v357);
        else
            if instance == nil then
                v358 = false;
            else
                v358 = instance:IsA("GuiObject");
            end;

            if v358 then
                instance.Visible = false;
            end;

            if not u356 then
                u356 = true;
                instance:Destroy();
            end;
        end;
    else
        if instance == nil then
            v358 = false;
        else
            v358 = instance:IsA("GuiObject");
        end;

        if v358 then
            instance.Visible = false;
        end;

        if not u356 then
            u356 = true;
            instance:Destroy();
        end;
    end;
end;

local function v387(u360) -- Line: 1542
    -- upvalues: u44 (copy), PlayerEntry (copy), u9 (copy), u66 (copy), u67 (copy), u215 (copy), u218 (copy), u223 (copy), u46 (copy), TeamList (copy), Teams (copy), u20 (copy), u208 (copy), u51 (copy), u50 (copy), LocalPlayer (copy), u228 (ref), u177 (copy), u351 (copy), u164 (copy), u149 (ref), u138 (ref), u161 (copy), u72 (copy), u105 (copy)
    local UserId = u360.UserId;

    if u44[UserId] then
        return;
    end;

    local u361 = PlayerEntry:Clone();
    u361.Name = "PlayerEntry_" .. UserId;
    local PlayerEntryContentFrame2 = u361:FindFirstChild("PlayerEntryContentFrame");

    if not PlayerEntryContentFrame2 then
        if u361 then
            PlayerEntryContentFrame2 = u361:FindFirstChild("PlayerEntryContentFrame", true) or nil;
        else
            PlayerEntryContentFrame2 = nil;
        end;
    end;

    local v362 = PlayerEntryContentFrame2 and PlayerEntryContentFrame2:FindFirstChild("OverlayFrame");

    if not v362 then
        if u361 then
            v362 = u361:FindFirstChild("OverlayFrame", true) or nil;
        else
            v362 = nil;
        end;
    end;

    local v363 = v362 and v362:FindFirstChild("NameFrame");

    if not v363 then
        if u361 then
            v363 = u361:FindFirstChild("NameFrame", true) or nil;
        else
            v363 = nil;
        end;
    end;

    local v364 = v363 or u361;
    local u365 = {
        kills = 0,
        player = u360,
        uid = UserId,
        row = u361,
        content = PlayerEntryContentFrame2,
        overlay = v362,
        nameframe = v363
    };
    local v366;

    if v364 then
        v366 = v364:FindFirstChild("PlayerIcon", true) or nil;
    else
        v366 = nil;
    end;

    u365.icon = v366;
    u365.namelabel = u9(v364, "PlayerName");
    u365.emoji = v364 and v364:FindFirstChild("Emoji", true) or nil;
    u365.statcells = {};
    u365.statconns = {};
    u365.lsconns = {};
    u365.conns = {};
    local v367 = u66[u360.UserId] and "dev" or (u67[u360.UserId] and "tester" or nil);
    u215(u365, v367);

    if not v367 then
        u365.avatar = u218(u365);
    end;

    u365.friendicon = u223(u365);
    local v368;

    if u361 == nil then
        v368 = false;
    else
        v368 = u361:IsA("GuiObject");
    end;

    if v368 then
        u361.Active = true;
    end;

    u44[UserId] = u365;
    local Team = u360.Team;
    local v369 = Team and Team.Name or "Neutral";
    local v370 = u46[v369];

    if not (v370 and v370.Parent) then
        v370 = TeamList:Clone();
        v370.Name = "TeamList_" .. v369;
        local v371;

        if v370 == nil then
            v371 = false;
        else
            v371 = v370:IsA("GuiObject");
        end;

        if v371 then
            local Team2 = u360.Team;
            local v372;

            if Team2 then
                v372 = 1;

                for i, v in ipairs(Teams:GetTeams()) do
                    if v == Team2 then
                        v372 = i;
                        break;
                    end;
                end;
            else
                v372 = 999;
            end;

            v370.LayoutOrder = v372;
        end;

        v370.Parent = u20;
        u46[v369] = v370;
    end;

    u361.Parent = v370;
    local u373 = nil;

    if u365.namelabel then
        u373 = u208(u365.emoji, u365.namelabel, u360, u365.conns);
    else
        local emoji = u365.emoji;
        local v374;

        if emoji == nil then
            v374 = false;
        else
            v374 = emoji:IsA("GuiObject");
        end;

        if v374 then
            u365.emoji.Visible = u360.HasVerifiedBadge == true;
        end;
    end;

    local friendicon = u365.friendicon;

    if friendicon then
        local v375;

        if u51[u365.uid] == true then
            v375 = not u50[u365.uid];
        else
            v375 = false;
        end;

        friendicon.Visible = v375;
    end;

    if u360 ~= LocalPlayer and u51[u360.UserId] == nil then
        u228(u360);
    end;

    local leaderstats = u360:FindFirstChild("leaderstats");

    if leaderstats then
        u177(u365, leaderstats);
    end;

    local function v376() -- Line: 1603
        -- upvalues: u351 (ref), u365 (copy)
        local shared_sfx = shared.sfx;

        if shared_sfx then
            shared_sfx({
                SoundId = "rbxassetid://17582213219",
                Volume = 0.15,
                Parent = workspace
            }):Play();
        end;

        u351(u365);
    end;

    if PlayerEntryContentFrame2 and PlayerEntryContentFrame2:IsA("GuiButton") then
        table.insert(u365.conns, PlayerEntryContentFrame2.Activated:Connect(v376));
    else
        local v377;

        if u361 == nil then
            v377 = false;
        else
            v377 = u361:IsA("GuiObject");
        end;

        if v377 then
            local TextButton = Instance.new("TextButton");
            TextButton.Size = UDim2.fromScale(1, 1);
            TextButton.BackgroundTransparency = 1;
            TextButton.Text = "";
            TextButton.Parent = u361;
            table.insert(u365.conns, TextButton.Activated:Connect(v376));
        end;
    end;

    table.insert(u365.conns, u360.ChildAdded:Connect(function(p378) -- Line: 1622
        -- upvalues: u177 (ref), u365 (copy)
        if p378.Name == "leaderstats" and p378:IsA("Folder") then
            u177(u365, p378);
        end;
    end));
    table.insert(u365.conns, u360.ChildRemoved:Connect(function(p379) -- Line: 1628
        -- upvalues: u365 (copy), u164 (ref), u149 (ref), u138 (ref)
        if p379.Name == "leaderstats" then
            local lsconns = u365.lsconns;

            for _, v in ipairs(lsconns) do
                v:Disconnect();
            end;

            table.clear(lsconns);
            u164(u365);
            u149();
            u138();
        end;
    end));
    local conns = u365.conns;
    local PropertyChangedSignal = u360:GetPropertyChangedSignal("DisplayName");
    table.insert(conns, PropertyChangedSignal:Connect(function() -- Line: 1637
        -- upvalues: u373 (ref), u138 (ref)
        if u373 then
            u373();
        end;

        u138();
    end));
    local conns2 = u365.conns;
    local PropertyChangedSignal2 = u360:GetPropertyChangedSignal("Team");
    table.insert(conns2, PropertyChangedSignal2:Connect(function() -- Line: 1644
        -- upvalues: u360 (copy), u46 (ref), TeamList (ref), Teams (ref), u20 (ref), u361 (copy), u161 (ref), u138 (ref)
        local v380 = u360;
        local Team2 = v380.Team;
        local v381 = Team2 and Team2.Name or "Neutral";
        local v382 = u46[v381];

        if not (v382 and v382.Parent) then
            v382 = TeamList:Clone();
            v382.Name = "TeamList_" .. v381;
            local v383;

            if v382 == nil then
                v383 = false;
            else
                v383 = v382:IsA("GuiObject");
            end;

            if v383 then
                local Team3 = v380.Team;
                local v384;

                if Team3 then
                    v384 = 1;

                    for i, v in ipairs(Teams:GetTeams()) do
                        if v == Team3 then
                            v384 = i;
                            break;
                        end;
                    end;
                else
                    v384 = 999;
                end;

                v382.LayoutOrder = v384;
            end;

            v382.Parent = u20;
            u46[v381] = v382;
        end;

        if u361.Parent ~= v382 then
            u361.Parent = v382;
            u161();
        end;

        u138();
    end));

    local function v386() -- Line: 1653
        -- upvalues: u365 (copy), u72 (ref), u105 (ref)
        local v385 = u365;
        local avatar = v385.avatar;

        if not avatar then
            return;
        end;

        avatar.Image = u72[u105(v385.player).name] or u72.Unranked;
    end;

    local conns3 = u365.conns;
    local AttributeChangedSignal = u360:GetAttributeChangedSignal("RankDatas");
    table.insert(conns3, AttributeChangedSignal:Connect(v386));
    local conns4 = u365.conns;
    local AttributeChangedSignal2 = u360:GetAttributeChangedSignal("RankPlacements");
    table.insert(conns4, AttributeChangedSignal2:Connect(v386));
    local conns5 = u365.conns;
    local AttributeChangedSignal3 = workspace:GetAttributeChangedSignal("RankedGods");
    table.insert(conns5, AttributeChangedSignal3:Connect(v386));
    u138();
end;

local function v390(p388) -- Line: 1665
    -- upvalues: u44 (copy), u48 (ref), u271 (ref), u53 (copy), u51 (copy), u52 (copy), u49 (copy), u161 (copy), u149 (ref), u138 (ref)
    local UserId = p388.UserId;
    local v389 = u44[UserId];

    if not v389 then
        return;
    end;

    if u48 and u48.player == p388 then
        u271(true);
    end;

    local conns = v389.conns;

    for _, v in ipairs(conns) do
        v:Disconnect();
    end;

    table.clear(conns);
    local lsconns = v389.lsconns;

    for _, v in ipairs(lsconns) do
        v:Disconnect();
    end;

    table.clear(lsconns);
    local statconns = v389.statconns;

    for _, v in ipairs(statconns) do
        v:Disconnect();
    end;

    table.clear(statconns);
    u44[UserId] = nil;
    u53[UserId] = nil;
    u51[UserId] = nil;
    u52[UserId] = nil;
    u49[UserId] = nil;
    v389.row:Destroy();
    u161();
    u149();
    u138();
end;

local u391 = nil;

local function _(p392) -- Line: 1695
    -- upvalues: u18 (copy)
    if u18:IsA("GuiObject") then
        u18.Visible = p392;

        return;
    end;

    u18.Enabled = p392;
end;

local function u396(p393) -- Line: 1704
    -- upvalues: u47 (ref), u19 (copy), u25 (copy), u18 (copy), u64 (copy), TweenInfo_new_ret (copy), TweenInfo_new_ret2 (copy), u271 (ref), u391 (ref)
    u47 = p393;
    local v394 = u19;
    local v395;

    if v394 == nil then
        v395 = false;
    else
        v395 = v394:IsA("GuiObject");
    end;

    if v395 and u25 then
        if p393 then
            if u18:IsA("GuiObject") then
                u18.Visible = true;
            else
                u18.Enabled = true;
            end;

            u64(u19, TweenInfo_new_ret, {
                Position = u25
            });
        else
            u64(u19, TweenInfo_new_ret2, {
                Position = UDim2.new(u25.X.Scale, u25.X.Offset + u19.AbsoluteSize.X + 32, u25.Y.Scale, u25.Y.Offset)
            }, function() -- Line: 1720
                -- upvalues: u47 (ref), u271 (ref)
                if not u47 then
                    u271(false);
                end;
            end);
        end;
    else
        if u18:IsA("GuiObject") then
            u18.Visible = p393;
        else
            u18.Enabled = p393;
        end;

        if not p393 then
            u271(true);
        end;
    end;

    if u391 then
        u391();
    end;
end;

if v22 and v22:IsA("GuiButton") then
    v22.Activated:Connect(function() -- Line: 1741
        -- upvalues: u396 (copy)
        local shared_sfx = shared.sfx;

        if shared_sfx then
            shared_sfx({
                SoundId = "rbxassetid://17582213219",
                Volume = 0.15,
                Parent = workspace
            }):Play();
        end;

        u396(false);
    end);
end;

UserInputService.InputBegan:Connect(function(p397, p398) -- Line: 1748
    -- upvalues: u396 (copy), u47 (ref)
    if not p398 and p397.KeyCode == Enum.KeyCode.Tab then
        u396(not u47);
    end;
end);
local TextButton = Instance.new("TextButton");
TextButton.Name = "ShowListButton";
TextButton.Size = UDim2.fromOffset(48, 48);
TextButton.Position = UDim2.new(1, -56, 0, 8);
TextButton.AnchorPoint = Vector2.new(0, 0);
TextButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20);
TextButton.BackgroundTransparency = 0.3;
TextButton.TextColor3 = Color3.fromRGB(255, 255, 255);
TextButton.Font = Enum.Font.GothamBold;
TextButton.TextSize = 22;
TextButton.Text = "≡";
TextButton.AutoButtonColor = true;
TextButton.Visible = false;
TextButton.Parent = ScreenGui;
local UICorner = Instance.new("UICorner");
UICorner.CornerRadius = UDim.new(0, 10);
UICorner.Parent = TextButton;
TextButton.Activated:Connect(function() -- Line: 1775
    -- upvalues: u47 (ref), u19 (copy), u25 (copy), u18 (copy), u64 (copy), TweenInfo_new_ret (copy), u391 (ref)
    local shared_sfx = shared.sfx;

    if shared_sfx then
        shared_sfx({
            SoundId = "rbxassetid://17582213219",
            Volume = 0.15,
            Parent = workspace
        }):Play();
    end;

    u47 = true;
    local v399 = u19;
    local v400;

    if v399 == nil then
        v400 = false;
    else
        v400 = v399:IsA("GuiObject");
    end;

    if v400 and u25 then
        if u18:IsA("GuiObject") then
            u18.Visible = true;
        else
            u18.Enabled = true;
        end;

        u64(u19, TweenInfo_new_ret, {
            Position = u25
        });
    elseif u18:IsA("GuiObject") then
        u18.Visible = true;
    else
        u18.Enabled = true;
    end;

    if u391 then
        u391();
    end;
end);

u391 = function() -- Line: 1780
    -- upvalues: TextButton (copy), u47 (ref), UserInputService (copy)
    TextButton.Visible = not u47 and UserInputService.PreferredInput ~= Enum.PreferredInput.KeyboardAndMouse;
end;

UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(u391);
u391();

local function _(p401) -- Line: 1809
    if typeof(p401) == "Instance" and p401:IsA("Player") then
        return p401.UserId;
    end;

    if typeof(p401) == "number" then
        return p401;
    end;

    return nil;
end;

local function _(p402) -- Line: 1819
    -- upvalues: u44 (copy), u51 (copy), u50 (copy)
    local v403 = u44[p402];

    if v403 then
        local friendicon = v403.friendicon;

        if not friendicon then
            return;
        end;

        local v404;

        if u51[v403.uid] == true then
            v404 = not u50[v403.uid];
        else
            v404 = false;
        end;

        friendicon.Visible = v404;
    end;
end;

task.spawn(function() -- Line: 1827
    -- upvalues: StarterGui (copy), u50 (copy), u44 (copy), u51 (copy), u48 (ref), u252 (copy)
    local os_clock_ret = os.clock();
    local v405;

    while true do
        local v406;
        v406, v405 = pcall(StarterGui.GetCore, StarterGui, "GetBlockedUserIds");

        if v406 and typeof(v405) == "table" then
            break;
        end;

        task.wait(0.2);

        if os.clock() - os_clock_ret > 3 then
            return;
        end;
    end;

    for _, v in ipairs(v405) do
        if typeof(v) == "number" then
            u50[v] = true;
            local v407 = u44[v];

            if v407 then
                local friendicon = v407.friendicon;

                if friendicon then
                    local v408;

                    if u51[v407.uid] == true then
                        v408 = not u50[v407.uid];
                    else
                        v408 = false;
                    end;

                    friendicon.Visible = v408;
                end;
            end;
        end;
    end;

    local v409 = u48;

    if v409 then
        if not v409.instance.Parent then
            return;
        end;

        if v409.fb then
            u252(v409.fb, v409.player);
        end;

        if v409.bb then
            local bb = v409.bb;

            if u50[v409.player.UserId] then
                local Text = bb:FindFirstChild("Text", true);

                if not (Text and Text:IsA("TextLabel")) then
                    Text = bb:FindFirstChildWhichIsA("TextLabel", true);
                end;

                if Text then
                    Text.Text = "Unblock";
                end;

                local Icon = bb:FindFirstChild("Icon", true);

                if Icon and Icon:IsA("TextLabel") then
                    Icon.Text = "shield-check";
                end;
            else
                local Text = bb:FindFirstChild("Text", true);

                if not (Text and Text:IsA("TextLabel")) then
                    Text = bb:FindFirstChildWhichIsA("TextLabel", true);
                end;

                if Text then
                    Text.Text = "Block";
                end;

                local Icon = bb:FindFirstChild("Icon", true);

                if Icon and Icon:IsA("TextLabel") then
                    Icon.Text = "circle-slash";
                end;
            end;
        end;
    end;
end);

local function u413(p410) -- Line: 1789
    -- upvalues: StarterGui (copy)
    local os_clock_ret = os.clock();
    local v411;

    while true do
        local v412;
        v412, v411 = pcall(StarterGui.GetCore, StarterGui, p410);

        if v412 and v411 then
            break;
        end;

        task.wait(0.1);

        if os.clock() - os_clock_ret > 2 then
            return nil;
        end;
    end;

    if typeof(v411) == "RBXScriptSignal" then
        return v411;
    end;

    local Event = v411.Event;

    if typeof(Event) == "RBXScriptSignal" then
        return Event;
    end;

    return nil;
end;

for i, v in pairs({
    PlayerBlockedEvent = function(p414) -- Line: 1851, Name: PlayerBlockedEvent
        -- upvalues: u50 (copy), u51 (copy), u49 (copy)
        u50[p414] = true;
        u51[p414] = false;
        u49[p414] = nil;
    end,

    PlayerUnblockedEvent = function(p415) -- Line: 1857, Name: PlayerUnblockedEvent
        -- upvalues: u50 (copy)
        u50[p415] = nil;
    end,

    PlayerFriendedEvent = function(p416) -- Line: 1861, Name: PlayerFriendedEvent
        -- upvalues: u51 (copy), u49 (copy)
        u51[p416] = true;
        u49[p416] = nil;
    end,

    PlayerUnfriendedEvent = function(p417) -- Line: 1866, Name: PlayerUnfriendedEvent
        -- upvalues: u51 (copy), u49 (copy)
        u51[p417] = false;
        u49[p417] = nil;
    end
}) do
    task.spawn(function() -- Line: 1873
        -- upvalues: u413 (copy), i (copy), v (copy), u44 (copy), u51 (copy), u50 (copy), u48 (ref), u252 (copy)
        local v418 = u413(i);

        if not v418 then
            return;
        end;

        v418:Connect(function(p419) -- Line: 1877
            -- upvalues: v (ref), u44 (ref), u51 (ref), u50 (ref), u48 (ref), u252 (ref)
            if typeof(p419) == "Instance" and p419:IsA("Player") then
                p419 = p419.UserId;
            elseif typeof(p419) ~= "number" then
                p419 = nil;
            end;

            if not p419 then
                return;
            end;

            v(p419);
            local v420 = u44[p419];
            local v421 = v420 and v420.friendicon;

            if v421 then
                local v422;

                if u51[v420.uid] == true then
                    v422 = not u50[v420.uid];
                else
                    v422 = false;
                end;

                v421.Visible = v422;
            end;

            local v423 = u48;

            if v423 then
                if not v423.instance.Parent then
                    return;
                end;

                if v423.fb then
                    u252(v423.fb, v423.player);
                end;

                if v423.bb then
                    local bb = v423.bb;

                    if u50[v423.player.UserId] then
                        local Text = bb:FindFirstChild("Text", true);

                        if not (Text and Text:IsA("TextLabel")) then
                            Text = bb:FindFirstChildWhichIsA("TextLabel", true);
                        end;

                        if Text then
                            Text.Text = "Unblock";
                        end;

                        local Icon = bb:FindFirstChild("Icon", true);

                        if Icon and Icon:IsA("TextLabel") then
                            Icon.Text = "shield-check";
                        end;
                    else
                        local Text = bb:FindFirstChild("Text", true);

                        if not (Text and Text:IsA("TextLabel")) then
                            Text = bb:FindFirstChildWhichIsA("TextLabel", true);
                        end;

                        if Text then
                            Text.Text = "Block";
                        end;

                        local Icon = bb:FindFirstChild("Icon", true);

                        if Icon and Icon:IsA("TextLabel") then
                            Icon.Text = "circle-slash";
                        end;
                    end;
                end;
            end;
        end);
    end);
end;

task.spawn(function() -- Line: 1890
    -- upvalues: u44 (copy), LocalPlayer (copy), u51 (copy), u52 (copy), u228 (ref)
    while true do
        task.wait(600);

        for i, v in pairs(u44) do
            if v.player ~= LocalPlayer then
                u51[i] = nil;
                u52[i] = nil;
                u228(v.player);
            end;
        end;
    end;
end);
LocalPlayer:GetAttributeChangedSignal("S_HideRanks"):Connect(function() -- Line: 1905
    -- upvalues: LocalPlayer (copy), u44 (copy)
    local v424 = LocalPlayer:GetAttribute("S_HideRanks") ~= true;

    for _, v in pairs(u44) do
        if v.avatar then
            v.avatar.Visible = v424;
        end;
    end;
end);

for _, v in ipairs(Players:GetPlayers()) do
    v387(v);
end;

u147();
Players.PlayerAdded:Connect(v387);
Players.PlayerRemoving:Connect(v390);