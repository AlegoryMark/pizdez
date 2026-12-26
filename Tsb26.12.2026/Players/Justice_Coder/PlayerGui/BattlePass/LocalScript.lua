-- LocalScript: LocalScript
-- Path: Players/Justice_Coder/PlayerGui/BattlePass/LocalScript

-- Decompiled with Potassium's decompiler.

local LocalPlayer = game.Players.LocalPlayer;
local TweenService = game:GetService("TweenService");
local HttpService = game:GetService("HttpService");
local Info = require(game.ReplicatedStorage:WaitForChild("Info"));
local BattlePass = Info.BattlePass;
local script_Parent = script.Parent;
local Main = script_Parent.Main;
local u1 = Main:FindFirstChildOfClass("UIScale");

local function _(p2) -- Line: 10
    -- upvalues: u1 (copy)
    return p2 / (u1 and u1.Scale or 1);
end;

local RewardsSF = Main.RewardsSF;
local Content = RewardsSF.Side.Content;
local Position = RewardsSF.Have.Position;
local Position2 = RewardsSF.Need.Position;
RewardsSF.Have:GetPropertyChangedSignal("TextBounds"):Connect(function() -- Line: 16
    -- upvalues: RewardsSF (copy), Position (copy), u1 (copy), Position2 (copy)
    RewardsSF.Need.Position = UDim2.new(Position.X.Scale, RewardsSF.Have.TextBounds.X / (u1 and u1.Scale or 1) + 6, Position2.Y.Scale, 0);
end);
local ChallengesSF = Main.ChallengesSF;
local Earn = ChallengesSF.EarnClip.Earn;
local Track = RewardsSF.Track;
local Slot = Track.List.Slot;
Slot.Parent = script;
local Dot = Track.Rail.Dot;
Dot.Parent = script;
local Row = ChallengesSF.Daily.List.Row;
Row.Parent = script;
local Row2 = Earn.List.Row;
Row2.Parent = script;
local Color3_fromRGB_ret = Color3.fromRGB(158, 255, 174);
local Position3 = RewardsSF.Bar.Position;
local Random_new_ret = Random.new();

local function _(p3, p4) -- Line: 77
    local math_clamp_ret = math.clamp(p4, 0, 1);
    p3.Clip.Size = UDim2.new(math_clamp_ret, 0, 1, 0);
    p3.Clip.Fill.Size = UDim2.new(1 / math.max(math_clamp_ret, 0.001), 0, 1, 0);
end;

local u5 = {};

local function _(p6, p7) -- Line: 92
    -- upvalues: u5 (copy)
    local v8 = u5[p6];

    if not v8 then
        v8 = {
            amount = 0,
            spin = 0,
            t = 0,
            fade = 3,
            home = p7,
            seed = math.random() * 100
        };
        u5[p6] = v8;
    end;

    return v8;
end;

local function _(p9, p10, p11, p12) -- Line: 101
    -- upvalues: u5 (copy), Random_new_ret (copy)
    local v13 = u5[p9];

    if not v13 then
        v13 = {
            amount = 0,
            spin = 0,
            t = 0,
            fade = 3,
            home = p10,
            seed = math.random() * 100
        };
        u5[p9] = v13;
    end;

    local v14 = Random_new_ret:NextNumber(1, 1.35);
    v13.amount = math.min(v13.amount + p11 * v14, (p12 or 5) * v14);
end;

local function _(p15, p16, p17, p18) -- Line: 107
    -- upvalues: u5 (copy)
    local v19 = u5[p15];

    if not v19 then
        v19 = {
            amount = 0,
            spin = 0,
            t = 0,
            fade = 3,
            home = p16,
            seed = math.random() * 100
        };
        u5[p15] = v19;
    end;

    v19.amount = math.max(v19.amount, p17);
    v19.spin = math.max(v19.spin, p18 or 0);
end;

local function u23(p20, p21) -- Line: 113
    if p20:GetAttribute("Lifted") == true == p21 then
        return;
    end;

    p20:SetAttribute("Lifted", p21 or nil);
    local v22 = p21 and 10 or -10;
    p20.ZIndex = p20.ZIndex + v22;

    for _, descendant in pairs(p20:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = descendant.ZIndex + v22;
        end;
    end;
end;

local u24 = {};
local u25 = {};
local u26 = {};
local u27 = {};
local u28 = {};
local u29 = {};
local u30 = {};
local u31 = nil;

local function u34(p32) -- Line: 51
    local math_floor_ret = math.floor(p32);
    local v33 = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse();

    if v33:sub(1, 1) == "," then
        v33 = v33:sub(2);
    end;

    return v33;
end;

local u35 = false;
local u36 = 0;

local function u38(p37) -- Line: 83
    -- upvalues: Color3_fromRGB_ret (copy)
    local math_clamp_ret = math.clamp(p37 / 6, 0, 1);

    if math_clamp_ret < 0.5 then
        return Color3_fromRGB_ret:Lerp(Color3.fromRGB(255, 170, 60), math_clamp_ret * 2);
    end;

    return Color3.fromRGB(255, 170, 60):Lerp(Color3.fromRGB(255, 78, 78), (math_clamp_ret - 0.5) * 2);
end;

local u39 = false;
local u40 = nil;
local u41 = nil;
local u42 = 0;

local function u48(p43) -- Line: 60
    local math_floor_ret = math.floor(p43);
    local math_max_ret = math.max(0, math_floor_ret);
    local v44 = math_max_ret // 86400;
    local v45 = math_max_ret % 86400 // 3600;
    local v46 = math_max_ret % 3600 // 60;
    local v47 = {};

    if v44 > 0 then
        table.insert(v47, v44 .. "d");
    end;

    if v45 > 0 then
        table.insert(v47, v45 .. "h");
    end;

    if v46 > 0 then
        table.insert(v47, v46 .. "m");
    end;

    table.insert(v47, math_max_ret % 60 .. "s");

    return table.concat(v47, " ");
end;

local u49 = "REWARDS";

local function u52(u50, p51) -- Line: 127
    -- upvalues: u23 (copy), TweenService (copy)
    if p51 then
        u23(u50, true);
    else
        task.delay(0.35, function() -- Line: 131
            -- upvalues: u50 (copy), u23 (ref)
            if u50.UIScale.Scale <= 1 then
                u23(u50, false);
            end;
        end);
    end;

    TweenService:Create(u50.UIScale, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = p51 and 1.12 or 1
    }):Play();
end;

local u53 = {};

for i = 1, 320 do
    local Frame = Instance.new("Frame");
    Frame.BorderSizePixel = 0;
    Frame.Visible = false;
    Frame.Parent = script;
    table.insert(u24, Frame);
    local _ = i;
end;

local u54 = {};
local u55 = 0;

for i = 1, 8 do
    local Sound = Instance.new("Sound");
    Sound.SoundId = "rbxassetid://4612384643";
    Sound.Volume = 0.6;
    Sound.Parent = script;
    table.insert(u54, Sound);
    local _ = i;
end;

local u56 = {};
local u57 = 0;

for i = 1, 6 do
    local Sound = Instance.new("Sound");
    Sound.SoundId = "rbxassetid://17849584689";
    Sound.Volume = 0.35;
    Sound.Parent = script;
    table.insert(u56, Sound);
    local _ = i;
end;

local u58 = {};

for i = 1, 8 do
    local Sound = Instance.new("Sound");
    Sound.SoundId = "rbxassetid://95806542857011";
    Sound.Volume = 0.6;
    Sound.Parent = script;
    table.insert(u58, Sound);
    local _ = i;
end;

local u59 = {};

for _, v in pairs({ 5694732355, 7381722372 }) do
    local v60 = v;
    local v61 = {};

    for i = 1, 6 do
        local Sound = Instance.new("Sound");
        Sound.SoundId = "rbxassetid://" .. v60;
        Sound.Volume = 0.6;
        Sound.Parent = script;
        table.insert(v61, Sound);
        local _ = i;
    end;

    table.insert(u59, v61);
end;

local u62 = {};
local Sound = Instance.new("Sound");
Sound.SoundId = "rbxassetid://138407617976467";
Sound.Volume = 7;
Sound.Parent = script;
table.insert(u62, Sound);
local Sound2 = Instance.new("Sound");
Sound2.SoundId = "rbxassetid://138407617976467";
Sound2.Volume = 7;
Sound2.Parent = script;
table.insert(u62, Sound2);
local Sound3 = Instance.new("Sound");
Sound3.SoundId = "rbxassetid://80099403859001";
Sound3.Volume = 0.5;
Sound3.Parent = script;

local function u65(p63) -- Line: 208
    -- upvalues: u55 (ref), u54 (copy)
    u55 = u55 % #u54 + 1;
    local v64 = u54[u55];
    v64.PlaybackSpeed = p63;
    v64.TimePosition = 0;
    v64:Play();
end;

task.spawn(function() -- Line: 216
    -- upvalues: script_Parent (copy), u54 (copy), u56 (copy), u58 (copy), u59 (copy), Sound3 (copy), u62 (copy)
    local v66 = { script_Parent };

    for _, v in pairs(u54) do
        table.insert(v66, v);
    end;

    for _, v in pairs(u56) do
        table.insert(v66, v);
    end;

    for _, v in pairs(u58) do
        table.insert(v66, v);
    end;

    for _, v in pairs(u59) do
        for _, v2 in pairs(v) do
            table.insert(v66, v2);
        end;
    end;

    table.insert(v66, Sound3);

    for _, v in pairs(u62) do
        table.insert(v66, v);
    end;

    for _, v in pairs({ 147982968, 17849807535, 10066914500, 9114642939, 110471526271093, 6895079853, 17849584689, 15675032796, 10066921516 }) do
        local Sound4 = Instance.new("Sound");
        Sound4.SoundId = "rbxassetid://" .. v;
        Sound4.Volume = 0;
        Sound4.Parent = script;
        table.insert(v66, Sound4);
    end;

    local PreloadAsync = game:GetService("ContentProvider").PreloadAsync;
    local ContentProvider = game:GetService("ContentProvider");
    pcall(PreloadAsync, ContentProvider, v66);
end);
local Sound4 = Instance.new("Sound");
Sound4.SoundId = "rbxassetid://147982968";
Sound4.Volume = 0.1;
Sound4.PlaybackSpeed = 2;
Sound4.Parent = script;
task.spawn(function() -- Line: 278
    -- upvalues: Sound4 (copy)
    local PreloadAsync = game:GetService("ContentProvider").PreloadAsync;
    local ContentProvider = game:GetService("ContentProvider");
    pcall(PreloadAsync, ContentProvider, { Sound4 });
end);
local u67 = 156;
local u68 = false;

local function u77(p69, p70, p71) -- Line: 246
    -- upvalues: Random_new_ret (copy), u24 (copy), u25 (copy)
    local v72, v73;

    if p71 then
        v72 = Random_new_ret:NextNumber(-2, 2);
        v73 = Random_new_ret:NextNumber(-1.5, 1);
    else
        v72 = 0;
        v73 = 0;
    end;

    for i = 1, p70 do
        local table_remove_ret = table.remove(u24);

        if not table_remove_ret then
            return;
        end;

        local v74 = Random_new_ret:NextNumber(0.4, 0.6) * Random_new_ret:NextNumber(1, p71 or 1);
        local v75 = Random_new_ret:NextInteger(1, 2) == 1 and -1 or 1;
        table_remove_ret.Rotation = Random_new_ret:NextInteger(-360, 360);
        table_remove_ret.BackgroundColor3 = BrickColor.Random().Color;
        table_remove_ret.Size = UDim2.new(v74, 0, v74, 0);
        table_remove_ret.Position = UDim2.new();

        if p71 then
            table_remove_ret.Position = UDim2.new(v72 + Random_new_ret:NextNumber(-0.5, 0.5), 0, v73 + Random_new_ret:NextNumber(-0.5, 0.5), 0);
        end;

        table_remove_ret.ZIndex = p69.ZIndex;
        table_remove_ret.Visible = true;
        table_remove_ret.Parent = p69;
        local v76 = {
            table_remove_ret,
            v75 * Random_new_ret:NextNumber(1, 3) * Random_new_ret:NextNumber(),
            Random_new_ret:NextNumber(1, 3),
            v74,
            0,
            Random_new_ret:NextNumber(0.6, 1.2),
            Random_new_ret:NextNumber(1, 2)
        };
        table.insert(u25, v76);
        local _ = i;
    end;
end;

