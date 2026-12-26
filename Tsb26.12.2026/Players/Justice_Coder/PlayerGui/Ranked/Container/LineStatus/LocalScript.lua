-- LocalScript: LocalScript
-- Path: Players/Justice_Coder/PlayerGui/Ranked/Container/LineStatus/LocalScript

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
game:GetService("UserInputService");
local LocalPlayer = Players.LocalPlayer;
local script_Parent = script.Parent;
local MatchSearch = script_Parent.Parent:WaitForChild("MatchSearch");
local ServerName = script_Parent:WaitForChild("ServerName");
local Status = script_Parent:WaitForChild("Status");
local LineNumber = script_Parent:WaitForChild("LineNumber");
local Badge = script_Parent:WaitForChild("Badge");
local PriorityNumber = script_Parent:WaitForChild("PriorityNumber");
local Bar = script_Parent:WaitForChild("Bar");
local Fill = Bar:WaitForChild("Fill");
local Leave = script_Parent:WaitForChild("Leave");
local Skip = script_Parent:WaitForChild("Skip");
local Text = Status.Text;
local Size = Status.Size;
local UDim2_new_ret = UDim2.new(0.34, 0, Size.Y.Scale, Size.Y.Offset);
local TextColor3 = LineNumber.TextColor3;
local TextColor32 = Badge.TextColor3;
local Color3_fromRGB_ret = Color3.fromRGB(255, 214, 102);
local BackgroundColor3 = Fill.BackgroundColor3;
local Y = Fill.Size.Y;
local Y2 = Fill.Position.Y;
Bar.ClipsDescendants = true;
local Sound = Instance.new("Sound");
Sound.SoundId = "rbxassetid://6895079853";
Sound.Volume = 0.5;
Sound.Parent = script_Parent;
local UIGradient = Instance.new("UIGradient");
UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(190, 190, 190)),
    ColorSequenceKeypoint.new(0.42, Color3.fromRGB(190, 190, 190)),
    ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
    ColorSequenceKeypoint.new(0.58, Color3.fromRGB(190, 190, 190)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 190, 190))
});
UIGradient.Offset = Vector2.new(-1, 0);
UIGradient.Enabled = false;
UIGradient.Parent = Fill;
local u1 = {};

local function record(p2) -- Line: 56
    -- upvalues: u1 (copy)
    if not p2:IsA("GuiObject") then
        if p2:IsA("UIStroke") then
            u1[p2] = {
                sk = p2.Transparency
            };
        end;

        return;
    end;

    local v3 = p2:IsA("TextLabel") or p2:IsA("TextButton");
    local v4 = p2:IsA("ImageLabel") or p2:IsA("ImageButton");
    local v5 = {
        bg = p2.BackgroundTransparency
    };
    local v6;

    if v3 then
        v6 = p2.TextTransparency or nil;
    else
        v6 = nil;
    end;

    v5.tx = v6;
    local v7;

    if v3 then
        v7 = p2.TextStrokeTransparency or nil;
    else
        v7 = nil;
    end;

    v5.st = v7;
    local v8;

    if v4 then
        v8 = p2.ImageTransparency or nil;
    else
        v8 = nil;
    end;

    v5.im = v8;
    u1[p2] = v5;
end;

record(script_Parent);

for _, descendant in ipairs(script_Parent:GetDescendants()) do
    record(descendant);
end;

local NumberValue = Instance.new("NumberValue");
NumberValue.Value = 1;

local function applyAlpha(p9) -- Line: 75
    -- upvalues: u1 (copy)
    for i, v in pairs(u1) do
        if v.sk then
            i.Transparency = v.sk + (1 - v.sk) * p9;
        else
            i.BackgroundTransparency = v.bg + (1 - v.bg) * p9;

            if v.tx then
                i.TextTransparency = v.tx + (1 - v.tx) * p9;
            end;

            if v.st then
                i.TextStrokeTransparency = v.st + (1 - v.st) * p9;
            end;

            if v.im then
                i.ImageTransparency = v.im + (1 - v.im) * p9;
            end;
        end;
    end;
end;

NumberValue.Changed:Connect(applyAlpha);
local UIScale = Instance.new("UIScale");
UIScale.Scale = 1;
UIScale.Parent = script_Parent;
local UIScale2 = Instance.new("UIScale");
UIScale2.Scale = 1;
UIScale2.Parent = LineNumber;
local u10 = false;
local u11 = 0;
local u12 = false;
local u13 = nil;
local u14 = nil;
local u15 = 0;

