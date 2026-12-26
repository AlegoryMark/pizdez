-- LocalScript: CharacterDataClient
-- Path: Players/Justice_Coder/PlayerGui/CharacterData/CharacterDataClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local SoundService = game:GetService("SoundService");
local HttpService = game:GetService("HttpService");
local Debris = game:GetService("Debris");
local LocalPlayer = Players.LocalPlayer;
local script_Parent = script.Parent;
local u1 = script_Parent:WaitForChild("Character Data");
local ScrollingFrame = u1:WaitForChild("Bg"):WaitForChild("ScrollingFrame");
local Type = require(script:WaitForChild("Type"));
local Sounds = script:WaitForChild("Sounds");
local data = script:WaitForChild("data");
local Info = require(game.ReplicatedStorage:WaitForChild("Info"));
local v2 = {};
local u3 = {};
local u4 = {};
local u5 = false;
local u6 = 0;

for i, v in pairs(Info.Skillsets) do
    if type(v) == "table" and type(v.Name) == "string" then
        v2[string.upper(v.Name)] = i;
    end;
end;

local function playSound(p7) -- Line: 32
    -- upvalues: Sounds (copy), SoundService (copy)
    local v8 = Sounds:FindFirstChild(p7);

    if v8 then
        SoundService:PlayLocalSound(v8);
    end;
end;

local function whole(p9) -- Line: 50
    local v10 = (tonumber(p9) or 0) + 0.5;

    return math.floor(v10);
end;

local function commas(p11) -- Line: 54
    local v12 = (tonumber(p11) or 0) + 0.5;
    local math_floor_ret = math.floor(v12);

    return tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
end;

local function plural(p13, p14) -- Line: 60
    return p13 .. " " .. p14 .. (p13 == 1 and "" or "S");
end;

local function duration(p15) -- Line: 64
    local v16 = tonumber(p15) or 0;
    local math_floor_ret = math.floor(v16);
    local math_floor_ret2 = math.floor(math_floor_ret / 86400);
    local math_floor_ret3 = math.floor(math_floor_ret % 86400 / 3600);
    local math_floor_ret4 = math.floor(math_floor_ret % 3600 / 60);

    if math_floor_ret2 > 0 then
        return (math_floor_ret2 .. " " .. "DAY" .. (math_floor_ret2 == 1 and "" or "S")) .. " " .. math_floor_ret3 .. " " .. "HOUR" .. (math_floor_ret3 == 1 and "" or "S");
    end;

    if math_floor_ret3 > 0 then
        return (math_floor_ret3 .. " " .. "HOUR" .. (math_floor_ret3 == 1 and "" or "S")) .. " " .. math_floor_ret4 .. " " .. "MINUTE" .. (math_floor_ret4 == 1 and "" or "S");
    end;

    return math_floor_ret4 .. " " .. "MINUTE" .. (math_floor_ret4 == 1 and "" or "S");
end;

local function ago(p17, p18) -- Line: 77
    if p18 then
        return "NOW";
    end;

    local v19 = tonumber(p17);

    if not v19 then
        return "NEVER";
    end;

    local v20 = os.time() - v19;
    local math_max_ret = math.max(0, v20);

    if math_max_ret < 60 then
        return "JUST NOW";
    end;

    if math_max_ret < 3600 then
        local math_floor_ret = math.floor(math_max_ret / 60);

        return (math_floor_ret .. " " .. "MINUTE" .. (math_floor_ret == 1 and "" or "S")) .. " AGO";
    end;

    if math_max_ret < 86400 then
        local math_floor_ret = math.floor(math_max_ret / 3600);

        return (math_floor_ret .. " " .. "HOUR" .. (math_floor_ret == 1 and "" or "S")) .. " AGO";
    end;

    local math_floor_ret = math.floor(math_max_ret / 86400);

    return (math_floor_ret .. " " .. "DAY" .. (math_floor_ret == 1 and "" or "S")) .. " AGO";
end;

local function ratio(p21, p22) -- Line: 96
    local v23 = tonumber(p21) or 0;
    local v24 = tonumber(p22) or 0;

    if v24 > 0 then
        v23 = v23 / v24;
    end;

    return string.format("%.1f", v23);
end;

local function played(p25) -- Line: 125
    local v26;

    if type(p25) == "table" then
        v26 = ((tonumber(p25.TimePlayed) or 0) >= 1 or (tonumber(p25.Kills) or 0) > 0) and true or (tonumber(p25.Damage) or 0) > 0;
    else
        v26 = false;
    end;

    return v26;