for i, v in pairs(BattlePass.tiers) do
    local v78 = Slot:Clone();
    v78.Name = i;
    v78.LayoutOrder = i;
    local Card = v78.Card;
    Card.Number.Text = i;
    Card.Type.Text = BattlePass.labels[v.type] or string.upper(v.type);
    Card.Info.Text = string.upper(v.name);

    if v.color then
        Card.Art.Visible = false;
        Card.Label.Visible = true;
        Card.Label.Text = string.upper(v.name);
    else
        Card.Art.Image = "rbxassetid://" .. v.icon;
    end;

    if i % BattlePass.milestone == 0 and i <= BattlePass.final then
        Card.Number.TextColor3 = Color3.fromRGB(255, 216, 19);
        Card.Size = UDim2.new(1.07, 0, 1.07, 0);
    end;

    v78.Parent = Track.List;
    u27[i] = Card;
    Card.Button.MouseEnter:Connect(function() -- Line: 303
        -- upvalues: Sound4 (copy)
        Sound4.TimePosition = 0;
        Sound4:Play();
    end);
    local v79 = Dot:Clone();
    v79.Parent = Track.Rail;
    u26[i] = v79;
end;

local u80 = {};

for i = 1, BattlePass.maxtier do
    local v81;

    if BattlePass.tiers[i] then
        table.insert(u80, i);
        v81 = i;
    else
        v81 = i;
    end;
end;

local Size = Track.Size;

local function _() -- Line: 321
    -- upvalues: Size (copy), u28 (ref), BattlePass (copy)
    return Size.X.Scale + (u28[BattlePass.final] and 0.06 or 0);
end;

local function u85() -- Line: 324
    -- upvalues: RewardsSF (copy), Track (copy), u67 (ref), Size (copy), u28 (ref), BattlePass (copy), u68 (ref), Content (copy), u1 (copy)
    local X = RewardsSF.AbsoluteSize.X;
    local v82 = Track.AbsoluteCanvasSize.X / u67;
    local v83 = Size.X.Scale + (u28[BattlePass.final] and 0.06 or 0);
    local v84 = 0;

    if u68 and u28[BattlePass.final] then
        v84 = (0.9418604651162791 - v83) * X;
    elseif u68 then
        v84 = math.clamp(Track.CanvasPosition.X - (((BattlePass.final - 1) * 170 + 146) * v82 - v83 * X), 0, (0.9418604651162791 - v83) * X);
    end;

    Content.Position = UDim2.new(0, v84 / (u1 and u1.Scale or 1) * 1.1, 0, 0);
    Track.Size = UDim2.new(v83, v84 / (u1 and u1.Scale or 1), Size.Y.Scale, 0);
end;

RewardsSF:GetPropertyChangedSignal("AbsoluteSize"):Connect(u85);

local function u87(p86) -- Line: 340
    -- upvalues: u68 (ref), u67 (ref), BattlePass (copy), Track (copy), u27 (copy), u26 (copy), u85 (copy)
    u68 = p86;
    u67 = (BattlePass.slot(p86 and BattlePass.maxtier or BattlePass.final) - 1) * 170 + 156 + 8;
    Track.CanvasSize = UDim2.new(u67 / 1376, 0, Track.CanvasSize.Y.Scale, 0);
    Track.List.UIListLayout.Padding = UDim.new(14 / u67, 0);

    for i, v in pairs(u27) do
        v.Parent.Size = UDim2.new(156 / u67, 0, 1, 0);
        v.Parent.Visible = p86 or i <= BattlePass.final;
        u26[i].Visible = v.Parent.Visible;
        u26[i].Position = UDim2.new(((BattlePass.slot(i) - 1) * 170 + 78) / u67, 0, 0.5, 0);
    end;

    u85();
end;

u87(false);
local u88 = BattlePass.tiers[BattlePass.final];
local Visible = Content.Final.Preview.Visible;
Content.Final.Preview.Visible = false;
local u89 = { Content.Final.Glow.ImageColor3, Content.Final.Glow.ImageTransparency };
Content.Final.Image = "rbxassetid://" .. u88.icon;

for i = 1, BattlePass.daily.count do
    local v90 = Row:Clone();
    v90.LayoutOrder = i;
    v90.Parent = ChallengesSF.Daily.List;
    u29[i] = v90;
    local _ = i;
end;

for i = 1, BattlePass.weekly.count do
    local v91 = Row:Clone();
    v91.LayoutOrder = i;
    v91.Parent = ChallengesSF.Weekly.List;
    u30[i] = v91;
    local _ = i;
end;

local v92 = {
    { "KILL", BattlePass.xp.kill .. " XP" },
    { "RANKED WIN / LOSS", string.format("%s / %s XP", BattlePass.xp.rankedwin, BattlePass.xp.rankedloss) },
    { "DUEL WIN / LOSS", string.format("%s / %s XP", BattlePass.xp.duelwin, BattlePass.xp.duelloss) },
    { "BREAK TREE", BattlePass.xp.tree .. " XP" },
    { "BREAK SOMETHING", BattlePass.xp.prop .. " XP" },
    { string.format("%s+ HIT COMBO", BattlePass.combohits), BattlePass.xp.combo .. " XP" },
    { "KILL STREAK", string.format("%s - %s XP", BattlePass.xp.streaks[3], BattlePass.xp.streaks[40]) },
    { "FRIEND IN SERVER", string.format("+%s%%", (math.floor(BattlePass.squadbonus * 100 + 0.5))) },
    { "LOGIN STREAK", string.format("+%s%% A DAY", (math.floor(BattlePass.loginbonus * 100 + 0.5))) }
};

for i, v in pairs(v92) do
    local v93 = Row2:Clone();
    v93.LayoutOrder = i;
    v93.Size = UDim2.new(1, 0, 1 / #v92, 0);
    v93.Title.Text = v[1];
    v93.Value.Text = v[2];
    v93.Parent = Earn.List;
end;

local u94 = 40;

local function u98(p95) -- Line: 396
    -- upvalues: u94 (ref), u1 (copy)
    if p95.AbsoluteSize.X <= 0 then
        return;
    end;

    local math_floor_ret = math.floor(u94 * 0.4);
    local Title = p95.Title;
    Title.TextScaled = false;
    Title.TextWrapped = true;
    Title.TextSize = math_floor_ret;
    local v96 = p95.AbsoluteSize.X / (u1 and u1.Scale or 1) * Title.Size.X.Scale;
    local v97 = game:GetService("TextService"):GetTextSize(Title.Text, math_floor_ret, Enum.Font.SourceSansBold, Vector2.new(v96, 1000)).Y > math_floor_ret * 1.5;
    p95.Size = UDim2.new(1, 0, 0, v97 and u94 * 1.55 or u94);
    Title.Size = UDim2.new(Title.Size.X.Scale, 0, v97 and 0.8 or 0.62, 0);
end;

local function v99() -- Line: 412
    -- upvalues: ChallengesSF (copy), u94 (ref), u1 (copy), u29 (copy), u30 (copy), u98 (copy)
    local List = ChallengesSF.Weekly.List;

    if List.AbsoluteSize.Y <= 0 then
        return;
    end;

    u94 = math.max(1, (List.AbsoluteSize.Y / (u1 and u1.Scale or 1) - 24) / 5);

    for _, v in pairs({ u29, u30 }) do
        for _, v2 in pairs(v) do
            v2.Size = UDim2.new(1, 0, 0, u94);
            v2.Title.UITextSizeConstraint.MaxTextSize = math.floor(u94 * 0.4);
            v2.XP.UITextSizeConstraint.MaxTextSize = math.floor(u94 * 0.4);
            v2.Count.UITextSizeConstraint.MaxTextSize = math.floor(u94 * 0.32);
            u98(v2);
        end;
    end;
end;

ChallengesSF.Weekly.List:GetPropertyChangedSignal("AbsoluteSize"):Connect(v99);
v99();

for _, v in pairs({ ChallengesSF.Daily.List, ChallengesSF.Weekly.List }) do
    local u100 = 0;
    v:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- Line: 433
        -- upvalues: u100 (ref), v (copy), TweenService (copy)
        u100 = u100 + 1;
        local u101 = u100;
        task.delay(0.15, function() -- Line: 436
            -- upvalues: u101 (copy), u100 (ref), v (ref), TweenService (ref)
            if u101 ~= u100 then
                return;
            end;

            local math_max_ret = math.max(0, v.AbsoluteCanvasSize.Y - v.AbsoluteWindowSize.Y);
            local v102 = (1 / 0);
            local v103 = 0;

            for _, child in pairs(v:GetChildren()) do
                if child:IsA("Frame") and child.Visible then
                    local v104 = child.AbsolutePosition.Y - v.AbsolutePosition.Y + v.CanvasPosition.Y;

                    if math.abs(v104 - v.CanvasPosition.Y) < v102 then
                        v102 = math.abs(v104 - v.CanvasPosition.Y);
                        v103 = v104;
                    end;
                end;
            end;

            if math.abs(v.CanvasPosition.Y - math_max_ret) < v102 then
                v103 = math_max_ret;
            end;

            local math_clamp_ret = math.clamp(v103, 0, math_max_ret);

            if math.abs(math_clamp_ret - v.CanvasPosition.Y) > 1 then
                TweenService:Create(v, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CanvasPosition = Vector2.new(0, math_clamp_ret)
                }):Play();
            end;
        end);
    end);
end;

for _, v in pairs({ ChallengesSF.Daily, ChallengesSF.Weekly }) do
    v.Timer:GetPropertyChangedSignal("TextBounds"):Connect(function() -- Line: 465
        -- upvalues: v (copy), u1 (copy)
        v.Clock.Position = UDim2.new(1, -(v.Timer.TextBounds.X / (u1 and u1.Scale or 1)) - 6, v.Clock.Position.Y.Scale, 0);
    end);
    v.Clock.Position = UDim2.new(1, -(v.Timer.TextBounds.X / (u1 and (u1.Scale or 1) or 1)) - 6, v.Clock.Position.Y.Scale, 0);
end;

local Earn2 = RewardsSF.CreditClip.Earn;

local function v106(p105) -- Line: 481
    -- upvalues: Earn2 (copy)
    for _, descendant in pairs(p105:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = descendant.ZIndex + Earn2.ZIndex;
        end;
    end;

    p105.ZIndex = p105.ZIndex + Earn2.ZIndex;
end;

local u107 = {};

local function v109(p108) -- Line: 473
    p108.Size = UDim2.new(1, 0, 0.14, 0);
    p108.BackgroundColor3 = Color3.new(0, 0, 0);
    p108.BackgroundTransparency = 0.5;
    p108.BorderSizePixel = 0;
    p108.Title.Position = UDim2.new(0.04, 0, 0.15, 0);
    p108.Value.Position = UDim2.new(0.96, 0, 0.15, 0);
end;

for i, v in pairs({
    { "REACH TIER " .. BattlePass.maxtier, "+1 CREDIT" },
    { "3 SEASONS IN A ROW", "PERMANENT TITLE" },
    { "MISS A SEASON AND IT RESETS", "" },
    { "YOUR CREDITS", "0 / 3" }
}) do
    local v110 = Row2:Clone();
    v110.LayoutOrder = i;
    v110.Title.Text = v[1];
    v110.Value.Text = v[2];
    v110.Parent = Earn2.List;
    v106(v110);
    u107[i] = v110;

    if i == 3 then
        v110.Size = UDim2.new(1, 0, 0.07, 0);
        v110.Title.Position = UDim2.new(0.04, 0, 0, 0);
        v110.Title.Size = UDim2.new(0.92, 0, 1, 0);
        v110.Title.FontFace = Font.new(v110.Title.FontFace.Family, Enum.FontWeight.Bold, Enum.FontStyle.Italic);
        v110.Title.TextColor3 = Color3.fromRGB(255, 101, 101);
        v110.Value.Visible = false;
    else
        v109(v110);
    end;
end;

for i, v in pairs(BattlePass.titles) do
    local v111 = Row2:Clone();
    v111.LayoutOrder = 4 + i;
    v111.Title.Text = string.upper(v);
    v109(v111);
    v111.Parent = Earn2.List;
    v106(v111);
    u107[4 + i] = v111;
    local TextButton = Instance.new("TextButton");
    TextButton.BackgroundTransparency = 1;
    TextButton.Text = "";
    TextButton.Size = UDim2.new(1, 0, 1, 0);
    TextButton.ZIndex = v111.Title.ZIndex + 1;
    TextButton.Parent = v111;
    TextButton.MouseButton1Click:Connect(function() -- Line: 529
        -- upvalues: u31 (ref), v (copy), LocalPlayer (copy)
        if not u31 or (u31.Picks or 0) < 1 or table.find(u31.Titles or {}, v) then
            return;
        end;

        local v112 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Communicate");

        if v112 then
            v112:FireServer({
                Goal = "Pick Title",
                Title = v
            });
            shared.sfx({
                SoundId = "rbxassetid://17849807535",
                Volume = 1,
                Parent = workspace
            }):Play();
        end;
    end);
end;

local function v114() -- Line: 547
    -- upvalues: u107 (copy), u1 (copy)
    local Y = u107[1].AbsoluteSize.Y;

    for i, v in pairs(u107) do
        local v113 = i;

        for _, v2 in pairs({ v.Title, v.Value }) do
            v2.TextScaled = false;
            v2.TextSize = math.floor(Y / (u1 and u1.Scale or 1) * (v113 == 3 and 0.32 or 0.47));
        end;
    end;
end;

Earn2.List:GetPropertyChangedSignal("AbsoluteSize"):Connect(v114);
v114();
local u115 = nil;
local u116 = nil;

local function u119(u117) -- Line: 560
    -- upvalues: u116 (ref), TweenService (copy), Earn2 (copy), RewardsSF (copy), Content (copy)
    u116 = u117;
    shared.sfx({
        SoundId = "rbxassetid://10066914500",
        Volume = 0.5,
        Parent = workspace
    }):Play();
    TweenService:Create(Earn2, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(u117 and 0 or 1.05, 0, 0, 0)
    }):Play();
    task.delay(u117 and 0 or 0.3, function() -- Line: 570
        -- upvalues: u116 (ref), u117 (copy), RewardsSF (ref), Content (ref)
        if u116 == u117 then
            local Claim = RewardsSF.Claim;
            local v118 = not u117 and RewardsSF.Claim:GetAttribute("Ready") == true;
            Claim.Visible = v118;
            Content.Final.Visible = not u117;
            RewardsSF.Next.Visible = not u117;
        end;
    end);