local function place() -- Line: 104
    -- upvalues: script_Parent (copy), MatchSearch (copy), TweenService (copy)
    local Position = script_Parent.Position;

    if MatchSearch.Visible then
        Position = UDim2.new(0.5, 0, MatchSearch.Position.Y.Scale, MatchSearch.Position.Y.Offset - (MatchSearch.AbsoluteSize.Y * 0.5 + script_Parent.AbsoluteSize.Y * 0.5 + 8));
    end;

    if script_Parent.Position ~= Position then
        if script_Parent.Visible then
            TweenService:Create(script_Parent, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Position = Position
            }):Play();

            return;
        end;

        script_Parent.Position = Position;
    end;
end;

MatchSearch:GetPropertyChangedSignal("Visible"):Connect(place);
MatchSearch:GetPropertyChangedSignal("Position"):Connect(place);
MatchSearch:GetPropertyChangedSignal("AbsoluteSize"):Connect(place);
script_Parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(place);
local u16 = 0;
local u17 = nil;
local u18 = nil;

local function fillSize(p19) -- Line: 130
    -- upvalues: Y (copy)
    return UDim2.new(p19, 0, Y.Scale, Y.Offset);
end;

local function fillPos(p20) -- Line: 133
    -- upvalues: Y2 (copy)
    return UDim2.new(p20, 0, Y2.Scale, Y2.Offset);
end;

local function runBar(p21) -- Line: 137
    -- upvalues: u14 (ref), u16 (ref), u17 (ref), UIGradient (copy), u18 (ref), TweenService (copy), Fill (copy), BackgroundColor3 (copy), Y (copy), script_Parent (copy), Y2 (copy)
    if u14 == p21 then
        return;
    end;

    u14 = p21;
    u16 = u16 + 1;
    local u22 = u16;

    if u17 then
        u17:Cancel();
        u17 = nil;
    end;

    if p21 ~= "join" then
        if p21 ~= "line" then
            UIGradient.Enabled = false;

            return;
        end;

        Fill.Position = UDim2.new(0, 0, Y2.Scale, Y2.Offset);
        UIGradient.Enabled = true;
        task.spawn(function() -- Line: 167
            -- upvalues: u16 (ref), u22 (copy), script_Parent (ref), UIGradient (ref), TweenService (ref), u17 (ref)
            while u16 == u22 and script_Parent.Visible do
                UIGradient.Offset = Vector2.new(-1, 0);
                local v23 = TweenService:Create(UIGradient, TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    Offset = Vector2.new(1, 0)
                });
                u17 = v23;
                v23:Play();
                v23.Completed:Wait();

                if u16 ~= u22 then
                    break;
                end;

                task.wait(0.4);
            end;
        end);

        return;
    end;

    UIGradient.Enabled = false;

    if u18 then
        u18:Cancel();
        u18 = nil;
    end;

    TweenService:Create(Fill, TweenInfo.new(0.2), {
        BackgroundColor3 = BackgroundColor3
    }):Play();
    Fill.Size = UDim2.new(0.22, 0, Y.Scale, Y.Offset);
    task.spawn(function() -- Line: 154
        -- upvalues: u16 (ref), u22 (copy), script_Parent (ref), Fill (ref), Y2 (ref), TweenService (ref), u17 (ref)
        while u16 == u22 and script_Parent.Visible do
            Fill.Position = UDim2.new(-0.22, 0, Y2.Scale, Y2.Offset);
            local v24 = TweenService:Create(Fill, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                Position = UDim2.new(1, 0, Y2.Scale, Y2.Offset)
            });
            u17 = v24;
            v24:Play();
            v24.Completed:Wait();

            if u16 ~= u22 then
                break;
            end;
        end;
    end);
end;

local function setFill(p25, p26) -- Line: 183
    -- upvalues: u18 (ref), TweenService (copy), Fill (copy), Y (copy)
    if u18 then
        u18:Cancel();
    end;

    u18 = TweenService:Create(Fill, TweenInfo.new(p26 or 0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Size = UDim2.new(p25, 0, Y.Scale, Y.Offset)
    });
    u18:Play();
