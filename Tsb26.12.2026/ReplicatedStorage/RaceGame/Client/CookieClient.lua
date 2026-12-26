-- LocalScript: CookieClient
-- Path: ReplicatedStorage/RaceGame/Client/CookieClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local KartShared = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame"):WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local Targeting = require(KartShared:WaitForChild("Targeting"));
local RiderAnims = require(KartShared:WaitForChild("RiderAnims"));
local VfxPlayer = require(KartShared:WaitForChild("VfxPlayer"));
local EffectBudget = require(KartShared:WaitForChild("EffectBudget"));
local ItemUse = require(KartShared:WaitForChild("ItemUse"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local CookieEvent = KartShared:WaitForChild("CookieEvent");
local LocalPlayer = Players.LocalPlayer;
local Karts = workspace:WaitForChild("Karts");
local CFrame_new_ret = CFrame.new(0, -0.15, -0.65);

local function serverNow() -- Line: 25
    return workspace:GetServerTimeNow();
end;

local function kartOf(p1) -- Line: 29
    -- upvalues: Karts (copy)
    for _, child in Karts:GetChildren() do
        if child:GetAttribute("OwnerUserId") == p1 then
            return child;
        end;
    end;

    return nil;
end;

local u2 = {};

local function eaten(p3) -- Line: 40
    -- upvalues: u2 (copy), VfxPlayer (copy), CFrame_new_ret (copy)
    local v4 = u2[p3];

    if not v4 or v4.eaten then
        return;
    end;

    v4.eaten = true;
    v4.cube.LocalTransparencyModifier = 1;
    local Parent = p3.Parent;
    local v5 = p3:IsDescendantOf(workspace);

    if v5 then
        if Parent then
            Parent = Parent:FindFirstChild("Head");
        end;
    else
        Parent = v5;
    end;

    if Parent then
        VfxPlayer.play("CookieCrumbs", Parent, CFrame_new_ret);
    end;
end;

local function eat(p6, p7) -- Line: 54
    -- upvalues: u2 (copy), KartConfig (copy), KartSfx (copy), eaten (copy)
    local v8 = u2[p6];

    if not v8 or v8.eating then
        return;
    end;

    v8.eating = true;
    local v9 = p7 + KartConfig.CookieEatTime - workspace:GetServerTimeNow();

    if v9 < -0.3 then
        v8.eaten = true;
        v8.cube.LocalTransparencyModifier = 1;

        return;
    end;

    local Parent = p6.Parent;
    local v10 = p6:IsDescendantOf(workspace);

    if v10 then
        if Parent then
            Parent = Parent:FindFirstChild("Head");
        end;
    else
        Parent = v10;
    end;

    if Parent then
        local play = KartSfx.play;
        local v11 = {};
        local v12 = workspace:GetServerTimeNow() - p7;
        v11.skip = math.max(v12, 0);
        v8.sound = play("CookieEat", Parent, v11);
    end;

    task.delay(math.max(v9, 0), eaten, p6);
end;

local function tryEat(u13) -- Line: 74
    -- upvalues: u2 (copy), LocalPlayer (copy), kartOf (copy), CookieEvent (copy), RiderAnims (copy), eaten (copy), eat (copy)
    local v14 = u2[u13];

    if not (v14 and (not v14.eating and u13.Parent == LocalPlayer.Character)) then
        return;
    end;

    local v15 = kartOf(LocalPlayer.UserId);

    if not v15 or v15:GetAttribute("Boulder") then
        return;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();
    CookieEvent:FireServer(ServerTimeNow);
    RiderAnims.eat(function() -- Line: 85
        -- upvalues: eaten (ref), u13 (copy)
        eaten(u13);
    end);
    eat(u13, ServerTimeNow);
end;

local function trackCookie(u16) -- Line: 91
    -- upvalues: u2 (copy), eat (copy), tryEat (copy)
    if not u16:IsA("Tool") or u2[u16] then
        return;
    end;

    local Cube = u16:WaitForChild("Cube", 10);

    if not (Cube and (not u2[u16] and u16:IsDescendantOf(game))) then
        return;
    end;

    u2[u16] = {
        eating = false,
        eaten = false,
        cube = Cube
    };
    u16.AncestryChanged:Connect(function() -- Line: 100
        -- upvalues: u16 (copy), u2 (ref)
        if not u16:IsDescendantOf(game) then
            local v17 = u2[u16];

            if v17 and (v17.sound and not v17.eaten) then
                v17.sound:Destroy();
            end;

            u2[u16] = nil;
        end;
    end);

    local function marked() -- Line: 109
        -- upvalues: u16 (copy), eat (ref)
        local Attribute = u16:GetAttribute("CrushStart");

        if Attribute then
            eat(u16, Attribute);
        end;
    end;

    u16:GetAttributeChangedSignal("CrushStart"):Connect(marked);
    local Attribute = u16:GetAttribute("CrushStart");

    if Attribute then
        eat(u16, Attribute);
    end;

    u16.Activated:Connect(function() -- Line: 117
        -- upvalues: tryEat (ref), u16 (copy)
        tryEat(u16);
    end);
end;

CollectionService:GetInstanceAddedSignal("Cookie"):Connect(function(p18) -- Line: 122
    -- upvalues: trackCookie (copy)
    task.spawn(trackCookie, p18);
end);

for _, v in CollectionService:GetTagged("Cookie") do
    task.spawn(trackCookie, v);
end;

function ItemUse.handlers.Cookie(p19) -- Line: 129
    -- upvalues: u2 (copy), tryEat (copy)
    if not u2[p19] then
        return false;
    end;

    tryEat(p19);

    return true;
end;

local Folder = Instance.new("Folder");
Folder.Name = "CookieEffects";
Folder.Parent = workspace;

local function glow(u20, u21) -- Line: 141
    -- upvalues: Targeting (copy), Folder (copy), KartConfig (copy), RunService (copy)
    local u22 = {};
    local v23 = Targeting.riderOf(u20);
    local v24 = {};

    if not v23 or v23:IsDescendantOf(u20) then
        v23 = false;
    end;

    v24[1], v24[2] = u20, v23;

    for _, v in v24 do
        if v then
            local Highlight = Instance.new("Highlight");
            Highlight.Name = "CookieGlow";
            Highlight.Adornee = v;
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillColor = Color3.new(1, 1, 1);
            Highlight.FillTransparency = 1;
            Highlight.OutlineTransparency = 1;
            Highlight.Parent = Folder;
            table.insert(u22, Highlight);
        end;
    end;

    local CookieGlow = KartConfig.CookieGlow;
    local os_clock_ret = os.clock();
    local u25 = nil;
    u25 = RunService.RenderStepped:Connect(function() -- Line: 160
        -- upvalues: os_clock_ret (copy), CookieGlow (copy), u20 (copy), u25 (ref), u22 (copy), u21 (copy)
        local v26 = (os.clock() - os_clock_ret) / CookieGlow.Time;

        if v26 < 1 and u20.Parent then
            for _, v in u22 do
                v.FillTransparency = 1 - CookieGlow.Strength * u21 * (1 - v26) * (1 - v26);
            end;

            return;
        end;

        u25:Disconnect();

        for _, v in u22 do
            v:Destroy();
        end;
    end);
end;

local function kickIn(p27, p28) -- Line: 175
    -- upvalues: EffectBudget (copy), KartConfig (copy), LocalPlayer (copy), glow (copy)
    local Root = p27:FindFirstChild("Root");

    if not (Root and (p27:GetAttribute("CookieStart") == p28 and EffectBudget.near(Root.Position, KartConfig.EffectRange))) then
        return;
    end;

    local v29;

    if p27:GetAttribute("OwnerUserId") == LocalPlayer.UserId then
        v29 = KartConfig.CookieLook.Own;
    else
        v29 = KartConfig.CookieLook.Others;
    end;

    glow(p27, v29);
end;

Karts.ChildAdded:Connect(function(u30) -- Line: 184, Name: watchKart
    -- upvalues: kickIn (copy)
    local function check() -- Line: 185
        -- upvalues: u30 (copy), kickIn (ref)
        local Attribute = u30:GetAttribute("CookieStart");
        local v31;

        if Attribute then
            v31 = Attribute - workspace:GetServerTimeNow();
        else
            v31 = Attribute;
        end;

        if v31 and v31 > -0.3 then
            task.delay(math.max(v31, 0), kickIn, u30, Attribute);
        end;
    end;

    u30:GetAttributeChangedSignal("CookieStart"):Connect(check);
    local Attribute = u30:GetAttribute("CookieStart");
    local v32;

    if Attribute then
        v32 = Attribute - workspace:GetServerTimeNow();
    else
        v32 = Attribute;
    end;

    if v32 and v32 > -0.3 then
        task.delay(math.max(v32, 0), kickIn, u30, Attribute);
    end;
end);

for _, child in Karts:GetChildren() do
    child:GetAttributeChangedSignal("CookieStart"):Connect(function() -- Line: 185, Name: check
        -- upvalues: child (copy), kickIn (copy)
        local Attribute = child:GetAttribute("CookieStart");
        local v33;

        if Attribute then
            v33 = Attribute - workspace:GetServerTimeNow();
        else
            v33 = Attribute;
        end;

        if v33 and v33 > -0.3 then
            task.delay(math.max(v33, 0), kickIn, child, Attribute);
        end;
    end);
    local Attribute = child:GetAttribute("CookieStart");
    local v34;

    if Attribute then
        v34 = Attribute - workspace:GetServerTimeNow();
    else
        v34 = Attribute;
    end;

    if v34 and v34 > -0.3 then
        task.delay(math.max(v34, 0), kickIn, child, Attribute);
    end;
end;