end;

local BubbleClip = Main.BubbleClip;
local Bubble = BubbleClip.Bubble;
local Text = Bubble.Body.Text.Text;
local MaxTextSize = Bubble.Body.Text.UITextSizeConstraint.MaxTextSize;
local u120 = 0.5;
local u121 = 0.3;
local u122 = 0.25;
local Size2 = Bubble.Tip.Size;
local u123 = { Bubble.Body.Text.Size, Bubble.Body.Text.Position };
local NumberValue = Instance.new("NumberValue");
NumberValue.Value = 1;
local u124 = nil;
local u125 = 0;
local u126 = nil;

local function u135() -- Line: 591
    -- upvalues: u126 (ref), Bubble (copy), Track (copy), RewardsSF (copy), Main (copy), u121 (ref), BubbleClip (copy), u1 (copy), u122 (ref), u120 (ref), NumberValue (copy)
    local v127 = u126;

    if not v127 or Bubble.UIScale.Scale <= 0 then
        return;
    end;

    local v128 = v127:IsDescendantOf(Track) and Track or (v127:IsDescendantOf(RewardsSF.Side) and RewardsSF.Side or Main);
    local v129 = v128 == Track and Track or Main;
    local X = v129.AbsolutePosition.X;
    local X2 = v129.AbsoluteSize.X;
    local X3 = v128.AbsolutePosition.X;
    local v130 = v128.AbsolutePosition.X + v128.AbsoluteSize.X;
    local v131 = v127.AbsolutePosition.X + v127.AbsoluteSize.X / 2;
    local v132 = Main.AbsoluteSize.X * u121;
    local math_clamp_ret = math.clamp(v131, X + v132 / 2, X + X2 - v132 / 2);

    if v130 < v131 then
        math_clamp_ret = X + X2 - v132 / 2 + (v131 - v130);
    elseif v131 < X3 then
        math_clamp_ret = X + v132 / 2 - (X3 - v131);
    end;

    BubbleClip.Position = UDim2.new(0, (X - Main.AbsolutePosition.X) / (u1 and u1.Scale or 1), 1, 0);
    BubbleClip.Size = UDim2.new(0, X2 / (u1 and u1.Scale or 1), u122, 0);
    Bubble.Size = UDim2.new(0, v132 / (u1 and u1.Scale or 1), u120, 0);
    Bubble.Position = UDim2.new(0, (math_clamp_ret - X) / (u1 and u1.Scale or 1), 0.08, 0);
    Bubble.Tip.Position = UDim2.new(math.clamp((v131 - math_clamp_ret) / v132 + 0.5, 0.06, 0.94), 0, 0.2, 0);
    local v133 = math.max(X3 - v131, v131 - v130, 0) / 120;
    local v134 = 1 - (1 - math.clamp(v133, 0, 1)) * NumberValue.Value;
    Bubble.Body.BackgroundTransparency = v134;
    Bubble.Tip.BackgroundTransparency = v134;
    Bubble.Body.Text.TextTransparency = v134;
    Bubble.Body.Text.TextStrokeTransparency = v134;
end;

game:GetService("RunService").RenderStepped:Connect(function() -- Line: 623
    -- upvalues: Bubble (copy), u135 (copy)
    if Bubble.Visible and Bubble.UIScale.Scale > 0 then
        u135();
    end;
end);

local function u142(p136, p137) -- Line: 629
    -- upvalues: Bubble (copy), u120 (ref), u121 (ref), u122 (ref), Size2 (copy), u123 (copy), MaxTextSize (copy), Text (copy), u34 (copy), u125 (ref), u124 (ref), NumberValue (copy), u126 (ref), u135 (copy), TweenService (copy)
    local Text2 = Bubble.Body.Text;
    u120 = 0.5;
    u121 = 0.3;
    u122 = 0.25;
    Bubble.Tip.Size = Size2;
    Text2.Size = u123[1];
    Text2.Position = u123[2];
    Text2.UITextSizeConstraint.MaxTextSize = MaxTextSize;
    Text2.Text = Text;

    if p137 then
        u120 = 0.738;
        u121 = 0.312;
        u122 = 0.34;
        Bubble.Tip.Size = UDim2.new(0.0385, 0, 0.1436, 0);
        Text2.Size = UDim2.new(0.94, 0, 0.78, 0);
        Text2.Position = UDim2.new(0.5, 0, 0.464, 0);
        Text2.UITextSizeConstraint.MaxTextSize = 100;
        Text2.TextSize = 12;
        local v138 = {};

        for _, v in pairs(p137) do
            local string_format = string.format;
            local v139 = v[1];
            local v140 = u34(v[2]);
            table.insert(v138, string_format("%s  <font size=\"10\" color=\"rgb(158, 255, 174)\">+%s XP</font>", v139, v140));
        end;

        Text2.Text = table.concat(v138, "\n");
    end;

    u125 = u125 + 1;
    local u141 = u125;

    if u124 then
        u124:Cancel();
    end;

    NumberValue.Value = 1;
    u126 = p136;
    Bubble.Visible = true;
    Bubble.UIScale.Scale = 0.01;
    u135();
    TweenService:Create(Bubble.UIScale, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
    shared.sfx({
        SoundId = "rbxassetid://9114642939",
        Volume = 0.2,
        Parent = workspace
    }):Play();
    task.delay(3.5, function() -- Line: 669
        -- upvalues: u125 (ref), u141 (copy), u124 (ref), TweenService (ref), NumberValue (ref), Bubble (ref)
        if u125 ~= u141 then
            return;
        end;

        u124 = TweenService:Create(NumberValue, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Value = 0
        });
        u124:Play();
        u124.Completed:Wait();

        if u125 == u141 then
            Bubble.UIScale.Scale = 0;
        end;
    end);
end;

local function u144() -- Line: 684
    -- upvalues: Bubble (copy), u125 (ref), u124 (ref), TweenService (copy), NumberValue (copy)
    if Bubble.UIScale.Scale <= 0 then
        return;
    end;

    u125 = u125 + 1;
    local u143 = u125;

    if u124 then
        u124:Cancel();
    end;

    u124 = TweenService:Create(NumberValue, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Value = 0
    });
    u124:Play();
    u124.Completed:Once(function() -- Line: 697
        -- upvalues: u125 (ref), u143 (copy), Bubble (ref)
        if u125 == u143 then
            Bubble.UIScale.Scale = 0;
        end;
    end);
end;

local u145 = 0;
Track:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- Line: 705
    -- upvalues: u85 (copy), u135 (copy), u145 (ref), u39 (ref), Track (copy), u67 (ref), TweenService (copy)
    u85();
    u135();
    u145 = u145 + 1;
    local u146 = u145;
    task.delay(0.2, function() -- Line: 711
        -- upvalues: u146 (copy), u145 (ref), u39 (ref), Track (ref), u67 (ref), TweenService (ref)
        if u146 ~= u145 or u39 then
            return;
        end;

        local v147 = 170 * Track.AbsoluteCanvasSize.X / u67;
        local math_max_ret = math.max(0, Track.AbsoluteCanvasSize.X - Track.AbsoluteWindowSize.X);
        local v148 = math.floor(Track.CanvasPosition.X / v147 + 0.5) * v147;
        local math_clamp_ret = math.clamp(v148, 0, math_max_ret);

        if math.abs(Track.CanvasPosition.X - math_max_ret) >= math.abs(Track.CanvasPosition.X - math_clamp_ret) then
            math_max_ret = math_clamp_ret;
        end;

        if math.abs(math_max_ret - Track.CanvasPosition.X) > 1 then
            TweenService:Create(Track, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                CanvasPosition = Vector2.new(math_max_ret, 0)
            }):Play();
        end;
    end);
end);

local function _() -- Line: 729
    -- upvalues: BattlePass (copy), u40 (ref)
    return BattlePass.tierfromxp(u40 or 0);
end;

local function _(p149) -- Line: 733
    -- upvalues: BattlePass (copy), LocalPlayer (copy)
    local v150 = BattlePass.tiers[p149] and BattlePass.tiers[p149].type;
    local v151;

    if v150 == "Spin" and LocalPlayer:GetAttribute("PassEmoteMax") == true then
        v151 = true;
    elseif v150 == "Roll" then
        v151 = LocalPlayer:GetAttribute("PassCosmeticMax") == true;
    else
        v151 = false;
    end;

    return v151;
end;

local function u158(p152) -- Line: 738
    -- upvalues: BattlePass (copy), u40 (ref), u31 (ref), u28 (ref), LocalPlayer (copy)
    local v153 = BattlePass.tierfromxp(u40 or 0);
    local v154 = 0;

    for i = 1, p152 and (u31 and u31.Tier or 0) or v153 do
        local v155;

        if u28[i] or not BattlePass.tiers[i] then
            v155 = i;
        else
            local v156 = BattlePass.tiers[i] and BattlePass.tiers[i].type;
            local v157;

            if v156 == "Spin" and LocalPlayer:GetAttribute("PassEmoteMax") == true then
                v157 = true;
            elseif v156 == "Roll" then
                v157 = LocalPlayer:GetAttribute("PassCosmeticMax") == true;
            else
                v157 = false;
            end;

            if v157 then
                v155 = i;
            else
                v154 = v154 + 1;
                v155 = i;
            end;
        end;
    end;

    return v154;
end;

local function _(u159, u160) -- Line: 752
    -- upvalues: TweenService (copy), Random_new_ret (copy)
    task.spawn(function() -- Line: 753
        -- upvalues: u159 (copy), TweenService (ref), u160 (copy), Random_new_ret (ref)
        for _, v in pairs(u159) do
            v.BackgroundColor3 = Color3.new(1, 1, 1);
            v.BackgroundTransparency = 0.8;
            TweenService:Create(v, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 0.5,
                BackgroundColor3 = Color3.new(0, 0, 0)
            }):Play();

            if u160 then
                shared.sfx({
                    SoundId = "rbxassetid://110471526271093",
                    PlaybackSpeed = 4.75,
                    Volume = 1.75,
                    Parent = workspace
                }):Play();
                task.wait(Random_new_ret:NextNumber(0.025, 0.065));
            end;
        end;
    end);
end;

local function u166(p161, p162, p163) -- Line: 775
    -- upvalues: u5 (copy), Random_new_ret (copy)
    local UDim2_new_ret = UDim2.new(0.5, 0, 0.5, 0);
    local v164 = u5[p161];

    if not v164 then
        v164 = {
            amount = 0,
            spin = 0,
            t = 0,
            fade = 3,
            home = UDim2_new_ret,
            seed = math.random() * 100
        };
        u5[p161] = v164;
    end;

    v164.fade = 7;
    local v165 = Random_new_ret:NextNumber(1, 1.35);
    v164.spin = math.min(v164.spin + p162 * v165, (p163 or 4) * v165);
end;

local function u172() -- Line: 782
    -- upvalues: Track (copy), u67 (ref), u80 (copy), u27 (copy), TweenService (copy), Random_new_ret (copy)
    local v167 = math.floor(Track.CanvasPosition.X / (170 * Track.AbsoluteCanvasSize.X / u67)) + 1;
    local u168 = {};

    for i = math.max(1, v167), v167 + 9 do
        local v169 = u80[i] and u27[u80[i]];
        local v170;

        if v169 and v169.Parent.Visible then
            table.insert(u168, v169);
            v170 = i;
        else
            v170 = i;
        end;
    end;

    local u171 = true;
    task.spawn(function() -- Line: 753
        -- upvalues: u168 (copy), TweenService (ref), u171 (copy), Random_new_ret (ref)
        for _, v in pairs(u168) do
            v.BackgroundColor3 = Color3.new(1, 1, 1);
            v.BackgroundTransparency = 0.8;
            TweenService:Create(v, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 0.5,
                BackgroundColor3 = Color3.new(0, 0, 0)
            }):Play();

            if u171 then
                shared.sfx({
                    SoundId = "rbxassetid://110471526271093",
                    PlaybackSpeed = 4.75,
                    Volume = 1.75,
                    Parent = workspace
                }):Play();
                task.wait(Random_new_ret:NextNumber(0.025, 0.065));
            end;
        end;
    end);
