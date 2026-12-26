-- LocalScript: MobileControlsClient
-- Path: ReplicatedStorage/RaceGame/Gui/MobileControls/MobileControlsClient

-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local TweenService = game:GetService("TweenService");
local KartShared = RaceGame:WaitForChild("KartShared");
local Controls = require(KartShared:WaitForChild("Controls"));
local RaceHud = require(KartShared:WaitForChild("RaceHud"));
local u1 = {
    Drift = {
        Size = 1.1,
        Offset = Vector2.zero
    },
    Ability = {
        Size = 1,
        Offset = Vector2.new(-1.25, -0.3)
    }
};
local script_Parent = script.Parent;
local Look = script_Parent:WaitForChild("Look");
local Press = script_Parent:WaitForChild("Press");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
RaceHud.withRest(Look);

local function tween(p2, p3, p4, p5) -- Line: 35
    -- upvalues: TweenService (copy)
    local v6 = TweenService:Create(p2, TweenInfo.new(p3, p5 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), p4);
    v6:Play();

    return v6;
end;

local u7 = {};

for i in u1 do
    local v8 = Look:WaitForChild(i);
    local v9 = i;
    local v10 = {};

    for _, child in v8:GetChildren() do
        if child:IsA("ImageLabel") then
            v10[child.Name] = child;
            child.ImageTransparency = 1;
        end;
    end;

    u7[v9] = {
        icon = nil,
        shown = false,
        waiting = false,
        finger = nil,
        turn = 0,
        face = v8,
        icons = v10,
        press = Press:WaitForChild(v9),
        pop = v8:WaitForChild("Pop"),
        flash = v8:WaitForChild("Flash")
    };
end;

local function findJump() -- Line: 65
    -- upvalues: PlayerGui (copy)
    local TouchGui = PlayerGui:FindFirstChild("TouchGui");

    if TouchGui then
        TouchGui = TouchGui:FindFirstChild("TouchControlFrame");
    end;

    if TouchGui then
        TouchGui = TouchGui:FindFirstChild("JumpButton");
    end;

    return TouchGui;
end;

local HUD = PlayerGui:WaitForChild("MoneyHUD"):WaitForChild("HUD");
local ScreenScale = HUD:WaitForChild("ScreenScale");
local Icon = HUD:WaitForChild("Icon");
local u11 = Icon.Position.Y.Offset - Icon.Size.Y.Offset / 2;

local function overMoney() -- Line: 75
    -- upvalues: HUD (copy), u11 (copy), ScreenScale (copy), Press (copy)
    return HUD.AbsolutePosition.Y + u11 * ScreenScale.Scale - Press.AbsolutePosition.Y;
end;

local function layOut() -- Line: 79
    -- upvalues: PlayerGui (copy), Press (copy), u1 (copy), HUD (copy), u11 (copy), ScreenScale (copy), u7 (copy)
    local TouchGui = PlayerGui:FindFirstChild("TouchGui");

    if TouchGui then
        TouchGui = TouchGui:FindFirstChild("TouchControlFrame");
    end;

    if TouchGui then
        TouchGui = TouchGui:FindFirstChild("JumpButton");
    end;

    local v12, v13;

    if TouchGui and TouchGui.AbsoluteSize.X > 0 then
        v12 = TouchGui.AbsoluteSize.X;
        v13 = TouchGui.AbsolutePosition + TouchGui.AbsoluteSize / 2 - Press.AbsolutePosition;
    else
        local AbsoluteSize = Press.AbsoluteSize;
        local v14 = math.min(AbsoluteSize.X, AbsoluteSize.Y) <= 500;
        v12 = v14 and 70 or 120;
        local v15;

        if v14 then
            v15 = Vector2.new(95, 90);
        else
            v15 = Vector2.new(170, 210);
        end;

        v13 = AbsoluteSize - v15 + Vector2.one * v12 / 2;
    end;

    local v16 = 0;

    for _, v in u1 do
        v16 = math.max(v16, (v.Offset.Y + v.Size / 2) * v12);
    end;

    local Vector2_new_ret = Vector2.new(v13.X, (math.min(v13.Y, HUD.AbsolutePosition.Y + u11 * ScreenScale.Scale - Press.AbsolutePosition.Y - 0.12 * v12 - v16)));

    for i, v in u1 do
        local v17 = Vector2_new_ret + v.Offset * v12;
        local v18 = v;

        for _, v2 in { u7[i].face, u7[i].press } do
            v2.Position = UDim2.fromOffset(v17.X, v17.Y);
            v2.Size = UDim2.fromOffset(v12 * v18.Size, v12 * v18.Size);
        end;
    end;