end;

local v27 = {};

local function flash(p28, p29) -- Line: 39
    -- upvalues: Debris (copy), TweenService (copy)
    local Frame = Instance.new("Frame");
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame.ZIndex = 15;
    Frame.Parent = p28;
    Debris:AddItem(Frame, p29);
    TweenService:Create(Frame, TweenInfo.new(p29, Enum.EasingStyle.Sine), {
        BackgroundTransparency = 1
    }):Play();
end;

local function readStats() -- Line: 115
    -- upvalues: HttpService (copy), LocalPlayer (copy)
    local JSONDecode = HttpService.JSONDecode;
    local v30 = LocalPlayer:GetAttribute("CharacterStats") or "{}";
    local success, result = pcall(JSONDecode, HttpService, v30);

    return not (success and (type(result) == "table" and result)) and {} or result;
end;

local function readPlaces() -- Line: 120
    -- upvalues: HttpService (copy), LocalPlayer (copy)
    local JSONDecode = HttpService.JSONDecode;
    local v31 = LocalPlayer:GetAttribute("CharacterRanks") or "{}";
    local success, result = pcall(JSONDecode, HttpService, v31);

    return not (success and (type(result) == "table" and result)) and {} or result;
end;

local u50 = {
    KILLS = function(p32) -- Line: 103
        local v33 = (tonumber(p32.Kills) or 0) + 0.5;
        local math_floor_ret = math.floor(v33);

        return tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
    end,

    DEATHS = function(p34) -- Line: 104
        local v35 = (tonumber(p34.Deaths) or 0) + 0.5;
        local math_floor_ret = math.floor(v35);

        return tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
    end,

    AWAKENINGS = function(p36) -- Line: 105
        local v37 = (tonumber(p36.Awakenings) or 0) + 0.5;
        local math_floor_ret = math.floor(v37);

        return tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
    end,

    ["TIME PLAYED"] = function(p38) -- Line: 106
        -- upvalues: duration (copy)
        return duration(p38.TimePlayed);
    end,

    KDR = function(p39) -- Line: 107
        -- upvalues: ratio (copy)
        return ratio(p39.Kills, p39.Deaths);
    end,

    ["LAST PLAYED"] = function(p40, p41) -- Line: 108
        -- upvalues: ago (copy)
        return ago(p40.LastPlayed, p41);
    end,

    ["AWAKENING KILLS"] = function(p42) -- Line: 109
        local v43 = (tonumber(p42.AwakeningKills) or 0) + 0.5;
        local math_floor_ret = math.floor(v43);

        return tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
    end,

    ["BASE KILLS"] = function(p44) -- Line: 110
        local v45 = (tonumber(p44.BaseKills) or 0) + 0.5;
        local math_floor_ret = math.floor(v45);

        return tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
    end,

    ["HIGHEST STREAK"] = function(p46) -- Line: 111
        local v47 = (tonumber(p46.HighestStreak) or 0) + 0.5;
        local math_floor_ret = math.floor(v47);

        return tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
    end,

    ["DAMAGE DEALT"] = function(p48) -- Line: 112
        local v49 = (tonumber(p48.Damage) or 0) + 0.5;
        local math_floor_ret = math.floor(v49);

        return tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
    end
};

for _, child in ipairs(ScrollingFrame:GetChildren()) do
    if child:IsA("Frame") and (child:FindFirstChild("Frame") and child.Frame:FindFirstChild("TextLabel")) then
        table.insert(v27, child);
    end;
end;

local v51 = nil;

for _, v in ipairs(v27) do
    v51 = v51 or v.Frame:FindFirstChild("rank");
end;

if v51 then
    v51 = v51:Clone();
end;