end;

local function u175() -- Line: 794
    -- upvalues: BattlePass (copy), u29 (copy), u30 (copy), TweenService (copy), Random_new_ret (copy)
    local u173 = {};

    for i = 1, BattlePass.weekly.count do
        if u29[i] then
            table.insert(u173, u29[i]);
        end;

        table.insert(u173, u30[i]);
        local _ = i;
    end;

    local u174 = true;
    task.spawn(function() -- Line: 753
        -- upvalues: u173 (copy), TweenService (ref), u174 (copy), Random_new_ret (ref)
        for _, v in pairs(u173) do
            v.BackgroundColor3 = Color3.new(1, 1, 1);
            v.BackgroundTransparency = 0.8;
            TweenService:Create(v, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 0.5,
                BackgroundColor3 = Color3.new(0, 0, 0)
            }):Play();

            if u174 then
                shared.sfx({
                    SoundId = "rbxassetid://110471526271093",
                    PlaybackSpeed = 4.75,
                    Volume = 1.75,
                    Parent = workspace
                }):Play();
                task.wait(Random_new_ret:NextNumber(0.025, 0.065));
            end;
        end;
    end);
end;

local function u180(p176, p177) -- Line: 805
    -- upvalues: u27 (copy), BattlePass (copy)
    local v178 = u27[p176];
    local v179 = BattlePass.tiers[p176];

    if v179.color then
        local color = v179.color;

        if p177 ~= "Claimable" then
            color = Color3.new(color.R * 0.35, color.G * 0.35, color.B * 0.35);
        end;

        v178.Label.TextColor3 = color;

        return;
    end;

    if p177 == "Claimed" or p177 == "Max" then
        v178.Art.ImageColor3 = Color3.new(0.35, 0.35, 0.35);

        return;
    end;

    if p177 == "Claimable" then
        v178.Art.ImageColor3 = Color3.new(1, 1, 1);

        return;
    end;

    v178.Art.ImageColor3 = Color3.new(0, 0, 0);
end;

local function u187(p181, p182, p183, p184) -- Line: 825
    -- upvalues: u27 (copy), u34 (copy), BattlePass (copy), u180 (copy)
    local v185 = u27[p181];

    if v185:GetAttribute("Busy") then
        return;
    end;

    if p182 == "Next" and (p184 and p184 > 0) then
        v185.Info.Info.Text = u34(p184 - p183) .. " XP TO GO";
    end;

    if v185:GetAttribute("State") == p182 then
        return;
    end;

    v185:SetAttribute("State", p182);
    local v186;

    if p181 % BattlePass.milestone == 0 then
        v186 = p181 <= BattlePass.final;
    else
        v186 = false;
    end;

    v185.Check.Visible = p182 == "Claimed";
    v185.Check.Size = UDim2.new(0.35, 0, 0.35, 0);
    u180(p181, p182);

    if p182 == "Claimed" then
        v185.Info.Info.Text = "<font color=\"rgb(143, 204, 140)\">CLAIMED</font>";
    elseif p182 == "Claimable" then
        v185.Info.Info.Text = "<font color=\"rgb(158, 255, 174)\">CLICK TO CLAIM</font>";
    elseif p182 == "Max" then
        v185.Info.Info.Text = "<font color=\"rgb(150, 150, 150)\">CLICK TO CLAIM</font> <font color=\"rgb(255, 101, 101)\">- MAX</font>";
    elseif p182 == "Locked" then
        v185.Info.Info.Text = string.format("<font color=\"rgb(255, 101, 101)\">TIER %s</font>", p181);
    end;

    if p182 == "Claimable" then
        v185.Glow.ImageColor3 = Color3.fromRGB(146, 255, 74);
        v185.Glow.ImageTransparency = 0.5;

        return;
    end;

    if v186 then
        v185.Glow.ImageColor3 = Color3.fromRGB(255, 216, 19);
        v185.Glow.ImageTransparency = 0.6;

        return;
    end;

    v185.Glow.ImageColor3 = Color3.new(0, 0, 0);
    v185.Glow.ImageTransparency = 0.75;
end;

local u188 = 0.25;

local function u191(p189) -- Line: 866
    -- upvalues: RewardsSF (copy), TweenService (copy), u188 (ref)
    local Number = RewardsSF.Tier.Roll.Number;
    local v190 = Number:Clone();
    v190.Parent = Number.Parent;
    TweenService:Create(v190, TweenInfo.new(u188, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, 0, -0.5, 0)
    }):Play();
    game:GetService("Debris"):AddItem(v190, u188);
    Number.Text = p189;
    Number.Position = UDim2.new(0.5, 0, 1.5, 0);
    TweenService:Create(Number, TweenInfo.new(u188, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, 0, 0.5, 0)
    }):Play();
end;

local Position4 = RewardsSF.Next.Position;
local Position5 = RewardsSF.Combo.Position;
local Size3 = RewardsSF.Bar.Size;
local u192 = nil;

local function u197(p193) -- Line: 884
    -- upvalues: RewardsSF (copy), u116 (ref), u192 (ref), TweenService (copy), Position4 (copy), Position5 (copy), Size3 (copy)
    RewardsSF.Claim:SetAttribute("Ready", p193);
    local v194;

    if p193 then
        v194 = not u116;
    else
        v194 = p193;
    end;

    RewardsSF.Claim.Visible = v194;

    if u192 == p193 then
        return;
    end;

    local v195 = u192 == nil;
    u192 = p193;
    local v196 = p193 and 0 or 0.1526;
    local TweenInfo_new_ret = TweenInfo.new(v195 and 0 or 0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    TweenService:Create(RewardsSF.Next, TweenInfo_new_ret, {
        Position = Position4 + UDim2.new(v196, 0, 0, 0)
    }):Play();
    TweenService:Create(RewardsSF.Combo, TweenInfo_new_ret, {
        Position = Position5 + UDim2.new(v196, 0, 0, 0)
    }):Play();
    TweenService:Create(RewardsSF.Bar, TweenInfo_new_ret, {
        Size = Size3 + UDim2.new(v196, 0, 0, 0)
    }):Play();
end;

local function u216() -- Line: 905
    -- upvalues: u40 (ref), BattlePass (copy), u68 (ref), u87 (copy), u35 (ref), u80 (copy), u27 (copy), TweenService (copy), Random_new_ret (copy), RewardsSF (copy), u34 (copy), u39 (ref), u191 (copy), u36 (ref), u38 (copy), Track (copy), u28 (ref), LocalPlayer (copy), u187 (copy), u26 (copy), Color3_fromRGB_ret (copy), u67 (ref), u158 (copy), u197 (copy), u85 (copy), Content (copy), u88 (copy), Visible (ref)
    local v198 = u40 or 0;
    local v199, v200, v201 = BattlePass.tierfromxp(v198);
    local v202 = v199 + 1;

    while v202 < BattlePass.maxtier and not BattlePass.tiers[v202] do
        v202 = v202 + 1;
    end;

    if BattlePass.final <= v199 ~= u68 then
        u87(BattlePass.final <= v199);

        if u68 and u35 then
            local u203 = {};

            for _, v in pairs(u80) do
                if BattlePass.final < v then
                    table.insert(u203, u27[v]);
                end;
            end;

            local u204 = true;
            task.spawn(function() -- Line: 753
                -- upvalues: u203 (copy), TweenService (ref), u204 (copy), Random_new_ret (ref)
                for _, v in pairs(u203) do
                    v.BackgroundColor3 = Color3.new(1, 1, 1);
                    v.BackgroundTransparency = 0.8;
                    TweenService:Create(v, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        BackgroundTransparency = 0.5,
                        BackgroundColor3 = Color3.new(0, 0, 0)
                    }):Play();

                    if u204 then
                        shared.sfx({
                            SoundId = "rbxassetid://110471526271093",
                            PlaybackSpeed = 4.75,
                            Volume = 1.75,
                            Parent = workspace
                        }):Play();
                        task.wait(Random_new_ret:NextNumber(0.025, 0.065));
                    end;
                end;
            end);
        end;
    end;

    local v205 = 1;

    if v201 == 0 then
        RewardsSF.Have.Text = "MAX";
        RewardsSF.Need.Text = "TIER";
        RewardsSF.Next.Text = "<font color=\"rgb(255, 216, 19)\">EVERY TIER UNLOCKED</font>";
    else
        v205 = v200 / v201;
        RewardsSF.Have.Text = u34(v200);
        RewardsSF.Need.Text = string.format("/ %s XP", (u34(v201)));
        RewardsSF.Next.Text = string.format("%s XP TO <font color=\"rgb(255, 216, 19)\">%s</font>", u34(BattlePass.xpfortier(v202) - v198), string.upper(BattlePass.tiers[v202].name));
    end;

    local Bar = RewardsSF.Bar;
    local math_clamp_ret = math.clamp(v205, 0, 1);
    Bar.Clip.Size = UDim2.new(math_clamp_ret, 0, 1, 0);
    Bar.Clip.Fill.Size = UDim2.new(1 / math.max(math_clamp_ret, 0.001), 0, 1, 0);
    local Number = RewardsSF.Tier.Roll.Number;

    if u39 and (u35 and Number.Text ~= tostring(v199)) then
        u191((tostring(v199)));
    else
        Number.Text = v199;
    end;

    if u36 > 0 then
        local v206 = u38(u36);
        RewardsSF.Bar.Clip.Fill.ImageColor3 = v206;
        Track.Rail.Fill.BackgroundColor3 = v206;
    end;

    for i, _ in pairs(u27) do
        local v207 = "Locked";
        local v208;

        if u28[i] then
            v208 = "Claimed";
        elseif i <= v199 then
            local v209 = BattlePass.tiers[i] and BattlePass.tiers[i].type;
            local v210;

            if v209 == "Spin" and LocalPlayer:GetAttribute("PassEmoteMax") == true then
                v210 = true;
            elseif v209 == "Roll" then
                v210 = LocalPlayer:GetAttribute("PassCosmeticMax") == true;
            else
                v210 = false;
            end;

            if v210 then
                v208 = "Max";
            else
                v208 = i <= v199 and "Claimable" or (i == v202 and "Next" or v207);
            end;
        else
            v208 = i <= v199 and "Claimable" or (i == v202 and "Next" or v207);
        end;

        u187(i, v208, 0, BattlePass.xpfortier(v202) - v198);
        local v211 = u26[i];

        if v211:GetAttribute("State") ~= v208 then
            v211:SetAttribute("State", v208);
            local Color3_fromRGB_ret2 = Color3.fromRGB(60, 60, 60);
            local v212 = 10;

            if v208 == "Claimed" then
                Color3_fromRGB_ret2 = Color3.fromRGB(143, 204, 140);
                v212 = 14;
            elseif v208 == "Claimable" then
                Color3_fromRGB_ret2 = Color3_fromRGB_ret;
                v212 = 16;
            elseif v208 == "Next" then
                Color3_fromRGB_ret2 = Color3.new(1, 1, 1);
                v212 = 14;
            elseif i % BattlePass.milestone == 0 and i <= BattlePass.final then
                Color3_fromRGB_ret2 = Color3.fromRGB(255, 194, 38);
                v212 = 12;
            end;

            TweenService:Create(v211, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundColor3 = Color3_fromRGB_ret2,
                Size = UDim2.new(0, v212, 0, v212)
            }):Play();
        end;
    end;

    local v213 = u67;

    if v199 == 0 then
        v213 = v205 * 78;
    elseif v199 < BattlePass.maxtier then
        v213 = (BattlePass.slot(v199 + v205) - 1) * 170 + 78;
    end;

    Track.Rail.Fill.Size = UDim2.new(v213 / u67, 0, 0, 4);
    local v214 = u158();

    if v214 > 0 then
        RewardsSF.Claim.Text = string.format("<font size=\"30\">CLAIM ALL</font>\n<font size=\"20\" color=\"rgb(158, 255, 174)\">%s READY</font>", v214);
    else
        RewardsSF.Claim.Text = "<font size=\"30\">ALL CLAIMED</font>";
    end;

    u197(v214 > 0);
    u85();

    if u28[BattlePass.final] then
        Content.Final.Spin.Text = string.format("<font size=\"40\">%s</font>\n<font color=\"rgb(120, 255, 150)\">CLAIMED</font>", string.upper(u88.name));
    else
        Content.Final.Spin.Text = string.format("<font size=\"45\">%s</font>\n<font size=\"35\" color=\"rgb(255, 216, 19)\">TIER %s</font>", string.upper(u88.name), BattlePass.final);
    end;

    Content.Final.Spin.Check.Visible = u28[BattlePass.final] == true;
    local v215 = u28[BattlePass.final] == true;

    if Visible == v215 then
        Visible = not v215;
        u87(u68);
    end;