end;

local function show() -- Line: 190
    -- upvalues: u10 (ref), u11 (ref), u12 (ref), applyAlpha (copy), UIScale (copy), place (copy), script_Parent (copy), TweenService (copy), NumberValue (copy)
    if u10 then
        return;
    end;

    u10 = true;
    u11 = u11 + 1;
    u12 = false;
    applyAlpha(1);
    UIScale.Scale = 0.9;
    place();
    script_Parent.Visible = true;
    TweenService:Create(NumberValue, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Value = 0
    }):Play();
    TweenService:Create(UIScale, TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
end;

local function hide(p27) -- Line: 203
    -- upvalues: u10 (ref), u11 (ref), TweenService (copy), NumberValue (copy), UIScale (copy), script_Parent (copy), u14 (ref), u16 (ref), u17 (ref), UIGradient (copy), u13 (ref)
    if not u10 then
        return;
    end;

    u10 = false;
    u11 = u11 + 1;
    local u28 = u11;
    TweenService:Create(NumberValue, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Value = 1
    }):Play();
    TweenService:Create(UIScale, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Scale = p27 and 1.05 or 0.94
    }):Play();
    task.delay(0.32, function() -- Line: 210
        -- upvalues: u28 (copy), u11 (ref), u10 (ref), script_Parent (ref), u14 (ref), u16 (ref), u17 (ref), UIGradient (ref), u13 (ref)
        if u28 == u11 and not u10 then
            script_Parent.Visible = false;

            if u14 ~= nil then
                u14 = nil;
                u16 = u16 + 1;

                if u17 then
                    u17:Cancel();
                    u17 = nil;
                end;

                UIGradient.Enabled = false;
            end;

            u13 = nil;
        end;
    end);
end;

local function tint(p29, p30) -- Line: 219
    -- upvalues: TweenService (copy)
    TweenService:Create(p29, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        TextColor3 = p30
    }):Play();
end;

local function popNumber() -- Line: 223
    -- upvalues: UIScale2 (copy), TweenService (copy)
    UIScale2.Scale = 1.3;
    TweenService:Create(UIScale2, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
end;

local function posText(p31) -- Line: 228
    return p31 > 200 and "200+" or "#" .. p31;
end;

local function fadeIn(p32, p33) -- Line: 233
    -- upvalues: u1 (copy), TweenService (copy)
    local v34 = u1[p32];

    if not v34 then
        return;
    end;

    p32.Visible = true;
    local v35 = {
        BackgroundTransparency = v34.bg
    };

    if v34.tx then
        p32.TextTransparency = 1;
        v35.TextTransparency = v34.tx;
    end;

    if v34.st then
        p32.TextStrokeTransparency = 1;
        v35.TextStrokeTransparency = v34.st;
    end;

    p32.BackgroundTransparency = 1;
    TweenService:Create(p32, TweenInfo.new(p33 or 0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v35):Play();
end;

local function playJoin() -- Line: 245
    -- upvalues: u12 (ref), u14 (ref), u16 (ref), u17 (ref), UIGradient (copy), Status (copy), Size (copy), Text (copy), tint (copy), LineNumber (copy), TextColor32 (copy), TweenService (copy), Fill (copy), Y2 (copy), setFill (copy), Badge (copy), PriorityNumber (copy), Skip (copy), Leave (copy), hide (copy)
    if u12 then
        return;
    end;

    u12 = true;

    if u14 ~= nil then
        u14 = nil;
        u16 = u16 + 1;

        if u17 then
            u17:Cancel();
            u17 = nil;
        end;

        UIGradient.Enabled = false;
    end;

    Status.Size = Size;
    Status.Text = Text;
    tint(LineNumber, TextColor32);
    TweenService:Create(Fill, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundColor3 = TextColor32
    }):Play();
    Fill.Position = UDim2.new(0, 0, Y2.Scale, Y2.Offset);
    setFill(1, 0.6);

    for _, v in ipairs({
        Badge,
        PriorityNumber,
        Skip,
        Leave
    }) do
        TweenService:Create(v, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            TextTransparency = 1,
            BackgroundTransparency = 1,
            TextStrokeTransparency = 1
        }):Play();
    end;

    task.delay(1.1, function() -- Line: 260
        -- upvalues: u12 (ref), hide (ref)
        if u12 then
            hide(true);
        end;
    end);
