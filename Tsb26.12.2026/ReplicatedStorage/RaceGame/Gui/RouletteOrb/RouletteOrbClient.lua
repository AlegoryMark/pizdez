-- LocalScript: RouletteOrbClient
-- Path: ReplicatedStorage/RaceGame/Gui/RouletteOrb/RouletteOrbClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local SoundService = game:GetService("SoundService");
local ContentProvider = game:GetService("ContentProvider");
local KartShared = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame"):WaitForChild("KartShared");
local Controls = require(KartShared:WaitForChild("Controls"));
local ItemCatalog = require(KartShared:WaitForChild("ItemCatalog"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local RaceHud = require(KartShared:WaitForChild("RaceHud"));
local ItemBoxEvent = KartShared:WaitForChild("ItemBoxEvent");
local Color3_new_ret = Color3.new(0, 0, 0);
local Color3_new_ret2 = Color3.new(1, 1, 1);
local Vector2_new_ret = Vector2.new(0.5, 0.5);
local script_Parent = script.Parent;
local Root = script_Parent:WaitForChild("Root");
local Pop = Root:WaitForChild("Pop");
local Orb = Root:WaitForChild("Orb");
local Window = Orb:WaitForChild("Window");
local Tick = script_Parent:WaitForChild("Tick");
local PlaybackSpeed = Tick.PlaybackSpeed;
local Used = script_Parent:WaitForChild("Used");
RaceHud.withRest(Root, 2);
local u1 = {
    Window:WaitForChild("Cell" .. 1),
    Window:WaitForChild("Cell" .. 2),
    Window:WaitForChild("Cell" .. 3),
    Window:WaitForChild("Cell" .. 4),
    Window:WaitForChild("Cell" .. 5)
};
local Thickness = u1[1].Icon.Label:WaitForChild("UIStroke").Thickness;
local u2 = {};
local u3 = {};

for _, v in u1 do
    u2[v] = {};
    local Item = v.Icon:WaitForChild("Item");
    Item.Visible = false;
    local v4 = v;

    for _, v2 in ItemCatalog.items do
        if v2.icon ~= "" then
            local v5 = Item:Clone();
            v5.Name = "Item_" .. v2.id;
            v5.Image = v2.icon;
            local v6;

            if typeof(v2.iconCentre) == "Vector2" then
                v6 = v2.iconCentre;
            else
                v6 = Vector2_new_ret;
            end;

            v5.Position = UDim2.fromScale(0.5 + (0.5 - v6.X) * v5.Size.X.Scale, 0.5 + (0.5 - v6.Y) * v5.Size.Y.Scale);
            v5.ImageTransparency = 1;
            v5.Visible = true;
            v5.Parent = v4.Icon;
            u2[v4][v2.id] = v5;
        end;
    end;
end;

local u7 = {};
local LocalPlayer = Players.LocalPlayer;
task.spawn(function() -- Line: 86
    -- upvalues: ItemCatalog (copy), ContentProvider (copy)
    local v8 = {};

    for _, v in ItemCatalog.items do
        if v.icon ~= "" then
            table.insert(v8, v.icon);
        end;
    end;

    ContentProvider:PreloadAsync(v8);
end);
local u9 = "hidden";
local u10 = {};
local u11 = 0;
local u12 = nil;
local u13 = {};
local u14 = 0;
local u15 = 0;
local u16 = 1;
local u17 = 1;
local u18 = nil;
local u19 = 0;
local u20 = 0;
local u21 = 0;
local u22 = 0;
local Vector2_zero = Vector2.zero;

local function tween(p23, p24, p25, p26, p27) -- Line: 111
    -- upvalues: TweenService (copy)
    local v28 = TweenService:Create(p23, TweenInfo.new(p24, p25, p26), p27);
    v28:Play();

    return v28;
end;

local function setItem(p29, p30) -- Line: 117
    -- upvalues: ItemCatalog (copy), u2 (copy), u3 (copy)
    if p30 then
        p30 = ItemCatalog.byId[p30];
    end;

    local v31;

    if p30 then
        v31 = u2[p29][p30.id];
    else
        v31 = p30;
    end;

    for _, v in u2[p29] do
        if v ~= v31 then
            v.ImageTransparency = 1;
        end;
    end;

    u3[p29] = v31;
    local Label = p29.Icon:FindFirstChild("Label");

    if Label then
        Label.Text = not p30 and "" or p30.short;
        local v32;

        if p30 == nil then
            v32 = false;
        else
            v32 = not v31;
        end;

        Label.Visible = v32;
    end;
end;

local function fadeAt(p33) -- Line: 133
    -- upvalues: u22 (ref)
    local v34 = u22 * 0.26 + 0.16;
    local v35 = (math.abs(p33) - v34) / (u22 * 0.29 + 0.46 - v34);

    return math.clamp(v35, 0, 1);
end;

local function render(p36) -- Line: 139
    -- upvalues: u14 (ref), u1 (copy), Vector2_zero (ref), u13 (copy), setItem (copy), u10 (copy), u22 (ref), u3 (copy)
    u14 = p36;
    local v37 = math.floor(p36) - 2;

    for i = v37, v37 + 4 do
        local v38 = u1[i % #u1 + 1];
        v38.Position = UDim2.fromScale(0.5 + (i - p36 - 0.5) * 0.78 + Vector2_zero.X, Vector2_zero.Y);

        if u13[v38] ~= i then
            u13[v38] = i;
            setItem(v38, u10[i]);
        end;

        local v39 = u22 * 0.26 + 0.16;
        local v40 = (math.abs((i - p36) * 0.78) - v39) / (u22 * 0.29 + 0.46 - v39);
        local math_clamp_ret = math.clamp(v40, 0, 1);
        local Label = v38.Icon:FindFirstChild("Label");
        local v41 = u3[v38];

        if Label then
            Label.TextTransparency = math_clamp_ret;
            local v42 = Label:FindFirstChildOfClass("UIStroke");

            if v42 then
                v42.Transparency = math_clamp_ret;
            end;
        end;

        local v43;

        if v41 then
            v41.ImageTransparency = math_clamp_ret;
            v43 = i;
        else
            v43 = i;
        end;
    end;
end;

local function newStrip(p44) -- Line: 164
    -- upvalues: ItemCatalog (copy), u11 (ref), u10 (copy), u13 (copy)
    local items = ItemCatalog.items;
    u11 = 33 - math.random(0, 4);
    local v45 = nil;

    for i = 0, 35 do
        local v46 = i;
        local v47 = nil;

        for i2 = 1, 20 do
            v47 = items[math.random(#items)].id;

            if v47 ~= v45 and (math.abs(v46 - u11) ~= 1 or v47 ~= p44) then
                break;
            end;

            local _ = i2;
        end;

        if v46 == u11 then
            v45 = p44;
        else
            v45 = v47;
        end;

        u10[v46] = v45;
    end;

    table.clear(u13);
end;

local function stopFlash() -- Line: 185
    -- upvalues: u7 (copy), u1 (copy), Color3_new_ret (copy), Thickness (copy), u2 (copy)
    for _, v in u7 do
        v:Cancel();
    end;

    table.clear(u7);

    for _, v in u1 do
        local Label = v.Icon.Label;
        Label.UIStroke.Color = Color3_new_ret;
        Label.UIStroke.Thickness = Thickness;
        Label.Flash.Scale = 1;

        for _, v2 in u2[v] do
            local Flash = v2:FindFirstChild("Flash");

            if Flash then
                Flash.Scale = 1;
            end;
        end;
    end;
end;

local function popPicture(p48) -- Line: 204
    -- upvalues: stopFlash (copy), TweenService (copy), u7 (copy)
    stopFlash();
    local Flash = p48:FindFirstChild("Flash");

    if not Flash then
        return;
    end;

    Flash.Scale = 1.25;
    local v49 = TweenService:Create(Flash, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    });
    table.insert(u7, v49);
    v49:Play();
end;

local function flashWord(p50) -- Line: 216
    -- upvalues: stopFlash (copy), Color3_new_ret2 (copy), Thickness (copy), u7 (copy), TweenService (copy), Color3_new_ret (copy)
    stopFlash();
    p50.UIStroke.Color = Color3_new_ret2;
    p50.UIStroke.Thickness = Thickness + 3;
    p50.Flash.Scale = 1.15;
    local TweenInfo_new_ret = TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    table.insert(u7, TweenService:Create(p50.UIStroke, TweenInfo_new_ret, {
        Color = Color3_new_ret,
        Thickness = Thickness
    }));
    local Flash = p50.Flash;
    local TweenInfo_new_ret2 = TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    table.insert(u7, TweenService:Create(Flash, TweenInfo_new_ret2, {
        Scale = 1
    }));

    for _, v in u7 do
        v:Play();
    end;
end;

local function echo(p51) -- Line: 229
    -- upvalues: u3 (copy), Orb (copy), Window (copy), Color3_new_ret2 (copy), TweenService (copy)
    local Label = p51.Icon:FindFirstChild("Label");
    local v52 = u3[p51];

    if v52 then
        Label = v52;
    elseif not (Label and Label.Visible) then
        Label = nil;
    end;

    local AbsoluteSize = Orb.AbsoluteSize;

    if not (Label and (AbsoluteSize.X > 0 and AbsoluteSize.Y > 0)) then
        return;
    end;

    local v53 = Label.AbsoluteSize / AbsoluteSize;
    local v54 = (Label.AbsolutePosition + Label.AbsoluteSize / 2 - Orb.AbsolutePosition) / AbsoluteSize;
    local u55 = Label:Clone();

    for _, child in u55:GetChildren() do
        child:Destroy();
    end;

    u55.Name = "Echo";
    u55.AnchorPoint = Vector2.new(0.5, 0.5);
    u55.Position = UDim2.fromScale(v54.X, v54.Y);
    u55.Size = UDim2.fromScale(v53.X, v53.Y);
    u55.ZIndex = Window.ZIndex - 1;
    local v56;

    if u55:IsA("TextLabel") then
        u55.TextColor3 = Color3_new_ret2;
        u55.TextTransparency = 0;
        u55.TextStrokeTransparency = 1;
        v56 = {
            TextTransparency = 1
        };
    else
        u55.ImageTransparency = 0;
        v56 = {
            ImageTransparency = 1
        };
    end;

    local UIScale = Instance.new("UIScale");
    UIScale.Parent = u55;
    u55.Parent = Orb;
    TweenService:Create(UIScale, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = 1.8
    }):Play();
    TweenService:Create(u55, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.In), v56):Play();
    task.delay(0.65, function() -- Line: 263
        -- upvalues: u55 (copy)
        u55:Destroy();
    end);
end;

local function playTick() -- Line: 268
    -- upvalues: u19 (ref), Tick (copy), PlaybackSpeed (copy), u22 (ref), SoundService (copy)
    local os_clock_ret = os.clock();

    if os_clock_ret - u19 >= 0.045 then
        u19 = os_clock_ret;
        Tick.PlaybackSpeed = PlaybackSpeed * (u22 * 0.25 + 1);
        SoundService:PlayLocalSound(Tick);
    end;
end;

local function use() -- Line: 277
    -- upvalues: u9 (ref), u20 (ref), ItemBoxEvent (copy)
    if u9 == "ready" then
        u9 = "asking";
        u20 = os.clock();
        ItemBoxEvent:FireServer("Use");
    end;
end;

local function show() -- Line: 285
    -- upvalues: script_Parent (copy), u9 (ref), u21 (ref), Pop (copy), TweenService (copy)
    local Enabled = script_Parent.Enabled;

    if Enabled then
        if u9 == "hidden" then
            Enabled = false;
        else
            Enabled = u9 ~= "hiding";
        end;
    end;

    u21 = 0;

    if Enabled then
        return false;
    end;

    Pop.Scale = 0;
    script_Parent.Enabled = true;
    TweenService:Create(Pop, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();

    return true;
end;

local function hide() -- Line: 297
    -- upvalues: Controls (copy), u9 (ref), Pop (copy), TweenService (copy), script_Parent (copy), u12 (ref)
    Controls.offer("Use", nil);

    if u9 == "hidden" or u9 == "hiding" then
        return;
    end;

    u9 = "hiding";
    local v57 = TweenService:Create(Pop, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Scale = 0
    });
    v57:Play();
    v57.Completed:Once(function(p58) -- Line: 303
        -- upvalues: u9 (ref), script_Parent (ref), u12 (ref)
        if p58 == Enum.PlaybackState.Completed and u9 == "hiding" then
            script_Parent.Enabled = false;
            u9 = "hidden";
            u12 = nil;
        end;
    end);
end;

local function roll(p59, p60) -- Line: 313
    -- upvalues: ItemCatalog (copy), show (copy), stopFlash (copy), u12 (ref), newStrip (copy), u9 (ref), u15 (ref), u16 (ref), u17 (ref), u11 (ref), u18 (ref), u22 (ref), render (copy)
    if not ItemCatalog.byId[p59] then
        return;
    end;

    local v61 = show();
    stopFlash();
    u12 = p59;
    newStrip(p59);
    u9 = "rolling";
    local v62 = v61 and 0.22 or 0;
    u15 = os.clock() + v62;
    u16 = math.max((p60 or 2) - v62, 0.5);
    local math_floor_ret = math.floor(u16 * 30 / 4.5 + 0.5);
    local v63 = u11 - math.max(4, math_floor_ret);
    u17 = math.max(2, v63);
    u18 = nil;
    u22 = 1;
    render(u17);
end;

local function land() -- Line: 333
    -- upvalues: u9 (ref), u22 (ref), Vector2_zero (ref), render (copy), u11 (ref), u13 (copy), echo (copy), u3 (copy), popPicture (copy), flashWord (copy), KartSfx (copy), Controls (copy), use (copy)
    u9 = "ready";
    u22 = 0;
    Vector2_zero = Vector2.zero;
    render(u11);

    for i, v in u13 do
        if v == u11 then
            echo(i);

            if u3[i] then
                popPicture(u3[i]);
            else
                flashWord(i.Icon.Label);
            end;
        end;
    end;

    KartSfx.play("ItemRollDone");
    Controls.offer("Use", use);
end;

local function used() -- Line: 352
    -- upvalues: u9 (ref), u12 (ref), ItemCatalog (copy), Controls (copy), script_Parent (copy), Used (copy), hide (copy)
    if u9 ~= "asking" and u9 ~= "ready" then
        return;
    end;

    u9 = "using";
    local v64 = u12;
    local v65;

    if v64 then
        v65 = ItemCatalog.byId[v64];
    else
        v65 = v64;
    end;

    local v66;

    if v65 == nil or v65.throw == nil then
        v66 = false;
    else
        v66 = v65.throw ~= false;
    end;

    Controls.offer("Use", nil, v66);
    script_Parent:SetAttribute("Result", v64);
    Used:Fire(v64);
    hide();
end;

ItemBoxEvent.OnClientEvent:Connect(function(p67, p68, p69) -- Line: 365
    -- upvalues: roll (copy), used (copy), u9 (ref), u21 (ref), hide (copy)
    if p67 == "Roll" then
        roll(p68, p69);

        return;
    end;

    if p67 == "Used" then
        used();

        return;
    end;

    if p67 == "Denied" then
        if u9 == "asking" then
            u9 = "ready";
            u21 = 1;
        end;
    elseif p67 == "Clear" and u9 ~= "using" then
        hide();
    end;
end);
RunService.RenderStepped:Connect(function(p70) -- Line: 382
    -- upvalues: script_Parent (copy), u9 (ref), u15 (ref), u16 (ref), u22 (ref), Vector2_zero (ref), render (copy), u17 (ref), u11 (ref), u14 (ref), u18 (ref), u19 (ref), Tick (copy), PlaybackSpeed (copy), SoundService (copy), land (copy), u20 (ref), u21 (ref), Root (copy)
    if not script_Parent.Enabled then
        return;
    end;

    local os_clock_ret = os.clock();

    if u9 == "rolling" then
        if os_clock_ret < u15 then
            return;
        end;

        local math_min_ret = math.min(1, (os_clock_ret - u15) / u16);
        u22 = (1 - math_min_ret) ^ 3.5;
        Vector2_zero = Vector2.new(math.noise(os_clock_ret * 38, 0.37), math.noise(os_clock_ret * 38, 5.71)) * (u22 ^ 1.5 * 0.1);
        render(u17 + (u11 - u17) * (1 - (1 - math_min_ret) ^ 4.5));
        local math_floor_ret = math.floor(u14 + 0.5);

        if math_floor_ret ~= u18 then
            u18 = math_floor_ret;
            local os_clock_ret2 = os.clock();

            if os_clock_ret2 - u19 >= 0.045 then
                u19 = os_clock_ret2;
                Tick.PlaybackSpeed = PlaybackSpeed * (u22 * 0.25 + 1);
                SoundService:PlayLocalSound(Tick);
            end;
        end;

        if math_min_ret >= 1 then
            land();
        end;
    elseif u9 == "asking" and os_clock_ret - u20 > 2 then
        u9 = "ready";
    end;

    u21 = u21 * math.exp(-p70 * 5);
    Root.Position = UDim2.fromScale(math.sin(os_clock_ret * 55) * 0.04 * u21 + 0.5, 0.5);
end);
local StudsOffset = script_Parent.StudsOffset;
local u71 = nil;
local u72 = nil;

local function place() -- Line: 419
    -- upvalues: StudsOffset (copy), script_Parent (copy), u71 (ref), TweenService (copy)
    local v73 = StudsOffset;
    local Adornee = script_Parent.Adornee;
    local v74 = u71 and u71:GetAttribute("Boulder") and (u71:FindFirstChild("BoulderVisual") or u71:FindFirstChild("BoulderCollider"));

    if v74 and (v74:IsA("BasePart") and Adornee) then
        v73 = Vector3.new(-(v74.Size.X / 2 + script_Parent.Size.X.Scale / 2 + 0.9), v74.Position.Y - Adornee.Position.Y, StudsOffset.Z);
    end;

    TweenService:Create(script_Parent, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        StudsOffset = v73
    }):Play();
end;

local function attach(p75) -- Line: 435
    -- upvalues: script_Parent (copy)
    script_Parent.Adornee = p75:WaitForChild("HumanoidRootPart");
end;

LocalPlayer.CharacterAdded:Connect(attach);

if LocalPlayer.Character then
    task.spawn(attach, LocalPlayer.Character);
end;

local Karts = workspace:WaitForChild("Karts");
Karts.ChildAdded:Connect(function(p76) -- Line: 444, Name: watchKart
    -- upvalues: LocalPlayer (copy), u72 (ref), u71 (ref), place (copy)
    if p76:GetAttribute("OwnerUserId") ~= LocalPlayer.UserId then
        return;
    end;

    if u72 then
        u72:Disconnect();
    end;

    u71 = p76;
    u72 = p76:GetAttributeChangedSignal("Boulder"):Connect(place);
    place();
end);
Karts.ChildRemoved:Connect(function(p77) -- Line: 456
    -- upvalues: u71 (ref), place (copy)
    if p77 == u71 then
        u71 = nil;
        place();
    end;
end);

for _, child in Karts:GetChildren() do
    if child:GetAttribute("OwnerUserId") == LocalPlayer.UserId then
        if u72 then
            u72:Disconnect();
        end;

        u71 = child;
        u72 = child:GetAttributeChangedSignal("Boulder"):Connect(place);
        place();
    end;
end;