end;

local function u224() -- Line: 1012
    -- upvalues: u31 (ref), RewardsSF (copy)
    local v217 = {};
    local v218 = u31.Boost or {};
    local v219 = v218.Squad or 0;
    local v220 = v218.Login or 0;
    local v221 = 1 + v219 + v220;

    if v221 > 1 and not u31.NoXP then
        local v222 = string.format("%.2f", v221):gsub("0$", ""):gsub("%.$", "");
        table.insert(v217, string.format("<font size=\"18\" color=\"rgb(%s)\">x%s XP</font>", v221 >= 1.3 and "255, 140, 60" or (v221 >= 1.15 and "255, 216, 19" or "158, 255, 174"), v222));

        if v219 > 0 then
            local string_format = string.format;
            local math_floor_ret = math.floor(v219 * 100 + 0.5);
            table.insert(v217, string_format("<font size=\"20\">FRIENDS </font><font size=\"18\" color=\"rgb(158, 255, 174)\">+%d%%</font>", math_floor_ret));
        end;

        if v220 > 0 then
            local string_format = string.format;
            local v223 = v218.Streak or 0;
            local math_floor_ret = math.floor(v220 * 100 + 0.5);
            table.insert(v217, string_format("<font size=\"20\">DAY %d STREAK </font><font size=\"18\" color=\"rgb(158, 255, 174)\">+%d%%</font>", v223, math_floor_ret));
        end;
    end;

    if u31.NoXP then
        table.insert(v217, "<font color=\"rgb(255, 85, 85)\">NO XP IN VIP SERVERS</font>");
    end;

    RewardsSF.Bonus.Text = table.concat(v217, "<font size=\"20\">      </font>");
end;

local function u228() -- Line: 1034
    -- upvalues: u115 (ref), u31 (ref), u142 (copy), u27 (copy), BattlePass (copy), u107 (copy)
    if u115 == false and u31.CreditsSeen then
        task.delay(0.8, u142, u27[BattlePass.maxtier]);
    end;

    u115 = u31.CreditsSeen == true;
    local v225 = u31.Picks or 0;
    local v226 = u31.Titles or {};
    u107[4].Value.Text = string.format("<font color=\"rgb(190, 140, 255)\">%s / 3</font>", u31.Credits or 0);

    for i, v in pairs(BattlePass.titles) do
        local v227 = u107[4 + i];

        if table.find(v226, v) then
            v227.Value.Text = "<font color=\"rgb(143, 204, 140)\">OWNED</font>";
        elseif v225 > 0 then
            v227.Value.Text = "<font color=\"rgb(158, 255, 174)\">PICK</font>";
        else
            v227.Value.Text = "<font color=\"rgb(120, 120, 120)\">LOCKED</font>";
        end;
    end;
end;

local Tiers = Main:WaitForChild("Tiers");
local ImageButton = Tiers:WaitForChild("ImageButton");
ImageButton.Parent = script;
local u229 = {};

for i, v in ipairs(Info.TierProducts) do
    local u230 = ImageButton:Clone();
    u230.Name = "Tier" .. v.count;
    u230.LayoutOrder = i;
    u230.Visible = false;
    u230.Parent = Tiers;
    task.spawn(function() -- Line: 1065
        -- upvalues: v (copy), u230 (copy)
        local MarketplaceService = game:GetService("MarketplaceService");
        local success, result = pcall(MarketplaceService.GetProductInfo, MarketplaceService, v.id, Enum.InfoType.Product);
        u230.Spin.Text = string.format("<font size=\"45\">%s</font>\n<font size=\"35\" color=\"rgb(158, 255, 174)\">%s ROBUX</font>", v.count .. " " .. (v.count > 1 and "TIERS" or "TIER"), success and (result and result.PriceInRobux) or (v.price or "?"));
    end);

    local function v232() -- Line: 1071
        -- upvalues: LocalPlayer (copy), v (copy)
        local v231 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Communicate");

        if v231 then
            v231:FireServer({
                Goal = "Prompt Tiers",
                Id = v.id
            });
        end;
    end;

    u230.MouseButton1Click:Connect(v232);
    u230.Spin.MouseButton1Click:Connect(v232);
    u229[v.count] = u230;
end;

local ResetQuests = ChallengesSF:WaitForChild("ResetQuests");
local u233 = {};

for _, v in ipairs(Info.QuestResets) do
    local v234 = ResetQuests:FindFirstChild(v.quests == "weekly" and "ResetWeekly" or "ResetDaily");

    if v234 then
        v234.MouseButton1Click:Connect(function() -- Line: 1087
            -- upvalues: LocalPlayer (copy), v (copy)
            local v235 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Communicate");

            if v235 then
                v235:FireServer({
                    Goal = "Prompt Reset",
                    Id = v.id
                });
            end;
        end);
        u233[v] = v234;
    end;
end;

local function u238() -- Line: 1097
    -- upvalues: u31 (ref), u228 (copy), u224 (copy), BattlePass (copy), u229 (copy), LocalPlayer (copy), Main (copy)
    if not u31 then
        return;
    end;

    u228();
    u224();
    local v236 = BattlePass.tierfromxp(u31.XP);
    local v237 = false;

    for i, v in pairs(u229) do
        v.Visible = v236 + i <= BattlePass.buycap(LocalPlayer);

        if not v237 then
            v237 = v.Visible and v236 + i > BattlePass.final;
        end;
    end;

    Main.SpinOdds.Visible = v237;
end;

LocalPlayer:GetAttributeChangedSignal("CanBuyRandom"):Connect(u238);

local function u241(p239, p240) -- Line: 1113
    -- upvalues: u98 (copy), u34 (copy), Color3_fromRGB_ret (copy)
    p239.Visible = p240 ~= nil;

    if not p240 then
        return;
    end;

    p239.Title.Text = p240.Text;
    u98(p239);
    p239.Title.TextColor3 = p240.Done and Color3.fromRGB(197, 197, 197) or Color3.new(1, 1, 1);
    p239.Count.Text = string.format("%s / %s", u34(p240.Progress), (u34(p240.Goal)));
    p239.Line.Fill.Size = UDim2.new(math.clamp(p240.Progress / p240.Goal, 0, 1), 0, 1, 0);
    p239.Line.Fill.BackgroundColor3 = p240.Done and Color3.fromRGB(143, 204, 140) or Color3_fromRGB_ret;

    if p240.Done then
        p239.XP.Text = "<font color=\"rgb(143, 204, 140)\">DONE</font>";

        return;
    end;

    p239.XP.Text = u34(p240.XP) .. " XP";
end;

local function u246() -- Line: 1131
    -- upvalues: u31 (ref), u29 (copy), u241 (copy), u30 (copy), ChallengesSF (copy), u48 (copy), u233 (copy), Main (copy), u49 (ref)
    if not u31 then
        return;
    end;

    local v242 = workspace:GetServerTimeNow() + (u31.DayShift or 0) * 86400;
    local v243 = 0;

    for i, v in pairs(u29) do
        local v244 = u31.Daily.List[i];

        if v244 and not v244.Done then
            v243 = v243 + 1;
        end;

        u241(v, v244);
    end;

    for i, v in pairs(u30) do
        u241(v, u31.Weekly.List[i]);
    end;

    ChallengesSF.Daily.Timer.Text = u48(u31.Daily.ResetsAt - v242);
    ChallengesSF.Weekly.Timer.Text = u48(u31.Weekly.ResetsAt - v242);

    for i, v in pairs(u233) do
        v.Visible = u31.Resets[i.quests] < i.cap;
    end;

    for _, child in pairs(Main:GetChildren()) do
        if child:IsA("TextButton") and child.Text == "CHALLENGES" then
            local v245;

            if v243 > 0 then
                v245 = u49 ~= "CHALLENGES";
            else
                v245 = false;
            end;

            child.New.Visible = v245;
            child.New.Text = v243;
        end;
    end;
end;

local function u252(p247, p248, p249) -- Line: 1162
    -- upvalues: Track (copy), u67 (ref), BattlePass (copy), TweenService (copy)
    local v250 = Track.AbsoluteCanvasSize.X / u67;
    local v251 = ((BattlePass.slot(p247) - 1) * 170 - 340) * v250;
    local math_max_ret = math.max(0, Track.AbsoluteCanvasSize.X - Track.AbsoluteWindowSize.X);
    local math_clamp_ret = math.clamp(v251, 0, math_max_ret);

    if p248 then
        TweenService:Create(Track, TweenInfo.new(p249 or 0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            CanvasPosition = Vector2.new(math_clamp_ret, 0)
        }):Play();

        return;
    end;

    Track.CanvasPosition = Vector2.new(math_clamp_ret, 0);
end;

local function u254(p253) -- Line: 1174
    -- upvalues: Sound3 (copy), TweenService (copy)
    if Sound3.IsLoaded then
        Sound3.TimePosition = 0;
        Sound3:Play();
    else
        shared.sfx({
            SoundId = "rbxassetid://6895079853",
            PlaybackSpeed = 0.8,
            Volume = 0.5,
            Parent = workspace
        }):Play();
    end;

    p253.BackgroundColor3 = Color3.fromRGB(255, 78, 78);
    TweenService:Create(p253, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundColor3 = Color3.new(0, 0, 0)
    }):Play();
end;

local u255 = {};
local u256 = {};

local function u262(p257, p258, p259) -- Line: 1195
    -- upvalues: u256 (copy), u255 (copy), u65 (copy)
    local math_random_ret = math.random(1, #p257);

    if u256[p258] and #p257 > 1 then
        math_random_ret = math.random(1, #p257 - 1);

        if u256[p258] <= math_random_ret then
            math_random_ret = math_random_ret + 1;
        end;
    end;

    u256[p258] = math_random_ret;
    local v260 = p257[math_random_ret];
    u255[v260] = (u255[v260] or 0) % #v260 + 1;
    local v261 = v260[u255[v260]];

    if not v261.IsLoaded then
        return u65(p259);
    end;

    v261.PlaybackSpeed = p259;
    v261.TimePosition = 0;
    v261:Play();
end;

local function u265(p263, p264) -- Line: 1215
    -- upvalues: BattlePass (copy), u262 (copy), u62 (copy), u54 (copy), u58 (copy)
    if p263 == BattlePass.final or p263 == BattlePass.maxtier then
        if shared.addshake then
            shared.addshake(4);
        end;

        return u262({ u62 }, "finale", 1);
    end;

    u262({ u54, u58 }, "claim", p264);
end;

local function _(p266) -- Line: 1225
    -- upvalues: u262 (copy), u59 (copy)
    u262({ u59[1], u59[2] }, "unlock", p266);
end;

local function u272(p267, p268) -- Line: 1229
    -- upvalues: u27 (copy), u265 (copy), u77 (copy), u5 (copy), Random_new_ret (copy), u166 (copy), u216 (copy), u238 (copy), TweenService (copy), BattlePass (copy)
    local v269 = u27[p267];
    u265(p267, 2 ^ ((math.min(p268 or 1, 8) - 1) / 12));
    u77(v269.Arrow, 12);
    local math_min_ret = math.min(p268 or 1, 10);
    local UDim2_new_ret = UDim2.new(0.5, 0, 0.5, 0);
    local v270 = u5[v269];

    if not v270 then
        v270 = {
            amount = 0,
            spin = 0,
            t = 0,
            fade = 3,
            home = UDim2_new_ret,
            seed = math.random() * 100
        };
        u5[v269] = v270;
    end;

    local v271 = Random_new_ret:NextNumber(1, 1.35);
    v270.amount = math.min(v270.amount + (math_min_ret * 0.3 + 2) * v271, (math_min_ret * 0.4 + 3 or 5) * v271);
    u166(v269, math_min_ret * 0.15 + 1, math_min_ret * 0.2 + 1.5);
    v269:SetAttribute("Busy", nil);
    v269:SetAttribute("State", nil);
    u216();
    u238();
    v269.Check.Size = UDim2.new(0, 0, 0, 0);
    TweenService:Create(v269.Check, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(0.35, 0, 0.35, 0)
    }):Play();

    if not BattlePass.tiers[p267].color then
        v269.Art.ImageColor3 = Color3.new(1, 1, 1);
        TweenService:Create(v269.Art, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageColor3 = Color3.new(0.35, 0.35, 0.35)
        }):Play();
    end;
end;