end;

local u19 = nil;

local function watchJump() -- Line: 106
    -- upvalues: PlayerGui (copy), u19 (ref), layOut (copy)
    local TouchGui = PlayerGui:FindFirstChild("TouchGui");

    if TouchGui then
        TouchGui = TouchGui:FindFirstChild("TouchControlFrame");
    end;

    if TouchGui then
        TouchGui = TouchGui:FindFirstChild("JumpButton");
    end;

    if TouchGui and TouchGui ~= u19 then
        u19 = TouchGui;
        TouchGui:GetPropertyChangedSignal("AbsolutePosition"):Connect(layOut);
        TouchGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(layOut);
    end;

    layOut();
end;

PlayerGui.DescendantAdded:Connect(function(p20) -- Line: 115
    -- upvalues: watchJump (copy)
    if p20.Name == "JumpButton" then
        task.defer(watchJump);
    end;
end);
Press:GetPropertyChangedSignal("AbsoluteSize"):Connect(layOut);
HUD:GetPropertyChangedSignal("AbsolutePosition"):Connect(layOut);
HUD:GetPropertyChangedSignal("AbsoluteSize"):Connect(layOut);
watchJump();

local function resting(p21) -- Line: 125
    return p21.waiting and 0.8 or (p21.finger and 0 or 0.5);
end;

local function flash(p22) -- Line: 129
    -- upvalues: TweenService (copy)
    p22.flash.BackgroundTransparency = 0.15;
    TweenService:Create(p22.flash, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1
    }):Play();
end;

local function letGo(p23) -- Line: 134
    -- upvalues: u7 (copy), Controls (copy), TweenService (copy)
    local v24 = u7[p23];

    if v24.finger then
        v24.finger = nil;
        Controls.touch(p23, false);

        if v24.shown then
            TweenService:Create(v24.pop, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
            local v25 = {
                ImageTransparency = v24.waiting and 0.8 or (v24.finger and 0 or 0.5)
            };
            TweenService:Create(v24.icons[v24.icon], TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v25):Play();
        end;
    end;
end;

local function set(p26, p27, p28) -- Line: 146
    -- upvalues: u7 (copy), letGo (copy), TweenService (copy)
    local u29 = u7[p26];

    if u29.icon == p27 and u29.waiting == (p28 == true) then
        return;
    end;

    local icon = u29.icon;
    local v30 = u29.icon ~= p27;
    u29.waiting = p28 == true;
    u29.icon = p27;
    local v31;

    if p27 == nil then
        v31 = false;
    else
        v31 = not u29.waiting;
    end;

    u29.press.Visible = v31;

    if p27 then
        if not u29.shown then
            u29.shown = true;
            u29.turn = u29.turn + 1;
            u29.face.Visible = true;
            u29.pop.Scale = 0.6;
            TweenService:Create(u29.pop, TweenInfo.new(0.32, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
            TweenService:Create(u29.face, TweenInfo.new(0.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ImageTransparency = 0
            }):Play();
        end;

        for i, v in u29.icons do
            if i ~= p27 then
                TweenService:Create(v, TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    ImageTransparency = 1
                }):Play();
            end;
        end;

        local v32 = {
            ImageTransparency = u29.waiting and 0.8 or (u29.finger and 0 or 0.5)
        };
        TweenService:Create(u29.icons[p27], TweenInfo.new(v30 and 0 or 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v32):Play();

        if v30 then
            u29.flash.BackgroundTransparency = 0.15;
            TweenService:Create(u29.flash, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 1
            }):Play();
        end;

        return;
    end;

    u29.shown = false;
    letGo(p26);
    u29.turn = u29.turn + 1;
    local turn = u29.turn;
    u29.flash.BackgroundTransparency = 1;
    TweenService:Create(u29.icons[icon], TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ImageTransparency = 1
    }):Play();
    TweenService:Create(u29.pop, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = 0.6
    }):Play();
    local v33 = TweenService:Create(u29.face, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ImageTransparency = 1
    });
    v33:Play();
    v33.Completed:Once(function() -- Line: 163
        -- upvalues: u29 (copy), turn (copy)
        if u29.turn == turn then
            u29.face.Visible = false;
        end;
    end);