local u52 = v51;
local u53 = v27[#v27] and v27[#v27]:Clone();
local v54 = ScrollingFrame:FindFirstChildOfClass("UIListLayout");

if v54 then
    v54.SortOrder = Enum.SortOrder.LayoutOrder;
end;

local function toggleData(u55) -- Line: 147
    -- upvalues: flash (copy), Sounds (copy), SoundService (copy)
    local Data = u55.Data;
    flash(u55.Row.Frame, 0.2);
    local Load = Sounds:FindFirstChild("Load");

    if Load then
        SoundService:PlayLocalSound(Load);
    end;

    if u55.Open then
        u55.Open = false;
        Data.Frame.TextLabel.Visible = false;
        flash(Data, 0.2);
        Data.AutomaticSize = Enum.AutomaticSize.None;

        for _, child in ipairs(Data.Frame.Frame:GetChildren()) do
            if child:IsA("TextLabel") then
                child.Visible = false;
            end;
        end;

        Data:TweenSize(UDim2.new(1, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.2, true);
        task.delay(0.2, function() -- Line: 180
            -- upvalues: u55 (copy), Data (copy)
            if not u55.Open then
                Data.Visible = false;
            end;
        end);

        return;
    end;

    u55.Open = true;
    Data.Visible = true;
    Data.Size = UDim2.new(1, 0, 0, 0);
    Data.AutomaticSize = Enum.AutomaticSize.None;
    Data:TweenSize(UDim2.new(1, 0, 0, 266), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.3, true);
    task.delay(0.3, function() -- Line: 157
        -- upvalues: u55 (copy), Data (copy)
        if u55.Open then
            Data.AutomaticSize = Enum.AutomaticSize.Y;
        end;
    end);
    flash(Data, 0.2);
    Data.Frame.TextLabel.Visible = true;

    for _, child in ipairs(Data.Frame.Frame:GetChildren()) do
        if child:IsA("TextLabel") then
            child.Visible = true;
        end;
    end;
end;

local function prepareRow(p56, p57) -- Line: 188
    -- upvalues: u52 (ref), data (copy), Info (copy), u3 (copy), u4 (copy), Sounds (copy), SoundService (copy), toggleData (copy)
    for _, child in ipairs(p56:GetChildren()) do
        if child.Name == "data" then
            child:Destroy();
        end;
    end;

    local Frame = p56.Frame;

    if not Frame:FindFirstChild("rank") and u52 then
        u52:Clone().Parent = Frame;
    end;

    if not Frame:FindFirstChild("global") and u52 then
        local v58 = u52:Clone();
        v58.Name = "global";
        v58.Size = UDim2.new(0.278, 0, 0.3, 0);
        v58.Position = UDim2.new(0.7, 0, 0.6, 0);
        v58.TextColor3 = Color3.fromRGB(255, 219, 38);
        v58.Text = "";
        v58.Visible = false;

        for _, child in ipairs(v58:GetChildren()) do
            child:Destroy();
        end;

        v58.Parent = Frame;
    end;

    local TextButton = Frame:FindFirstChild("TextButton");

    if not TextButton then
        TextButton = Instance.new("TextButton");
        TextButton.BackgroundTransparency = 1;
        TextButton.Text = "";
        TextButton.Size = UDim2.fromScale(1, 1);
        TextButton.ZIndex = 10;
        TextButton.Parent = Frame;
    end;

    p56.Name = Frame.TextLabel.Text;
    local v59 = data:Clone();
    v59.Visible = false;
    v59.Parent = p56;

    for _, child in ipairs(v59.Frame.Frame:GetChildren()) do
        if child:IsA("TextLabel") then
            child:SetAttribute("Stat", child.Text);
        end;
    end;

    local v60 = Info.Skillsets[p57];
    local u61 = {
        Open = false,
        Row = p56,
        Key = p57,
        Data = v59,
        Order = v60 and tonumber(v60.Order) or 99
    };
    table.insert(u3, u61);
    u4[p57] = u61;
    p56.MouseEnter:Connect(function() -- Line: 233
        -- upvalues: Frame (copy), Sounds (ref), SoundService (ref)
        Frame:TweenSize(UDim2.new(1, 0, 0, 90), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.1, true);
        local Hover = Sounds:FindFirstChild("Hover");

        if Hover then
            SoundService:PlayLocalSound(Hover);
        end;
    end);
    p56.MouseLeave:Connect(function() -- Line: 237
        -- upvalues: Frame (copy)
        Frame:TweenSize(UDim2.new(1, 0, 0, 70), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.1, true);
    end);
    TextButton.MouseButton1Click:Connect(function() -- Line: 240
        -- upvalues: Sounds (ref), SoundService (ref), toggleData (ref), u61 (copy)
        local Click = Sounds:FindFirstChild("Click");

        if Click then
            SoundService:PlayLocalSound(Click);
        end;

        toggleData(u61);
    end);

    return u61;
end;

for _, v in ipairs(v27) do
    local v62 = v2[string.upper(v.Frame.TextLabel.Text)];

    if v62 then
        prepareRow(v, v62);
    else
        v.Visible = false;
    end;
end;

local function addRow(p63) -- Line: 256
    -- upvalues: Info (copy), u53 (copy), ScrollingFrame (copy), prepareRow (copy)
    local v64 = Info.Skillsets[p63];

    if not (u53 and (type(v64) == "table" and v64.Name)) then
        return nil;
    end;

    local v65 = u53:Clone();
    v65.Frame.TextLabel.Text = string.upper(v64.Name);
    local ImageLabel = v65.Frame:FindFirstChild("ImageLabel");

    if ImageLabel and v64.ID then
        ImageLabel.Image = "rbxassetid://" .. tostring(v64.ID);
    end;

    v65.Parent = ScrollingFrame;

    return prepareRow(v65, p63);
end;

local function refresh() -- Line: 271
    -- upvalues: readStats (copy), LocalPlayer (copy), u4 (copy), addRow (copy), u3 (copy), readPlaces (copy), u50 (copy)
    local u66 = readStats();
    local Attribute = LocalPlayer:GetAttribute("Character");

    for i, v in pairs(u66) do
        if not u4[i] then
            local v67;

            if type(v) == "table" then
                v67 = ((tonumber(v.TimePlayed) or 0) >= 1 or (tonumber(v.Kills) or 0) > 0) and true or (tonumber(v.Damage) or 0) > 0;
            else
                v67 = false;
            end;

            if v67 then
                addRow(i);
            end;
        end;
    end;

    if Attribute and not u4[Attribute] then
        addRow(Attribute);
    end;

    local v68 = {};

    for _, v in ipairs(u3) do
        local v69 = u66[v.Key];
        local v70;

        if type(v69) == "table" then
            v70 = ((tonumber(v69.TimePlayed) or 0) >= 1 or (tonumber(v69.Kills) or 0) > 0) and true or (tonumber(v69.Damage) or 0) > 0;
        else
            v70 = false;
        end;

        if v70 then
            table.insert(v68, v);
        end;
    end;

    table.sort(v68, function(p71, p72) -- Line: 288
        -- upvalues: u66 (copy)
        local v73 = u66[p71.Key];
        local v74 = u66[p72.Key];
        local v75 = tonumber(v73.Kills) or 0;
        local v76 = tonumber(v74.Kills) or 0;

        if v75 == v76 then
            return (tonumber(v73.TimePlayed) or 0) > (tonumber(v74.TimePlayed) or 0);
        end;

        return v76 < v75;
    end);
    local v77 = {};

    for i, v in ipairs(v68) do
        v77[v] = i;
    end;

    local v78 = readPlaces();

    for _, v in ipairs(u3) do
        local v79 = type(u66[v.Key]) == "table" and (u66[v.Key] or {}) or {};
        local v80 = v77[v];
        local rank = v.Row.Frame:FindFirstChild("rank");

        if rank then
            rank.Text = v80 and ("# " .. v80 or "--") or "--";
        end;

        local global = v.Row.Frame:FindFirstChild("global");

        if global then
            local v81 = tonumber(v78[v.Key]);
            local v82;

            if v81 == nil then
                v82 = false;
            else
                v82 = v81 <= 100;
            end;

            global.Visible = v82;
            global.Text = v81 and "GLOBAL #" .. v81 or "";
        end;

        v.Row.LayoutOrder = v80 or 1000 + v.Order;
        local v83 = v;

        for _, child in ipairs(v.Data.Frame.Frame:GetChildren()) do
            local v84 = u50[child:GetAttribute("Stat") or ""];
            local v85 = child:FindFirstChildOfClass("TextLabel");

            if v84 and v85 then
                v85.Text = v84(v79, v83.Key == Attribute);
            end;
        end;
    end;
end;

local function displayed() -- Line: 325
    -- upvalues: u3 (copy)
    local v86 = {};

    for _, v in ipairs(u3) do
        if v.Row.Visible then
            table.insert(v86, v);
        end;
    end;

    table.sort(v86, function(p87, p88) -- Line: 332
        return p87.Row.LayoutOrder < p88.Row.LayoutOrder;
    end);

    return v86;
end;

local function open() -- Line: 338
    -- upvalues: u5 (ref), u6 (ref), refresh (copy), u1 (copy), displayed (copy), Type (copy), flash (copy), Sounds (copy), SoundService (copy)
    u5 = true;
    u6 = u6 + 1;
    local u89 = u6;
    refresh();
    u1.Visible = true;
    local u90 = displayed();

    for _, v in ipairs(u90) do
        v.Row.Size = UDim2.new(1, 0, 0, 0);
        v.Row.AutomaticSize = Enum.AutomaticSize.None;
    end;

    task.spawn(function() -- Line: 349
        -- upvalues: u90 (copy), u6 (ref), u89 (copy), Type (ref), flash (ref), Sounds (ref), SoundService (ref)
        for _, v in ipairs(u90) do
            if u6 ~= u89 then
                return;
            end;

            local Row = v.Row;
            Row:TweenSize(UDim2.new(1, 0, 0, 70), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.3, true);
            task.delay(0.3, function() -- Line: 357
                -- upvalues: u6 (ref), u89 (ref), Row (copy)
                if u6 == u89 then
                    Row.AutomaticSize = Enum.AutomaticSize.Y;
                end;
            end);
            local bg = Row.Frame:FindFirstChild("bg");

            if bg then
                bg.Size = UDim2.new(1.3, 0, 1.3, 0);
                bg:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.39, true);
            end;

            local rank = Row.Frame:FindFirstChild("rank");

            if rank then
                rank.Size = UDim2.new(0.816, 0, 1.342, 0);
                rank:TweenSize(UDim2.new(0.278, 0, 0.457, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.39, true);
            end;

            Type.play(Row.Frame.TextLabel, Row.Name, {
                cps = 36,
                NoSound = true
            });
            flash(Row.Frame, 0.3);
            local Load = Sounds:FindFirstChild("Load");

            if Load then
                SoundService:PlayLocalSound(Load);
            end;

            task.wait(0.03);
        end;
    end);
end;

local function close() -- Line: 380
    -- upvalues: u5 (ref), u6 (ref), u1 (copy), u3 (copy)
    u5 = false;
    u6 = u6 + 1;
    u1.Visible = false;

    for _, v in ipairs(u3) do
        v.Row.Size = UDim2.new(1, 0, 0, 70);
        v.Row.AutomaticSize = Enum.AutomaticSize.Y;

        if v.Open then
            v.Open = false;
            v.Data.Visible = false;
            v.Data.AutomaticSize = Enum.AutomaticSize.None;
            v.Data.Size = UDim2.new(1, 0, 0, 0);
        end;
    end;
end;

LocalPlayer:GetAttributeChangedSignal("CharacterStats"):Connect(function() -- Line: 396
    -- upvalues: u5 (ref), refresh (copy)
    if u5 then
        refresh();
    end;
end);
LocalPlayer:GetAttributeChangedSignal("Character"):Connect(function() -- Line: 402
    -- upvalues: u5 (ref), refresh (copy)
    if u5 then
        refresh();
    end;
end);
LocalPlayer:GetAttributeChangedSignal("CharacterRanks"):Connect(function() -- Line: 408
    -- upvalues: u5 (ref), refresh (copy)
    if u5 then
        refresh();
    end;
end);
task.spawn(function() -- Line: 414
    -- upvalues: u5 (ref), refresh (copy)
    while true do
        repeat
            task.wait(30);
        until u5;

        refresh();
    end;
end);
u1.Visible = false;

local function setOpen(p91) -- Line: 425
    -- upvalues: u5 (ref), LocalPlayer (copy), script_Parent (copy), Info (copy), open (copy), close (copy)
    if p91 == u5 then
        return;
    end;

    if p91 then
        if LocalPlayer:GetAttribute("MoveEditorEnabled") then
            script_Parent:SetAttribute("Open", false);

            return;
        end;

        pcall(Info.hideGUI, script_Parent);
        open();

        if shared.virtualcursor then
            shared.virtualcursor(script_Parent);
        end;
    else
        close();

        if shared.virtualcursor then
            shared.virtualcursor();
        end;
    end;

    script_Parent:SetAttribute("Open", u5);
end;

script_Parent:SetAttribute("Open", false);
script_Parent:GetAttributeChangedSignal("Open"):Connect(function() -- Line: 449
    -- upvalues: setOpen (copy), script_Parent (copy)
    setOpen(script_Parent:GetAttribute("Open") == true);
end);
u1:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 453
    -- upvalues: u1 (copy), u5 (ref), close (copy), script_Parent (copy)
    if not u1.Visible and u5 then
        close();
        script_Parent:SetAttribute("Open", false);
    end;
end);