local function u275(u273) -- Line: 1255
    -- upvalues: u28 (ref), u53 (copy), LocalPlayer (copy), u27 (copy), u216 (copy), u254 (copy)
    if u28[u273] or u53[u273] then
        return;
    end;

    local v274 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Communicate");

    if not v274 then
        return;
    end;

    u53[u273] = true;
    u27[u273]:SetAttribute("Busy", true);
    v274:FireServer({
        Goal = "Claim Tier",
        Tier = u273
    });
    task.delay(3, function() -- Line: 1269
        -- upvalues: u53 (ref), u273 (copy), u27 (ref), u216 (ref), u254 (ref)
        if u53[u273] then
            u53[u273] = nil;
            u27[u273]:SetAttribute("Busy", nil);
            u27[u273]:SetAttribute("State", nil);
            u216();
            u254(u27[u273]);
        end;
    end);
end;

local Color3_fromRGB_ret2 = Color3.fromRGB(255, 85, 85);

local function u279(p276, p277) -- Line: 1281
    local v278 = tostring(p276):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");

    return string.format("<b><stroke color=\"#000000\" thickness=\"1\"><font color=\"rgb(%d, %d, %d)\">%s</font></stroke></b>", math.floor(p277.R * 255 + 0.5), math.floor(p277.G * 255 + 0.5), math.floor(p277.B * 255 + 0.5), v278);
end;

local function u282(p280) -- Line: 1286
    -- upvalues: u279 (copy), Color3_fromRGB_ret2 (copy)
    local v281 = {};

    for _, v in pairs(p280) do
        table.insert(v281, u279(v, Color3_fromRGB_ret2));
    end;

    return table.concat(v281, ",   ");
end;

local u283 = {};
local u284 = {};

local function u293(u285, p286, p287, p288) -- Line: 1296
    -- upvalues: u283 (copy), u284 (copy), u282 (copy), u279 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local u289 = u283[u285];

    if u289 and (u289.Object and (u289.Object.Parent and u289.Object:FindFirstChild("Notification"))) then
        for _, v in pairs(p287) do
            table.insert(u289.queue, v);
        end;

        if u284[u285] then
            return;
        end;

        u284[u285] = true;
        task.spawn(function() -- Line: 1306
            -- upvalues: u289 (copy), u282 (ref), u279 (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), u284 (ref), u285 (copy)
            local NotificationText = u289.Object.Notification.NotificationText;

            while #u289.queue > 0 and u289.Object.Parent do
                local table_remove_ret = table.remove(u289.queue, 1);
                local v290 = u282(u289.names) .. ",   ";

                for i = 1, #table_remove_ret do
                    NotificationText.Text = v290 .. u279(table_remove_ret:sub(1, i), Color3_fromRGB_ret);
                    task.wait(0.025);
                    local _ = i;
                end;

                for i = 1, 15 do
                    NotificationText.Text = v290 .. u279(table_remove_ret, Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, 1 - (1 - i / 15) ^ 2));
                    task.wait(0.035);
                    local _ = i;
                end;

                table.insert(u289.names, table_remove_ret);
                NotificationText.Text = u282(u289.names);
            end;

            u284[u285] = nil;
        end);

        return;
    end;

    local u291 = {
        RichText = true,
        TextSize = 18,
        Button1 = "OK",
        Persist = true,
        Smooth = true,
        Title = p286,
        Text = u282(p287),
        Silent = p288
    };
    shared.createNotification(u291);
    u291.names = table.clone(p287);
    u291.queue = {};
    u283[u285] = u291;
    local v292 = u291.Object and u291.Object.Notification:FindFirstChild("Button3");

    if v292 then
        v292.MouseButton1Click:Connect(function() -- Line: 1343
            -- upvalues: u283 (ref), u285 (copy), u291 (copy)
            if u283[u285] == u291 then
                u283[u285] = nil;
            end;
        end);
    end;
end;

local function u297(p294, p295) -- Line: 1351
    -- upvalues: u293 (copy)
    if not shared.createNotification or type(p294) ~= "table" then
        return;
    end;

    local v296;

    if type(p294.emotes) == "table" then
        v296 = #p294.emotes > 0;
    else
        v296 = false;
    end;

    if v296 then
        u293("emote", "NEW EMOTE", p294.emotes, p295);

        if shared.notifyemote then
            shared.notifyemote();
        end;
    end;

    if type(p294.cosmetics) == "table" and #p294.cosmetics > 0 then
        u293("cosmetic", "NEW COSMETIC", p294.cosmetics, p295 or v296);
    end;
end;

local u298 = false;
local u299 = false;

local function u303(u300, u301) -- Line: 1369
    -- upvalues: u299 (ref), u27 (copy), u252 (copy), u23 (copy), TweenService (copy), u272 (copy), u297 (copy), u52 (copy)
    u299 = true;

    for _, v in pairs(u300) do
        u27[v]:SetAttribute("Busy", true);
    end;

    u252(u300[1], true);
    local v302 = u27[u300[1]];
    u23(v302, true);
    TweenService:Create(v302.UIScale, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = 1.12
    }):Play();

    for i, v in pairs(u300) do
        task.delay(0.4 + (i - 1) * 0.13, function() -- Line: 1378
            -- upvalues: u252 (ref), v (copy), i (copy), u300 (copy), u272 (ref), u297 (ref), u301 (copy), u52 (ref), u27 (ref)
            u252(v, true, 0.5);

            if i == #u300 and i > 1 then
                task.wait(0.3);
            end;

            u272(v, i);

            if i == #u300 then
                u297(u301, #u300 > 1);
            end;

            if i == 1 then
                u52(u27[v], false);
            end;
        end);
    end;

    task.delay((#u300 - 1) * 0.13 + 0.4 + (#u300 > 1 and 0.3 or 0), function() -- Line: 1393
        -- upvalues: u299 (ref)
        u299 = false;
        shared.sfx({
            SoundId = "rbxassetid://17849807535",
            Volume = 1,
            Parent = workspace
        }):Play();
    end);
end;

local function v305() -- Line: 1403
    -- upvalues: u39 (ref), u298 (ref), u299 (ref), u158 (copy), u254 (copy), RewardsSF (copy), LocalPlayer (copy)
    if u39 or (u298 or u299) then
        return;
    end;

    if u158() == 0 then
        return u254(RewardsSF.Claim);
    end;

    local v304 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Communicate");

    if not v304 then
        return;
    end;

    u298 = true;
    v304:FireServer({
        Goal = "Claim All Tiers"
    });
    task.delay(3, function() -- Line: 1418
        -- upvalues: u298 (ref)
        u298 = false;
    end);
end;

local function u323(p306) -- Line: 1423
    -- upvalues: u36 (ref), u38 (copy), u262 (copy), u59 (copy), RewardsSF (copy), TweenService (copy), Position3 (copy), u5 (copy), Random_new_ret (copy), u26 (copy), Color3_fromRGB_ret (copy), u252 (copy), u27 (copy), u166 (copy), BattlePass (copy), u77 (copy), Content (copy), u89 (copy)
    u36 = u36 + 1;
    local v307 = u38(u36);
    local v308 = math.min(u36, 12) * 0.06 + 1;
    u262({ u59[1], u59[2] }, "unlock", v308);
    local Number = RewardsSF.Tier.Roll.Number;
    Number.TextColor3 = v307;
    TweenService:Create(Number, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        TextColor3 = Color3.new(1, 1, 1)
    }):Play();
    local Bar = RewardsSF.Bar;
    local v309 = Position3;
    local v310 = u5[Bar];

    if not v310 then
        v310 = {
            amount = 0,
            spin = 0,
            t = 0,
            fade = 3,
            home = v309,
            seed = math.random() * 100
        };
        u5[Bar] = v310;
    end;

    local v311 = Random_new_ret:NextNumber(1, 1.35);
    v310.amount = math.min(v310.amount + (u36 * 0.2 + 0.6) * v311, (u36 * 0.25 + 1.2 or 5) * v311);
    local v312 = u26[p306];

    if v312 then
        v312:SetAttribute("State", "Claimable");
        v312.Size = UDim2.new(0, 26, 0, 26);
        v312.BackgroundColor3 = v307;
        TweenService:Create(v312, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 16, 0, 16),
            BackgroundColor3 = Color3_fromRGB_ret
        }):Play();
    end;

    if u36 > 1 then
        local Combo = RewardsSF.Combo;
        Combo.Text = u36 .. " TIERS";
        Combo.TextColor3 = v307;
        Combo.TextTransparency = 0;
        Combo.TextStrokeTransparency = 0;
        Combo.UIScale.Scale = 1.5;
        TweenService:Create(Combo.UIScale, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
    end;

    u252(p306, true);

    if u27[p306] then
        local u313 = { u27[p306] };
        local u314 = nil;
        task.spawn(function() -- Line: 753
            -- upvalues: u313 (copy), TweenService (ref), u314 (copy), Random_new_ret (ref)
            for _, v in pairs(u313) do
                v.BackgroundColor3 = Color3.new(1, 1, 1);
                v.BackgroundTransparency = 0.8;
                TweenService:Create(v, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    BackgroundTransparency = 0.5,
                    BackgroundColor3 = Color3.new(0, 0, 0)
                }):Play();

                if u314 then
                    shared.sfx({
                        SoundId = "rbxassetid://110471526271093",
                        PlaybackSpeed = 4.75,
                        Volume = 1.75,
                        Parent = workspace
                    }):Play();
                    task.wait(Random_new_ret:NextNumber(0.025, 0.065));
                end;
            end;
        end);
        local v315 = u27[p306];
        local UDim2_new_ret = UDim2.new(0.5, 0, 0.5, 0);
        local v316 = u5[v315];

        if not v316 then
            v316 = {
                amount = 0,
                spin = 0,
                t = 0,
                fade = 3,
                home = UDim2_new_ret,
                seed = math.random() * 100
            };
            u5[v315] = v316;
        end;

        local v317 = Random_new_ret:NextNumber(1, 1.35);
        v316.amount = math.min(v316.amount + (u36 * 0.25 + 1.5) * v317, (u36 * 0.3 + 2 or 5) * v317);
        u166(u27[p306], u36 * 0.12 + 0.8, u36 * 0.15 + 1.2);
    end;

    if p306 == BattlePass.final then
        local v318 = u27[p306];
        u77(v318.Arrow, 40, 1.8);
        local UDim2_new_ret = UDim2.new(0.5, 0, 0.5, 0);
        local v319 = u5[v318];

        if not v319 then
            v319 = {
                amount = 0,
                spin = 0,
                t = 0,
                fade = 3,
                home = UDim2_new_ret,
                seed = math.random() * 100
            };
            u5[v318] = v319;
        end;

        local v320 = Random_new_ret:NextNumber(1, 1.35);
        v319.amount = math.min(v319.amount + 6 * v320, 8 * v320);
        local UDim2_new_ret2 = UDim2.new(0.5, 0, 0.5, 0);
        local v321 = u5[v318];

        if not v321 then
            v321 = {
                amount = 0,
                spin = 0,
                t = 0,
                fade = 3,
                home = UDim2_new_ret2,
                seed = math.random() * 100
            };
            u5[v318] = v321;
        end;

        v321.fade = 7;
        local v322 = Random_new_ret:NextNumber(1, 1.35);
        v321.spin = math.min(v321.spin + 4 * v322, 5 * v322);
        shared.sfx({
            SoundId = "rbxassetid://17849807535",
            Volume = 1.5,
            Parent = workspace
        }):Play();
        local Glow = Content.Final.Glow;
        Glow.ImageColor3 = Color3.fromRGB(255, 216, 19);
        Glow.ImageTransparency = 0;
        TweenService:Create(Glow, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageColor3 = u89[1],
            ImageTransparency = u89[2]
        }):Play();
    end;
end;