end;

for i, v in u7 do
    v.press.InputBegan:Connect(function(u34) -- Line: 190
        -- upvalues: v (copy), TweenService (copy), letGo (copy), i (copy), Controls (copy)
        local UserInputType = u34.UserInputType;

        if not ((UserInputType == Enum.UserInputType.Touch or UserInputType == Enum.UserInputType.MouseButton1) and (u34.UserInputState == Enum.UserInputState.Begin and not (v.finger or (not v.shown or v.waiting)))) then
            return;
        end;

        v.finger = u34;
        TweenService:Create(v.pop, TweenInfo.new(0.06, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Scale = 0.9
        }):Play();
        TweenService:Create(v.icons[v.icon], TweenInfo.new(0.06, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageTransparency = 0
        }):Play();
        local u35 = nil;
        u35 = u34:GetPropertyChangedSignal("UserInputState"):Connect(function() -- Line: 201
            -- upvalues: u34 (copy), u35 (ref), v (ref), letGo (ref), i (ref)
            local UserInputState = u34.UserInputState;

            if UserInputState == Enum.UserInputState.End or UserInputState == Enum.UserInputState.Cancel then
                u35:Disconnect();

                if v.finger == u34 then
                    letGo(i);
                end;
            end;
        end);

        if i == "Ability" then
            Controls.useItem();
        else
            Controls.touch(i, true);
        end;
    end);
end;

local function refresh() -- Line: 218
    -- upvalues: Controls (copy), set (copy)
    local v36 = Controls.scheme() == "Touch";
    local v37 = not v36 and {} or Controls.available();
    local v38 = v36 and (Controls.driving and not Controls.menu) and Controls.item() == "Wait";
    set("Drift", v37.Drift and "Icon" or nil);
    set("Ability", v37.Throw and "Throw" or ((v37.Use or v38) and "Use" or nil), v38);
end;

local function setThumbstick() -- Line: 226
    -- upvalues: GuiService (copy), RaceHud (copy)
    task.defer(function() -- Line: 227
        -- upvalues: GuiService (ref), RaceHud (ref)
        GuiService.TouchControlsEnabled = not RaceHud.done();
    end);
end;

RaceHud.Changed:Connect(setThumbstick);
LocalPlayer:GetAttributeChangedSignal("InRace"):Connect(setThumbstick);
workspace:GetAttributeChangedSignal("RaceState"):Connect(setThumbstick);
task.spawn(function() -- Line: 235
    -- upvalues: u7 (copy), ContentProvider (copy)
    local v39 = {};

    for _, v in u7 do
        table.insert(v39, v.face);

        for _, v2 in v.icons do
            table.insert(v39, v2);
        end;
    end;

    pcall(ContentProvider.PreloadAsync, ContentProvider, v39);
end);
Controls.Changed:Connect(refresh);
refresh();