end;

local function refresh() -- Line: 265
    -- upvalues: LocalPlayer (copy), show (copy), u12 (ref), ServerName (copy), Status (copy), UDim2_new_ret (copy), u15 (ref), LineNumber (copy), Badge (copy), PriorityNumber (copy), Skip (copy), Leave (copy), runBar (copy), hide (copy), playJoin (copy), u10 (ref), u14 (ref), applyAlpha (copy), TweenService (copy), Fill (copy), BackgroundColor3 (copy), Size (copy), Text (copy), fadeIn (copy), tint (copy), Color3_fromRGB_ret (copy), TextColor32 (copy), TextColor3 (copy), u16 (ref), u17 (ref), Y2 (copy), UIGradient (copy), script_Parent (copy), setFill (copy), u13 (ref), popNumber (copy), Sound (copy)
    local Attribute = LocalPlayer:GetAttribute("LineTarget");
    local Attribute2 = LocalPlayer:GetAttribute("LineJoining");
    local Attribute3 = LocalPlayer:GetAttribute("LineState");

    if Attribute2 ~= nil then
        show();
        u12 = false;
        ServerName.Text = string.upper((tostring(Attribute2)));
        Status.Size = UDim2_new_ret;
        Status.Text = "JOINING" .. string.rep(".", u15 % 3 + 1);
        LineNumber.Visible = false;
        Badge.Visible = false;
        PriorityNumber.Visible = false;
        Skip.Visible = false;
        Leave.Visible = false;
        runBar("join");

        return;
    end;

    if Attribute == nil or (Attribute3 == "LEFT" or Attribute3 == "CLOSED") then
        hide(false);

        return;
    end;

    if Attribute3 == "DONE" then
        hide(true);

        return;
    end;

    if Attribute3 == "TELEPORTING" then
        show();
        playJoin();

        return;
    end;

    local v36 = tonumber(LocalPlayer:GetAttribute("LinePos")) or 0;
    local v37 = tonumber(LocalPlayer:GetAttribute("LineTier")) or 1;
    local v38 = tonumber(LocalPlayer:GetAttribute("LinePrio")) or 0;
    local v39 = v37 == 0;
    local v40 = u10;
    local v41 = u12;
    show();
    u12 = false;

    if v41 then
        if v40 then
            applyAlpha(0);
        end;

        TweenService:Create(Fill, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundColor3 = BackgroundColor3
        }):Play();
    end;

    local string_upper = string.upper;
    local v42 = LocalPlayer:GetAttribute("LineName") or "SERVER";
    ServerName.Text = string_upper((tostring(v42)));
    Status.Size = Size;
    Status.Text = Text;
    LineNumber.Text = v36 > 200 and "200+" or "#" .. v36;
    local math_max_ret = math.max(v38, 1);
    PriorityNumber.Text = math_max_ret > 200 and "200+" or "#" .. math_max_ret;
    local v43 = u14 ~= "line";

    if v43 then
        local v44 = {
            LineNumber,
            Badge,
            PriorityNumber,
            Leave
        };

        if v39 then
            Skip.Visible = false;
        else
            table.insert(v44, Skip);
        end;

        for _, v in ipairs(v44) do
            if v40 then
                fadeIn(v, 0.35);
            else
                v.Visible = true;
            end;
        end;
    else
        LineNumber.Visible = true;
        Badge.Visible = true;
        PriorityNumber.Visible = true;
        Leave.Visible = true;
        Skip.Visible = not v39;
    end;

    tint(LineNumber, Attribute3 == "FULLRETRY" and Color3_fromRGB_ret or (v39 and TextColor32 or TextColor3));

    if u14 ~= "line" then
        u14 = "line";
        u16 = u16 + 1;
        local u45 = u16;

        if u17 then
            u17:Cancel();
            u17 = nil;
        end;

        Fill.Position = UDim2.new(0, 0, Y2.Scale, Y2.Offset);
        UIGradient.Enabled = true;
        task.spawn(function() -- Line: 167
            -- upvalues: u16 (ref), u45 (copy), script_Parent (ref), UIGradient (ref), TweenService (ref), u17 (ref)
            while u16 == u45 and script_Parent.Visible do
                UIGradient.Offset = Vector2.new(-1, 0);
                local v46 = TweenService:Create(UIGradient, TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    Offset = Vector2.new(1, 0)
                });
                u17 = v46;
                v46:Play();
                v46.Completed:Wait();

                if u16 ~= u45 then
                    break;
                end;

                task.wait(0.4);
            end;
        end);
    end;

    local v47 = tonumber(LocalPlayer:GetAttribute("LineTotal")) or 0;
    local math_max_ret2 = math.max(v47, v36, 1);
    setFill(1 - math.clamp((v36 - 1) / math_max_ret2, 0, 1), v40 and not v43 and 0.5 or 0.9);

    if v40 and not (v43 or (not u13 or v36 == u13)) then
        popNumber();

        if v36 < u13 then
            Sound:Play();
        end;
    end;

    u13 = v36;