local function u345(p324) -- Line: 1487
    -- upvalues: u39 (ref), u41 (ref), u42 (ref), u40 (ref), u35 (ref), BattlePass (copy), u216 (copy), u36 (ref), u188 (ref), u57 (ref), u56 (copy), RewardsSF (copy), Position3 (copy), u5 (copy), u323 (copy), TweenService (copy), Color3_fromRGB_ret (copy), Track (copy), u27 (copy), u77 (copy), Random_new_ret (copy), u345 (ref), u31 (ref)
    if u39 then
        u41 = math.max(u41 or 0, p324);

        return;
    end;

    u39 = true;
    local v325 = u42;
    local v326 = u40 or 0;
    local v327 = v326 // 60;
    local v328 = 0;

    while u35 and (v325 == u42 and v326 < p324) do
        local v329 = game:GetService("RunService").RenderStepped:Wait();

        if v325 ~= u42 then
            break;
        end;

        if u41 and p324 < u41 then
            p324 = u41;
            u41 = nil;
        end;

        local v330, v331, v332 = BattlePass.tierfromxp(v326);

        if v332 <= 0 then
            u40 = p324;
            u216();
            break;
        end;

        local math_min_ret = math.min(p324, BattlePass.xpfortier(v330 + 1));
        local v333 = v332 / (0.45 / (math.min(u36, 10) * 0.06 + 1));

        if BattlePass.tierfromxp(p324) - v330 > 1 then
            v333 = v333 * 1.5;
        end;

        local math_max_ret = math.max(160, (p324 - v326) * 10);
        local math_min_ret2 = math.min(v333, math_max_ret);
        u188 = math.clamp(v332 / math_min_ret2 * 0.6, 0.12, 0.25);
        v326 = math.min(math_min_ret, v326 + math_min_ret2 * v329);
        u40 = v326;
        u216();

        if v327 < v326 // 60 and tick() - v328 > 0.04 then
            v327 = v326 // 60;
            v328 = tick();
            u57 = u57 % #u56 + 1;
            u56[u57].PlaybackSpeed = 1 + v331 / math.max(1, v332);
            u56[u57].TimePosition = 0;
            u56[u57]:Play();
        end;

        if u36 > 0 then
            local math_min_ret3 = math.min(u36, 10);
            local Bar = RewardsSF.Bar;
            local v334 = Position3;
            local v335 = u5[Bar];

            if not v335 then
                v335 = {
                    amount = 0,
                    spin = 0,
                    t = 0,
                    fade = 3,
                    home = v334,
                    seed = math.random() * 100
                };
                u5[Bar] = v335;
            end;

            v335.amount = math.max(v335.amount, math_min_ret3 * 0.15 + 0.4);
            v335.spin = math.max(v335.spin, 0);
        end;

        if BattlePass.xpfortier(v330 + 1) <= v326 then
            u323(v330 + 1);
        end;
    end;

    u39 = false;
    local v336 = u36;
    u36 = 0;

    if v336 > 0 then
        local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        TweenService:Create(RewardsSF.Bar.Clip.Fill, TweenInfo_new_ret, {
            ImageColor3 = Color3_fromRGB_ret
        }):Play();
        TweenService:Create(Track.Rail.Fill, TweenInfo_new_ret, {
            BackgroundColor3 = Color3_fromRGB_ret
        }):Play();

        if v336 > 1 then
            shared.sfx({
                SoundId = "rbxassetid://17849807535",
                Volume = 1,
                Parent = workspace
            }):Play();
            local v337 = BattlePass.tierfromxp(u40 or 0);
            local math_max_ret = math.max(1, v337);

            while not u27[math_max_ret] do
                math_max_ret = math_max_ret - 1;
            end;

            local v338 = u27[math_max_ret];
            u77(v338.Arrow, math.min(v336, 10) * 3 + 12, math.min(v336, 10) * 0.12 + 1);
            local UDim2_new_ret = UDim2.new(0.5, 0, 0.5, 0);
            local v339 = u5[v338];

            if not v339 then
                v339 = {
                    amount = 0,
                    spin = 0,
                    t = 0,
                    fade = 3,
                    home = UDim2_new_ret,
                    seed = math.random() * 100
                };
                u5[v338] = v339;
            end;

            local v340 = Random_new_ret:NextNumber(1, 1.35);
            v339.amount = math.min(v339.amount + 2.5 * v340, 5 * v340);
            local UDim2_new_ret2 = UDim2.new(0.5, 0, 0.5, 0);
            local v341 = u5[v338];

            if not v341 then
                v341 = {
                    amount = 0,
                    spin = 0,
                    t = 0,
                    fade = 3,
                    home = UDim2_new_ret2,
                    seed = math.random() * 100
                };
                u5[v338] = v341;
            end;

            v341.fade = 7;
            local v342 = Random_new_ret:NextNumber(1, 1.35);
            v341.spin = math.min(v341.spin + 1.5 * v342, 4 * v342);
            task.delay(1.2, function() -- Line: 1572
                -- upvalues: u36 (ref), TweenService (ref), RewardsSF (ref), TweenInfo_new_ret (copy)
                if u36 == 0 then
                    TweenService:Create(RewardsSF.Combo, TweenInfo_new_ret, {
                        TextTransparency = 1,
                        TextStrokeTransparency = 1
                    }):Play();
                end;
            end);
        end;
    end;

    if v325 ~= u42 then
        local v343 = u41;
        u41 = nil;

        if v343 and (u35 and (u40 or 0) < v343) then
            task.spawn(u345, v343);
        end;

        return;
    end;

    if not u35 and u31 then
        u40 = math.max(u40 or 0, p324);
    end;

    u216();

    if not (u41 and ((u40 or 0) < u41 and u35)) then
        u41 = nil;

        return;
    end;

    local v344 = u41;
    u41 = nil;
    u345(v344);
end;

local function u347() -- Line: 1605
    -- upvalues: LocalPlayer (copy)
    local v346 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Communicate");

    if v346 and LocalPlayer:GetAttribute("PassSeen") ~= LocalPlayer:GetAttribute("EXP") then
        v346:FireServer({
            Goal = "Pass Seen"
        });
    end;
end;

local function u352(p348) -- Line: 1614
    -- upvalues: u35 (ref), script_Parent (copy), u347 (copy), Info (copy), Main (copy), TweenService (copy), u216 (copy), u246 (copy), BattlePass (copy), u40 (ref), Track (copy), u67 (ref), u49 (ref), u175 (copy), u172 (copy), u31 (ref), u345 (ref)
    if p348 == u35 then
        return;
    end;

    u35 = p348;
    script_Parent.Enabled = p348;
    u347();

    if p348 then
        pcall(Info.hideGUI, script_Parent);
    end;

    shared.sfx({
        Volume = 0.5,
        SoundId = p348 and "rbxassetid://10066914500" or "rbxassetid://6895079853",
        Parent = workspace
    }):Play();

    if p348 then
        Main.Position = UDim2.new(0.5, 0, 0.53, 0);
        TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }):Play();
        u216();
        u246();
        task.delay(0.03, function() -- Line: 1639
            -- upvalues: BattlePass (ref), u40 (ref), Track (ref), u67 (ref), u49 (ref), u175 (ref), u172 (ref)
            local v349 = BattlePass.tierfromxp(u40 or 0) + 1;
            local v350 = Track.AbsoluteCanvasSize.X / u67;
            local v351 = ((BattlePass.slot(v349) - 1) * 170 - 340) * v350;
            local math_max_ret = math.max(0, Track.AbsoluteCanvasSize.X - Track.AbsoluteWindowSize.X);
            local math_clamp_ret = math.clamp(v351, 0, math_max_ret);
            Track.CanvasPosition = Vector2.new(math_clamp_ret, 0);

            if u49 == "CHALLENGES" then
                u175();

                return;
            end;

            u172();
        end);
        task.delay(0.35, function() -- Line: 1647
            -- upvalues: u35 (ref), u31 (ref), u40 (ref), u345 (ref)
            if u35 and (u31 and (u40 or 0) < u31.XP) then
                u345(u31.XP);
            end;
        end);

        return;
    end;

    for i = 1, 10 do
        local Preview = Main:FindFirstChild("Preview");

        if not Preview then
            break;
        end;

        Preview:Destroy();
        local _ = i;
    end;
end;

script_Parent:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 1664
    -- upvalues: script_Parent (copy), u35 (ref), u352 (copy)
    if not script_Parent.Enabled and u35 then
        u352(false);
    end;
end);

function shared.passgui() -- Line: 1670
    -- upvalues: u352 (copy), u35 (ref)
    u352(not u35);
end;

local u353 = false;

local function u356() -- Line: 1676
    -- upvalues: HttpService (copy), LocalPlayer (copy)
    local JSONDecode = HttpService.JSONDecode;
    local v354 = LocalPlayer:GetAttribute("PassClaimed") or "{}";
    local success, result = pcall(JSONDecode, HttpService, v354);
    local v355 = {};

    for i, _ in pairs(not (success and (type(result) == "table" and result)) and {} or result) do
        if tonumber(i) then
            v355[tonumber(i)] = true;
        end;
    end;

    return v355;
end;

local function u362(p357, p358, p359) -- Line: 1687
    local v360 = {};

    for _, v in pairs(p357 or {}) do
        local v361 = v;

        for _, v2 in pairs(p359) do
            if v2.id == v361 then
                local math_min_ret = math.min((p358 or {})[v361] or 0, v2.goal);
                table.insert(v360, {
                    Text = v2.text,
                    Goal = v2.goal,
                    XP = v2.xp,
                    Progress = math_min_ret,
                    Done = v2.goal <= math_min_ret
                });
            end;
        end;
    end;

    return v360;
end;

local function u374() -- Line: 1700
    -- upvalues: LocalPlayer (copy), BattlePass (copy), HttpService (copy), u31 (ref), u362 (copy), u28 (ref)
    local v363 = LocalPlayer:GetAttribute("EXP") or 0;
    local v364, v365, v366 = BattlePass.tierfromxp(v363);
    local JSONDecode = HttpService.JSONDecode;
    local v367 = LocalPlayer:GetAttribute("PassChallenges") or "{}";
    local success, result = pcall(JSONDecode, HttpService, v367);
    local v368 = not (success and (type(result) == "table" and result)) and {} or result;
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v369 = v368.streak or 1;
    local v370 = {
        XP = v363,
        Tier = LocalPlayer:GetAttribute("LEVEL") or v364,
        Into = v365,
        Need = v366,
        Daily = {
            List = u362(v368.daily, v368.dp, BattlePass.daily.pool),
            ResetsAt = BattlePass.nextday(ServerTimeNow)
        },
        Weekly = {
            List = u362(v368.weekly, v368.wp, BattlePass.weekly.pool),
            ResetsAt = BattlePass.nextweek(ServerTimeNow)
        },
        Resets = {
            daily = tonumber(v368.dr) or 0,
            weekly = tonumber(v368.wr) or 0
        }
    };
    local v371 = {
        Squad = LocalPlayer:GetAttribute("PassSquad") and BattlePass.squadbonus or 0
    };
    local v372 = math.min(v369, BattlePass.loginmax) - 1;
    v371.Login = math.max(0, v372) * BattlePass.loginbonus;
    v371.Streak = v369;
    v370.Boost = v371;
    local v373;

    if game:GetAttribute("VIPServer") == nil and workspace:GetAttribute("VIPServer") == nil then
        v373 = false;
    else
        v373 = not game:GetService("RunService"):IsStudio();
    end;

    v370.NoXP = v373;
    v370.CreditsSeen = u28[BattlePass.maxtier] == true;
    v370.Credits = LocalPlayer:GetAttribute("TitleCredit") or 0;
    u31 = v370;
end;

local function v379() -- Line: 1727
    -- upvalues: u356 (copy), u28 (ref), u53 (copy), u374 (copy), u238 (copy), HttpService (copy), LocalPlayer (copy), u353 (ref), u35 (ref), u27 (copy), u297 (copy), u216 (copy), u298 (ref), u303 (copy), u272 (copy)
    local v375 = u356();
    local v376 = {};

    for i in pairs(v375) do
        if not u28[i] then
            table.insert(v376, i);
        end;
    end;

    table.sort(v376);
    u28 = v375;

    for _, v in pairs(v376) do
        u53[v] = nil;
    end;

    u374();
    u238();
    local JSONDecode = HttpService.JSONDecode;
    local v377 = LocalPlayer:GetAttribute("PassRewards") or "{}";
    local success, result = pcall(JSONDecode, HttpService, v377);
    local v378 = not (success and (type(result) == "table" and result)) and {} or result;

    if not (u353 and u35) then
        for _, v in pairs(v376) do
            u27[v]:SetAttribute("Busy", nil);
        end;

        if u353 and #v376 > 0 then
            u297(v378);
        end;

        return u216();
    end;

    if u298 and #v376 > 0 then
        u298 = false;
        u303(v376, v378);

        return;
    end;

    if #v376 <= 0 then
        u216();

        return;
    end;

    for i, v in pairs(v376) do
        u272(v, i);
    end;

    u297(v378, #v376 > 1);
end;

local function v381() -- Line: 1767
    -- upvalues: LocalPlayer (copy), u374 (copy), u40 (ref), u31 (ref), u42 (ref), u41 (ref), u28 (ref), BattlePass (copy), u27 (copy), u26 (copy), u238 (copy), u246 (copy), u35 (ref), u347 (copy), u345 (ref), u216 (copy)
    if LocalPlayer:GetAttribute("EXP") == nil or LocalPlayer:GetAttribute("PassSeen") == nil then
        return;
    end;

    u374();

    if u40 == nil or u31.XP < u40 then
        u42 = u42 + 1;
        u41 = nil;

        if u40 == nil then
            local v380 = 0;

            for i in pairs(u28) do
                v380 = math.max(v380, i);
            end;

            local Attribute = LocalPlayer:GetAttribute("PassSeen");
            local math_max_ret = math.max(Attribute, BattlePass.xpfortier(v380));
            u40 = math.min(math_max_ret, u31.XP);
        else
            u40 = u31.XP;
        end;

        for _, v in pairs(u27) do
            v:SetAttribute("State", nil);
        end;

        for _, v in pairs(u26) do
            v:SetAttribute("State", nil);
        end;
    end;

    u238();
    u246();

    if u35 then
        u347();

        if u40 < u31.XP then
            task.spawn(u345, u31.XP);

            return;
        end;

        u216();
    end;
end;

local function u386() -- Line: 1803
    -- upvalues: u31 (ref), BattlePass (copy)
    local v382 = {};

    for _, v in pairs({ u31 and u31.Daily.List or {}, u31 and u31.Weekly.List or {} }) do
        for _, v2 in pairs(v) do
            if not v2.Done then
                local v383 = { v2.Text, v2.XP, (v2.Goal - v2.Progress) / math.max(v2.Goal, 1) };
                table.insert(v382, v383);
            end;
        end;
    end;

    table.sort(v382, function(p384, p385) -- Line: 1812
        return p384[3] < p385[3];
    end);

    for _, v in pairs({
        { "KILL", BattlePass.xp.kill },
        { "BREAK TREE", BattlePass.xp.tree },
        { string.format("%s+ HIT COMBO", BattlePass.combohits), BattlePass.xp.combo }
    }) do
        table.insert(v382, { v[1], v[2], 2 });
    end;

    return { v382[1], v382[2], v382[3] };
end;

for i, v in pairs(u27) do
    v.Button.MouseButton1Click:Connect(function() -- Line: 1822
        -- upvalues: v (copy), u39 (ref), u298 (ref), u299 (ref), u275 (copy), i (copy), u254 (copy), BattlePass (copy), u31 (ref), u119 (copy), u142 (copy), u386 (copy)
        if v:GetAttribute("Busy") or (u39 or (u298 or u299)) then
            return;
        end;

        local Attribute = v:GetAttribute("State");

        if Attribute == "Claimable" then
            u275(i);

            return;
        end;

        if Attribute == "Max" then
            u254(v);

            if shared.createNotification then
                shared.createNotification({
                    Title = "MAX",
                    Duration = 5,
                    Stack = true,
                    Text = "You already own every " .. (BattlePass.tiers[i].type == "Spin" and "emote" or "cosmetic") .. "! Wait until the game adds more, then claim this spin."
                });
            end;
        else
            if i == BattlePass.maxtier then
                if u31 and (u31.Picks or 0) > 0 then
                    u119(true);

                    return;
                end;

                u142(v);

                return;
            end;

            if Attribute == "Next" then
                u142(v, (u386()));

                return;
            end;

            if Attribute ~= "Claimed" then
                u254(v);
            end;
        end;
    end);
end;

local UserInputService = game:GetService("UserInputService");

local function u390(p387) -- Line: 1857
    -- upvalues: Main (copy), u49 (ref), u144 (copy), ChallengesSF (copy), u175 (copy), u172 (copy), u246 (copy)
    local v388 = string.sub(p387.Text, 2, #p387.Text):lower();
    local v389 = Main:FindFirstChild(string.sub(p387.Text, 1, 1):upper() .. v388 .. "SF");

    for _, child in pairs(Main:GetChildren()) do
        if child:IsA("Frame") and (child.Name:sub(-2) == "SF" and child ~= v389) then
            child.Visible = false;
        end;

        if child:IsA("TextButton") then
            child.Line.Visible = child == p387;
        end;
    end;

    u49 = p387.Text;
    u144();

    if not v389.Visible then
        v389.Visible = true;

        if v389 == ChallengesSF then
            u175();
        else
            u172();
        end;

        shared.sfx({
            SoundId = "rbxassetid://15675032796",
            Volume = 0.5,
            Parent = workspace
        }):Play();
    end;

    u246();
end;

local u391 = {};

for _, child in pairs(Main:GetChildren()) do
    if child:IsA("TextButton") then
        table.insert(u391, child);
        child.MouseButton1Click:Connect(function() -- Line: 1890
            -- upvalues: u390 (copy), child (copy)
            u390(child);
        end);
    end;
end;

table.sort(u391, function(p392, p393) -- Line: 1895
    return p392.Position.X.Scale < p393.Position.X.Scale;
end);
local u394 = {};

for i, v in ipairs({ Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1 }) do
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.SizeConstraint = Enum.SizeConstraint.RelativeYY;
    ImageLabel.Size = UDim2.new(0.8, 0, 0.8, 0);
    ImageLabel.AnchorPoint = Vector2.new(i == 1 and 1 or 0, 0.5);
    ImageLabel.Position = i == 1 and UDim2.new(0, -4, 0.5, 0) or UDim2.new(1.1, 0, 0.5, 0);
    ImageLabel.Parent = i == 1 and u391[1] or u391[#u391];
    u394[v] = ImageLabel;
end;

local function v396() -- Line: 1909
    -- upvalues: u394 (copy), UserInputService (copy), u391 (copy)
    for i, v in pairs(u394) do
        local v395;

        if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
            v395 = #u391 > 1;
        else
            v395 = false;
        end;

        v.Visible = v395;
        v.Image = UserInputService:GetImageForKeyCode(i);
    end;
end;

v396();
UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(v396);
UserInputService.InputBegan:Connect(function(p397) -- Line: 1917
    -- upvalues: u35 (ref), u391 (copy), u49 (ref), u390 (copy)
    if not (u35 and (#u391 >= 2 and (p397.KeyCode == Enum.KeyCode.ButtonL1 or p397.KeyCode == Enum.KeyCode.ButtonR1))) then
        return;
    end;

    local v398 = 1;

    for i, v in ipairs(u391) do
        if v.Text == u49 then
            v398 = i;
        end;
    end;

    u390(u391[(v398 + (p397.KeyCode == Enum.KeyCode.ButtonR1 and 1 or -1) - 1) % #u391 + 1]);
end);
Content.Final.Preview.MouseButton1Click:Connect(function() -- Line: 1932
    -- upvalues: u88 (copy), u252 (copy), BattlePass (copy), Main (copy), Content (copy), script_Parent (copy), u35 (ref)
    shared.sfx({
        SoundId = "rbxassetid://10066921516",
        Volume = 0.25,
        Parent = workspace
    }):Play();

    if not u88.preview then
        return u252(BattlePass.final, true);
    end;

    if Main:FindFirstChild("Preview") then
        return;
    end;

    local u399 = script.Preview:Clone();
    u399.Loading.LocalScript.Enabled = true;
    u399.Origin.Value = Content.Final.Preview;
    u399:SetAttribute("ID", u88.preview);
    u399.Parent = Main;
    local GuiService = game:GetService("GuiService");
    local SelectedObject = GuiService.SelectedObject;

    if SelectedObject and (SelectedObject:IsDescendantOf(script_Parent) and u399:IsA("GuiObject")) then
        local Frame = Instance.new("Frame");
        Frame.BackgroundTransparency = 1;
        u399.SelectionImageObject = Frame;
        u399.Selectable = true;
        u399.NextSelectionUp = u399;
        u399.NextSelectionDown = u399;
        u399.NextSelectionLeft = u399;
        u399.NextSelectionRight = u399;
        GuiService.SelectedObject = u399;
        u399.Destroying:Once(function() -- Line: 1960
            -- upvalues: GuiService (copy), u399 (copy), u35 (ref), script_Parent (ref), SelectedObject (copy)
            task.defer(function() -- Line: 1961
                -- upvalues: GuiService (ref), u399 (ref), u35 (ref), script_Parent (ref), SelectedObject (ref)
                local SelectedObject2 = GuiService.SelectedObject;

                if SelectedObject2 and SelectedObject2 ~= u399 then
                    return;
                end;

                if u35 and (script_Parent.Enabled and (SelectedObject.Parent and (SelectedObject.Visible and SelectedObject.Selectable))) then
                    GuiService.SelectedObject = SelectedObject;
                end;
            end);
        end);
    end;
end);
Content.Final.MouseButton1Click:Connect(function() -- Line: 1973
    -- upvalues: u252 (copy), BattlePass (copy)
    u252(BattlePass.final, true);
end);
Earn2.Close.MouseButton1Click:Connect(function() -- Line: 1976
    -- upvalues: u119 (copy)
    u119(false);
end);
RewardsSF.Claim.MouseButton1Click:Connect(v305);
local u400 = {
    dir = 0,
    since = 0,
    last = 0,
    target = 0
};
Track.InputChanged:Connect(function(p401) -- Line: 1981
    -- upvalues: u400 (copy), Track (copy), u67 (ref), TweenService (copy)
    if p401.UserInputType == Enum.UserInputType.MouseWheel then
        local v402 = p401.Position.Z > 0 and 1 or -1;
        local v403 = tick();

        if v402 ~= u400.dir or v403 - u400.last > 0.35 then
            u400.dir = v402;
            u400.since = v403;
            u400.target = Track.CanvasPosition.X;
        end;

        u400.last = v403;
        local v404 = math.clamp((v403 - u400.since - 0.5) / 0.5, 0, 1) * 2 + 1;
        local v405 = u400.target - v402 * 170 * (Track.AbsoluteCanvasSize.X / u67) * v404;
        local math_max_ret = math.max(0, Track.AbsoluteCanvasSize.X - Track.AbsoluteWindowSize.X);
        u400.target = math.clamp(v405, 0, math_max_ret);
        TweenService:Create(Track, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            CanvasPosition = Vector2.new(u400.target, 0)
        }):Play();
    end;
end);
local u406 = 0;
game:GetService("RunService").RenderStepped:Connect(function(p407) -- Line: 2001
    -- upvalues: u25 (copy), u24 (copy), u5 (copy), u406 (ref), u35 (ref), u246 (copy)
    local v408 = p407 * 60;

    for i = #u25, 1, -1 do
        local v409 = u25[i];
        local v410 = v409[1];
        v409[5] = v409[5] + p407;
        v410.Rotation = v410.Rotation + 0.1 * v408;
        v410.Position = UDim2.new(v410.Position.X.Scale, v410.Position.X.Offset + v409[2] * 5 * v408, v410.Position.Y.Scale, v410.Position.Y.Offset + v409[3] * 5 * v408);
        v409[2] = v409[2] * 0.99 ^ v408;
        v409[3] = v409[3] - 0.08 * v408;

        if v409[5] > v409[6] then
            local math_max_ret = math.max(0, 1 - (v409[5] - v409[6]) / v409[7]);
            v410.Size = UDim2.new(v409[4] * math_max_ret, 0, v409[4] * math_max_ret, 0);
        end;

        local v411;

        if v409[5] > 3 or v409[5] > v409[6] + v409[7] then
            v410.Visible = false;
            v410.Parent = script;
            table.remove(u25, i);
            table.insert(u24, v410);
            v411 = i;
        else
            v411 = i;
        end;
    end;

    for i, v in pairs(u5) do
        v.amount = math.max(0, v.amount - p407 * v.fade);
        v.spin = math.max(0, v.spin - p407 * v.fade);
        v.t = v.t + p407 * (6 + (v.amount + v.spin));
        local v412 = math.noise(v.t, v.seed) * v.amount * 2;
        local v413 = math.noise(v.seed, v.t) * v.amount * 2;
        i.Position = v.home + UDim2.new(0, v412, 0, v413);
        i.Rotation = math.noise(v.t * 0.8, v.seed + 50) * v.spin * 2;

        if v.amount <= 0 and v.spin <= 0 then
            i.Position = v.home;
            i.Rotation = 0;
            u5[i] = nil;
        end;
    end;

    if tick() - u406 >= 1 then
        u406 = tick();

        if u35 then
            u246();
        end;
    end;
end);
v379();
v381();
u353 = true;
LocalPlayer:GetAttributeChangedSignal("EXP"):Connect(v381);
LocalPlayer:GetAttributeChangedSignal("LEVEL"):Connect(v381);
LocalPlayer:GetAttributeChangedSignal("PassSeen"):Connect(v381);

for _, v in pairs({ "PassEmoteMax", "PassCosmeticMax" }) do
    LocalPlayer:GetAttributeChangedSignal(v):Connect(function() -- Line: 2054
        -- upvalues: u238 (copy), u216 (copy)
        u238();
        u216();
    end);
end;

LocalPlayer:GetAttributeChangedSignal("PassClaimed"):Connect(v379);
LocalPlayer:GetAttributeChangedSignal("PassDenied"):Connect(function() -- Line: 2060
    -- upvalues: u298 (ref), u254 (copy), RewardsSF (copy), u53 (copy), u27 (copy), u216 (copy)
    if u298 then
        u298 = false;
        u254(RewardsSF.Claim);
    end;

    for i in pairs(u53) do
        u53[i] = nil;
        u27[i]:SetAttribute("Busy", nil);
        u27[i]:SetAttribute("State", nil);
        u254(u27[i]);
    end;

    u216();
end);

for _, v in pairs({ "PassChallenges", "PassSquad", "TitleCredit" }) do
    LocalPlayer:GetAttributeChangedSignal(v):Connect(function() -- Line: 2074
        -- upvalues: u374 (copy), u238 (copy), u246 (copy)
        u374();
        u238();
        u246();
    end);
end;