end;

for _, v in ipairs({ "LineTarget", "LineJoining", "LineName", "LinePos", "LineTotal", "LineTier", "LinePrio", "LineState" }) do
    LocalPlayer:GetAttributeChangedSignal(v):Connect(refresh);
end;

task.spawn(function() -- Line: 355
    -- upvalues: script_Parent (copy), LocalPlayer (copy), u15 (ref), Status (copy)
    while true do
        repeat
            task.wait(0.4);
        until script_Parent.Visible and LocalPlayer:GetAttribute("LineJoining") ~= nil;

        u15 = u15 + 1;
        Status.Text = "JOINING" .. string.rep(".", u15 % 3 + 1);
    end;
end);
local CustomServerHandler = ReplicatedStorage:WaitForChild("Ranked"):WaitForChild("CustomServerHandler");
local u48 = false;

local function invoke(u49, u50) -- Line: 367
    -- upvalues: u48 (ref), Sound (copy), CustomServerHandler (copy)
    if u48 then
        return;
    end;

    u48 = true;
    Sound:Play();
    task.spawn(function() -- Line: 371
        -- upvalues: CustomServerHandler (ref), u49 (copy), u48 (ref), u50 (copy)
        local success, result = pcall(CustomServerHandler.InvokeServer, CustomServerHandler, {
            Action = u49
        });
        u48 = false;

        if u50 then
            if success then
                if type(result) == "table" then
                    success = result.ok == true;
                else
                    success = false;
                end;
            end;

            u50(success);
        end;
    end);
end;

Leave.Activated:Connect(function() -- Line: 378
    -- upvalues: u48 (ref), u12 (ref), u10 (ref), LocalPlayer (copy), hide (copy), refresh (copy), Sound (copy), CustomServerHandler (copy)
    if u48 or (u12 or (not u10 or LocalPlayer:GetAttribute("LineJoining") ~= nil)) then
        return;
    end;

    hide(false);

    local function u52(p51) -- Line: 381
        -- upvalues: refresh (ref)
        if not p51 then
            refresh();
        end;
    end;

    if u48 then
        return;
    end;

    u48 = true;
    Sound:Play();
    local u53 = "LeaveLine";
    task.spawn(function() -- Line: 371
        -- upvalues: CustomServerHandler (ref), u53 (copy), u48 (ref), u52 (copy)
        local success, result = pcall(CustomServerHandler.InvokeServer, CustomServerHandler, {
            Action = u53
        });
        u48 = false;

        if u52 then
            if success then
                if type(result) == "table" then
                    success = result.ok == true;
                else
                    success = false;
                end;
            end;

            u52(success);
        end;
    end);
end);
Skip.Activated:Connect(function() -- Line: 386
    -- upvalues: u12 (ref), u10 (ref), u48 (ref), Sound (copy), CustomServerHandler (copy)
    if u12 or not u10 then
        return;
    end;

    if u48 then
        return;
    end;

    u48 = true;
    Sound:Play();
    local u54 = "LinePriority";
    local u55 = nil;
    task.spawn(function() -- Line: 371
        -- upvalues: CustomServerHandler (ref), u54 (copy), u48 (ref), u55 (copy)
        local success, result = pcall(CustomServerHandler.InvokeServer, CustomServerHandler, {
            Action = u54
        });
        u48 = false;

        if u55 then
            if success then
                if type(result) == "table" then
                    success = result.ok == true;
                else
                    success = false;
                end;
            end;

            u55(success);
        end;
    end);
end);
script_Parent.Visible = false;
applyAlpha(1);
refresh();