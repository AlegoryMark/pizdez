-- ModuleScript: Client
-- Path: ReplicatedStorage/ChristmasShop/Client

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local ContentProvider = game:GetService("ContentProvider");
local Debris = game:GetService("Debris");
local GuiService = game:GetService("GuiService");
local HttpService = game:GetService("HttpService");
local MarketplaceService = game:GetService("MarketplaceService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local Config = require(script_Parent:WaitForChild("Config"));
local Fx = script_Parent:WaitForChild("Fx");
local Buy = script_Parent:WaitForChild("Buy");
local Menu = Config.Menu;
local Fade = Config.Fade;
local LocalPlayer = Players.LocalPlayer;
local u1 = {};
local u2 = nil;
local u3 = nil;
local u4 = false;

local function parts() -- Line: 27
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;
    local v5;

    if Character then
        v5 = Character:FindFirstChild("HumanoidRootPart");
    else
        v5 = Character;
    end;

    local v6;

    if Character then
        v6 = Character:FindFirstChildOfClass("Humanoid");
    else
        v6 = Character;
    end;

    if v5 and (v6 and v6.Health > 0) then
        return Character, v5, v6;
    end;

    return nil;
end;

local function inZone(p7) -- Line: 37
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;
    local v8;

    if Character then
        v8 = Character:FindFirstChild("HumanoidRootPart");
    else
        v8 = Character;
    end;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if not (v8 and (Character and Character.Health > 0)) then
        v8 = nil;
    end;

    if not v8 then
        return false;
    end;

    local v9 = p7.CFrame:PointToObjectSpace(v8.Position);
    local v10 = p7.Size / 2;
    local v11;

    if math.abs(v9.X) <= v10.X and math.abs(v9.Y) <= v10.Y then
        v11 = math.abs(v9.Z) <= v10.Z;
    else
        v11 = false;
    end;

    return v11;
end;

local function sound(p12, p13) -- Line: 47
    -- upvalues: SoundService (copy)
    local Sound = Instance.new("Sound");
    Sound.SoundId = p12[1];
    Sound.Volume = p12[2];
    Sound.PlaybackSpeed = p13 or 1;
    Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
    Sound.Parent = SoundService;
    Sound.Ended:Once(function() -- Line: 54
        -- upvalues: Sound (copy)
        Sound:Destroy();
    end);
    task.delay(8, Sound.Destroy, Sound);
    Sound:Play();
end;

local function commas(p14) -- Line: 78
    local math_floor_ret = math.floor(p14);

    return tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
end;

local function glideTo(u15, u16, u17) -- Line: 83
    -- upvalues: LocalPlayer (copy), Config (copy), RunService (copy)
    local u18;

    if u17 then
        u18 = u17:FindFirstChild("HumanoidRootPart");
    else
        u17 = LocalPlayer.Character;
        u17 = u17;

        if u17 then
            u18 = u17:FindFirstChild("HumanoidRootPart");
        end;

        local v19;

        if u17 then
            v19 = u17:FindFirstChildOfClass("Humanoid");
        else
            v19 = u17;
        end;

        if not (u18 and (v19 and v19.Health > 0)) then
            u17 = nil;
            u18 = nil;
        end;
    end;

    if not u18 then
        return;
    end;

    local CFrame2 = u18.CFrame;
    local math_clamp_ret = math.clamp((u15.Position - CFrame2.Position).Magnitude / 14, 0.2, not u16 and 0.5 or Config.Give.Glide);
    local os_clock_ret = os.clock();
    local u20 = nil;
    u20 = RunService.PreSimulation:Connect(function() -- Line: 97
        -- upvalues: os_clock_ret (copy), math_clamp_ret (copy), u18 (ref), u17 (ref), u20 (ref), CFrame2 (copy), u15 (copy), u16 (copy)
        local v21 = (os.clock() - os_clock_ret) / math_clamp_ret;
        local math_clamp_ret2 = math.clamp(v21, 0, 1);

        if not (u18.Parent and u17:FindFirstChild("Freeze")) then
            u20:Disconnect();

            return;
        end;

        u18.CFrame = CFrame2:Lerp(u15, math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2));
        u18.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
        u18.AssemblyAngularVelocity = Vector3.new(0, 0, 0);

        if math_clamp_ret2 >= 1 and (u16 or 0) <= os.clock() - os_clock_ret then
            u20:Disconnect();
        end;
    end);
end;

local function mode() -- Line: 112
    -- upvalues: script_Parent (copy), LocalPlayer (copy), u4 (ref), Config (copy)
    return script_Parent:GetAttribute("Open") == true and (LocalPlayer:GetAttribute("ShopGiftsLeft") == 0 and "Owned" or (u4 and "Busy" or ((LocalPlayer:GetAttribute("Gingerbread") or 0) < Config.Price and "Short" or "Buy"))) or "Closed";
end;

local function lerp(p22, p23) -- Line: 125
    return p22[1] + (p22[2] - p22[1]) * p23;
end;

local function between(p24) -- Line: 129
    local math_random_ret = math.random();

    return p24[1] + (p24[2] - p24[1]) * math_random_ret;
end;

local function buildPops(u25, u26, p27) -- Line: 133
    -- upvalues: LocalPlayer (copy), RunService (copy), Menu (copy), sound (copy), TweenService (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "ChristmasShopFx";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.DisplayOrder = p27 or 5;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    local Frame = Instance.new("Frame");
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = ScreenGui;
    ScreenGui.Parent = LocalPlayer.PlayerGui;
    local u28 = {};
    local u29 = nil;

    local function spark(p30, p31, p32, p33, p34, p35) -- Line: 147
        -- upvalues: u25 (copy), Frame (copy), u28 (copy), u29 (ref), RunService (ref)
        local v36 = u25:Clone();
        v36.Name = "Gingerbread";
        v36.AnchorPoint = Vector2.new(0.5, 0.5);
        v36.Size = UDim2.fromOffset(p32, p32);
        v36.Rotation = math.random(0, 359);
        local v37 = p30 - Frame.AbsolutePosition;
        v36.Position = UDim2.fromOffset(v37.X, v37.Y);
        v36.Parent = Frame;
        table.insert(u28, {
            age = 0,
            image = v36,
            position = v37,
            velocity = p31,
            life = p33,
            gravity = p34,
            spin = p35
        });

        if u29 then
            return;
        end;

        u29 = RunService.RenderStepped:Connect(function(p38) -- Line: 160
            -- upvalues: u28 (ref), u29 (ref)
            for i = #u28, 1, -1 do
                local v39 = u28[i];
                v39.age = v39.age + p38;
                local v40 = v39.age / v39.life;
                local v41;

                if v40 >= 1 then
                    v39.image:Destroy();
                    table.remove(u28, i);
                    v41 = i;
                else
                    v39.velocity = v39.velocity + Vector2.new(0, v39.gravity * p38);
                    v39.position = v39.position + v39.velocity * p38;
                    v39.image.Position = UDim2.fromOffset(v39.position.X, v39.position.Y);
                    local image = v39.image;
                    image.Rotation = image.Rotation + v39.spin * p38;
                    v39.image.ImageTransparency = math.clamp((v40 - 0.5) / 0.5, 0, 1);
                    v41 = i;
                end;
            end;

            if #u28 == 0 then
                u29:Disconnect();
                u29 = nil;
            end;
        end);
    end;

    return {
        rattle = function(p42) -- Line: 184, Name: rattle
            -- upvalues: Menu (ref), sound (ref)
            local Rattle = Menu.Rattle;
            local v43 = {};
            local v44 = Rattle.Ids[math.random(#Rattle.Ids)];
            local Volume = Rattle.Volume;
            v43[1], v43[2] = v44, Volume[1] + (Volume[2] - Volume[1]) * p42;
            local Pitch = Rattle.Pitch;
            sound(v43, Pitch[1] + (Pitch[2] - Pitch[1]) * p42 + (math.random() * 2 - 1) * Rattle.Jitter);
        end,

        sprinkle = function(p45, p46) -- Line: 188, Name: sprinkle
            -- upvalues: Menu (ref), u26 (copy), spark (copy)
            local Sprinkle = Menu.Sprinkle;
            local Scale = u26.Scale;
            local AbsolutePosition = p45.AbsolutePosition;
            local AbsoluteSize = p45.AbsoluteSize;
            local Vector2_new_ret = Vector2.new(AbsolutePosition.X + AbsoluteSize.X * p46, AbsolutePosition.Y + AbsoluteSize.Y * (0.2 + 0.6 * math.random()));
            local Vector2_new = Vector2.new;
            local v47 = (math.random() * 2 - 1) * Sprinkle.Side;
            local Up = Sprinkle.Up;
            local math_random_ret = math.random();
            local v48 = Vector2_new(v47, -(Up[1] + (Up[2] - Up[1]) * math_random_ret)) * Scale;
            local Size = Sprinkle.Size;
            local math_random_ret2 = math.random();
            local v49 = (Size[1] + (Size[2] - Size[1]) * math_random_ret2) * Scale;
            local Life = Sprinkle.Life;
            local math_random_ret3 = math.random();
            spark(Vector2_new_ret, v48, v49, Life[1] + (Life[2] - Life[1]) * math_random_ret3, Sprinkle.Gravity * Scale, (math.random() * 2 - 1) * 360);
        end,

        burst = function(p50, p51) -- Line: 195, Name: burst
            -- upvalues: Menu (ref), u26 (copy), sound (ref), Frame (copy), TweenService (ref), spark (copy)
            local Burst = Menu.Burst;
            local Scale = u26.Scale;
            local Sound = Burst.Sound;
            local Speed = Burst.Speed;
            local math_random_ret = math.random();
            sound(Sound, Speed[1] + (Speed[2] - Speed[1]) * math_random_ret);
            local v52 = p50 - Frame.AbsolutePosition;
            local Frame2 = Instance.new("Frame");
            Frame2.BorderSizePixel = 0;
            Frame2.BackgroundColor3 = Color3.new(1, 1, 1);
            Frame2.BackgroundTransparency = 0.35;
            Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
            Frame2.Position = UDim2.fromOffset(v52.X, v52.Y);
            Frame2.Size = UDim2.fromOffset(p51.X, p51.Y);
            Frame2.Parent = Frame;
            TweenService:Create(Frame2, TweenInfo.new(Burst.Flash, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(p51.X + Burst.Grow * Scale, p51.Y + Burst.Grow * Scale)
            }):Play();
            task.delay(Burst.Flash, Frame2.Destroy, Frame2);

            for i = 1, Burst.Count do
                local v53 = math.random() * 3.141592653589793 * 2;
                local Vector2_new_ret = Vector2.new(math.cos(v53), (math.sin(v53)));
                local Velocity = Burst.Velocity;
                local math_random_ret2 = math.random();
                local v54 = (Vector2_new_ret * (Velocity[1] + (Velocity[2] - Velocity[1]) * math_random_ret2) - Vector2.new(0, Burst.Up)) * Scale;
                local v55 = p50 + Vector2.new((math.random() - 0.5) * p51.X * 0.6, (math.random() - 0.5) * p51.Y * 0.4);
                local Size = Burst.Size;
                local math_random_ret3 = math.random();
                local v56 = (Size[1] + (Size[2] - Size[1]) * math_random_ret3) * Scale;
                local Life = Burst.Life;
                local math_random_ret4 = math.random();
                spark(v55, v54, v56, Life[1] + (Life[2] - Life[1]) * math_random_ret4, Burst.Gravity * Scale, (math.random() * 2 - 1) * Burst.Spin);
                local _ = i;
            end;
        end
    };
end;

local function holdButton(u57, u58, u59, u60) -- Line: 223
    -- upvalues: RunService (copy), Menu (copy), UserInputService (copy), GuiService (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Fill";
    Frame.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromScale(0, 1);
    Frame.ZIndex = 0;
    Frame.Visible = false;
    Frame.Parent = u57;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Edge";
    Frame2.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame2.BorderSizePixel = 0;
    Frame2.AnchorPoint = Vector2.new(1, 0);
    Frame2.Position = UDim2.fromScale(1, 0);
    Frame2.Size = UDim2.new(0, 2, 1, 0);
    Frame2.Parent = Frame;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Name = "HoldGlow";
    UIStroke.Color = Color3.new(1, 1, 1);
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Thickness = 0;
    UIStroke.Enabled = false;
    UIStroke.Parent = u57;
    local u61 = nil;

    local function stopHold() -- Line: 248
        -- upvalues: u61 (ref), Frame (copy), UIStroke (copy), u57 (copy)
        if not u61 then
            return;
        end;

        u61.connection:Disconnect();
        u61 = nil;
        Frame.Visible = false;
        UIStroke.Enabled = false;
        UIStroke.Thickness = 0;
        u57.Rotation = 0;
    end;

    local function begin(p62) -- Line: 259
        -- upvalues: u61 (ref), u59 (copy), Frame (copy), UIStroke (copy), RunService (ref), Menu (ref), Frame2 (copy), u57 (copy), u58 (copy), u60 (copy)
        if u61 or not u59() then
            return;
        end;

        local os_clock_ret = os.clock();
        local u63 = 0;
        local u64 = math.random() * 100;
        local u65 = 0;
        Frame.Size = UDim2.fromScale(0, 1);
        Frame.Visible = true;
        UIStroke.Enabled = true;
        u61 = {
            input = p62
        };
        u61.connection = RunService.RenderStepped:Connect(function(p66) -- Line: 268
            -- upvalues: os_clock_ret (copy), Menu (ref), Frame (ref), Frame2 (ref), UIStroke (ref), u63 (ref), u57 (ref), u64 (copy), u65 (ref), u58 (ref), u61 (ref), u60 (ref)
            local os_clock_ret2 = os.clock();
            local math_clamp_ret = math.clamp((os_clock_ret2 - os_clock_ret) / Menu.Hold, 0, 1);
            Frame.Size = UDim2.fromScale(math_clamp_ret, 1);
            Frame.BackgroundTransparency = 0.8 - math_clamp_ret * 0.3;
            Frame2.BackgroundTransparency = 0.6 - math_clamp_ret * 0.5;
            UIStroke.Thickness = math_clamp_ret * 2;
            UIStroke.Transparency = 0.9 - math_clamp_ret * 0.6;
            local ShakeRate = Menu.ShakeRate;
            u63 = u63 + p66 * (ShakeRate[1] + (ShakeRate[2] - ShakeRate[1]) * math_clamp_ret);
            local v67 = math.max(u57.AbsoluteSize.X, 1) / 2;
            local math_deg_ret = math.deg(Menu.Shake * (math_clamp_ret * 0.75 * math_clamp_ret + 0.25) / v67);
            local v68 = math.noise(u63, u64) * 2;
            u57.Rotation = math_deg_ret * math.clamp(v68, -1, 1);

            if u65 <= os_clock_ret2 then
                u58.rattle(math_clamp_ret);
                u58.sprinkle(u57, math_clamp_ret);
                local Every = Menu.Rattle.Every;
                u65 = os_clock_ret2 + (Every[1] + (Every[2] - Every[1]) * math_clamp_ret);
            end;

            if math_clamp_ret >= 1 then
                local AbsoluteSize = u57.AbsoluteSize;
                local v69 = u57.AbsolutePosition + AbsoluteSize / 2;

                if u61 then
                    u61.connection:Disconnect();
                    u61 = nil;
                    Frame.Visible = false;
                    UIStroke.Enabled = false;
                    UIStroke.Thickness = 0;
                    u57.Rotation = 0;
                end;

                u58.burst(v69, AbsoluteSize);
                task.spawn(u60);
            end;
        end);
    end;

    u57.InputBegan:Connect(function(p70) -- Line: 294
        -- upvalues: begin (copy)
        if p70.UserInputType == Enum.UserInputType.MouseButton1 or p70.UserInputType == Enum.UserInputType.Touch then
            begin(p70);
        end;
    end);
    u57.MouseLeave:Connect(function() -- Line: 299
        -- upvalues: u61 (ref), Frame (copy), UIStroke (copy), u57 (copy)
        if u61 and u61.input.UserInputType == Enum.UserInputType.MouseButton1 then
            if not u61 then
                return;
            end;

            u61.connection:Disconnect();
            u61 = nil;
            Frame.Visible = false;
            UIStroke.Enabled = false;
            UIStroke.Thickness = 0;
            u57.Rotation = 0;
        end;
    end);
    UserInputService.InputBegan:Connect(function(p71) -- Line: 304
        -- upvalues: GuiService (ref), u57 (copy), begin (copy)
        if p71.KeyCode == Enum.KeyCode.ButtonA and GuiService.SelectedObject == u57 then
            begin(p71);
        end;
    end);
    UserInputService.InputEnded:Connect(function(p72) -- Line: 309
        -- upvalues: u61 (ref), Frame (copy), UIStroke (copy), u57 (copy)
        if not u61 then
            return;
        end;

        local input = u61.input;

        if p72 == input or input.UserInputType ~= Enum.UserInputType.Touch and (p72.UserInputType == input.UserInputType and p72.KeyCode == input.KeyCode) then
            if not u61 then
                return;
            end;

            u61.connection:Disconnect();
            u61 = nil;
            Frame.Visible = false;
            UIStroke.Enabled = false;
            UIStroke.Thickness = 0;
            u57.Rotation = 0;
        end;
    end);

    return {
        stop = stopHold,

        active = function() -- Line: 320, Name: active
            -- upvalues: u61 (ref)
            return u61 ~= nil;
        end
    };
end;

u1.sound = sound;

function u1.hoverSound(p73, u74) -- Line: 61
    -- upvalues: UserInputService (copy), sound (copy), Menu (copy)
    p73.MouseEnter:Connect(function() -- Line: 62
        -- upvalues: UserInputService (ref), u74 (copy), sound (ref), Menu (ref)
        if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch and (not u74 or u74()) then
            sound(Menu.Hover);
        end;
    end);
end;

function u1.buttonSounds(p75, u76) -- Line: 69
    -- upvalues: UserInputService (copy), sound (copy), Menu (copy)
    p75.MouseEnter:Connect(function() -- Line: 62
        -- upvalues: UserInputService (ref), u76 (copy), sound (ref), Menu (ref)
        if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch and (not u76 or u76()) then
            sound(Menu.Hover);
        end;
    end);
    p75.Activated:Connect(function() -- Line: 71
        -- upvalues: u76 (copy), sound (ref), Menu (ref)
        if not u76 or u76() then
            sound(Menu.Click);
        end;
    end);
end;

u1.buildPops = buildPops;
u1.holdButton = holdButton;

local function buildMenu() -- Line: 332
    -- upvalues: LocalPlayer (copy), Menu (copy), buildPops (copy), UserInputService (copy), sound (copy), Config (copy), script_Parent (copy), u4 (ref), RunService (copy), MarketplaceService (copy), HttpService (copy), ReplicatedStorage (copy), Fx (copy), Buy (copy), holdButton (copy), TweenService (copy), GuiService (copy), u1 (copy)
    local Icon = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("TreeDonationGui"):WaitForChild("Popup"):WaitForChild("BalanceRow"):WaitForChild("Icon");
    local Color3_new_ret = Color3.new(1, 1, 1);
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "ChristmasShopGui";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.DisplayOrder = 4;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "Panel";
    ImageButton.AutoButtonColor = false;
    ImageButton.Selectable = false;
    ImageButton.Image = Menu.Background;
    ImageButton.ScaleType = Enum.ScaleType.Crop;
    ImageButton.ImageTransparency = Menu.BackgroundFade;
    ImageButton.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageButton.Position = UDim2.fromScale(0.5, 0.5);
    ImageButton.Size = UDim2.fromOffset(Menu.Width, 0);
    ImageButton.AutomaticSize = Enum.AutomaticSize.Y;
    ImageButton.BackgroundColor3 = Color3.new(0, 0, 0);
    ImageButton.BackgroundTransparency = 0.3;
    ImageButton.BorderSizePixel = 0;
    ImageButton.Visible = false;
    ImageButton.Parent = ScreenGui;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_new_ret;
    UIStroke.Transparency = 0.8;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = ImageButton;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = ImageButton;
    local UIPadding = Instance.new("UIPadding");

    for _, v in { "PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight" } do
        UIPadding[v] = UDim.new(0, 14);
    end;

    UIPadding.Parent = ImageButton;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.Padding = UDim.new(0, 8);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    UIListLayout.Parent = ImageButton;

    local function label(p77, p78, p79, p80) -- Line: 376
        -- upvalues: Menu (ref), Color3_new_ret (copy)
        local TextLabel = Instance.new("TextLabel");
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = Menu.Font;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextSize = p79;
        TextLabel.Text = p78;
        TextLabel.TextXAlignment = p80 or Enum.TextXAlignment.Center;
        TextLabel.Parent = p77;

        return TextLabel;
    end;

    local function priceTag(p81, p82) -- Line: 388
        -- upvalues: Icon (copy), Menu (ref), Color3_new_ret (copy)
        local Frame = Instance.new("Frame");
        Frame.BackgroundTransparency = 1;
        Frame.AutomaticSize = Enum.AutomaticSize.X;
        Frame.Size = UDim2.new(0, 0, 1, 0);
        Frame.Parent = p81;
        local UIListLayout2 = Instance.new("UIListLayout");
        UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center;
        UIListLayout2.Padding = UDim.new(0, 4);
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout2.Parent = Frame;
        local v83 = Icon:Clone();
        v83.Size = UDim2.fromOffset(p82 + 6, p82 + 6);
        v83.LayoutOrder = 1;
        v83.Parent = Frame;
        local Left = Enum.TextXAlignment.Left;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = Menu.Font;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextSize = p82;
        TextLabel.Text = "";
        TextLabel.TextXAlignment = Left or Enum.TextXAlignment.Center;
        TextLabel.Parent = Frame;
        TextLabel.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel.Size = UDim2.new(0, 0, 1, 0);
        TextLabel.LayoutOrder = 2;

        return Frame, TextLabel;
    end;

    local Title = Menu.Title;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Menu.Font;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.TextSize = 30;
    TextLabel.Text = Title;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.Parent = ImageButton;
    TextLabel.Size = UDim2.new(1, 0, 0, 32);
    TextLabel.LayoutOrder = 1;
    local Frame = Instance.new("Frame");
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.new(1, 0, 0, 38);
    Frame.LayoutOrder = 3;
    Frame.Parent = ImageButton;
    local v84, u85 = priceTag(Frame, 30);
    v84.AnchorPoint = Vector2.new(0.5, 0);
    v84.Position = UDim2.fromScale(0.5, 0);
    local v86 = buildPops(Icon, UIScale);
    local u87 = {};

    local function paint(p88) -- Line: 425
        -- upvalues: Menu (ref), Color3_new_ret (copy)
        local v89;

        if p88.red then
            v89 = Menu.Short;
        else
            v89 = Color3_new_ret;
        end;

        p88.button.BackgroundColor3 = v89;
        local v90;

        if p88.red then
            v90 = p88.hover and 0.7 or 0.78;
        else
            v90 = p88.hover and 0.84 or 0.92;
        end;

        p88.button.BackgroundTransparency = v90;
        local v91;

        if p88.red then
            v91 = Menu.Short;
        else
            v91 = Color3_new_ret;
        end;

        p88.text.TextColor3 = v91;
        local v92;

        if p88.red then
            v92 = Menu.Short;
        else
            v92 = Color3_new_ret;
        end;

        p88.icon.ImageColor3 = v92;
    end;

    local u93 = nil;

    local function uncovered() -- Line: 432
        -- upvalues: u93 (ref)
        return u93 == nil;
    end;

    local function rollBar(p94, p95) -- Line: 435
        -- upvalues: Menu (ref), ImageButton (copy), Color3_new_ret (copy), paint (copy), uncovered (copy), UserInputService (ref), sound (ref), u87 (copy)
        local TextButton = Instance.new("TextButton");
        TextButton.Name = p94;
        TextButton.AutoButtonColor = false;
        TextButton.Text = "";
        TextButton.Size = UDim2.new(1, 0, 0, Menu.Row);
        TextButton.BorderSizePixel = 0;
        TextButton.LayoutOrder = p95;
        TextButton.Parent = ImageButton;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Icon";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = Menu.RollIcon;
        ImageLabel.ScaleType = Enum.ScaleType.Fit;
        ImageLabel.AnchorPoint = Vector2.new(0, 0.5);
        ImageLabel.Position = UDim2.new(0, 8, 0.5, 0);
        ImageLabel.Size = UDim2.fromOffset(Menu.Row - 12, Menu.Row - 12);
        ImageLabel.Parent = TextButton;
        local Roll = Menu.Roll;
        local Left = Enum.TextXAlignment.Left;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = Menu.Font;
        TextLabel2.TextColor3 = Color3_new_ret;
        TextLabel2.TextSize = 22;
        TextLabel2.Text = Roll;
        TextLabel2.TextXAlignment = Left or Enum.TextXAlignment.Center;
        TextLabel2.Parent = TextButton;
        TextLabel2.Position = UDim2.fromOffset(Menu.Row + 2, 0);
        TextLabel2.Size = UDim2.new(1, -Menu.Row - 14, 1, 0);
        local u96 = {
            hover = false,
            red = false,
            button = TextButton,
            text = TextLabel2,
            icon = ImageLabel
        };
        TextButton.MouseEnter:Connect(function() -- Line: 457
            -- upvalues: u96 (copy), paint (ref)
            u96.hover = true;
            paint(u96);
        end);
        local u97 = uncovered;
        TextButton.MouseEnter:Connect(function() -- Line: 62
            -- upvalues: UserInputService (ref), u97 (copy), sound (ref), Menu (ref)
            if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch and (not u97 or u97()) then
                sound(Menu.Hover);
            end;
        end);
        TextButton.MouseLeave:Connect(function() -- Line: 462
            -- upvalues: u96 (copy), paint (ref)
            u96.hover = false;
            paint(u96);
        end);
        paint(u96);
        table.insert(u87, u96);

        return TextButton, TextLabel2;
    end;

    local v98, u99 = rollBar("Roll", 5);
    local u100, u101 = priceTag(v98, 20);
    u100.AnchorPoint = Vector2.new(1, 0);
    u100.Position = UDim2.new(1, -12, 0, 0);
    local u102, u103 = rollBar("RobuxRoll", 6);
    local Right = Enum.TextXAlignment.Right;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = Menu.Font;
    TextLabel2.TextColor3 = Color3_new_ret;
    TextLabel2.TextSize = 20;
    TextLabel2.Text = "";
    TextLabel2.TextXAlignment = Right or Enum.TextXAlignment.Center;
    TextLabel2.Parent = u102;
    TextLabel2.Name = "Price";
    TextLabel2.AnchorPoint = Vector2.new(1, 0);
    TextLabel2.Position = UDim2.new(1, -12, 0, 0);
    TextLabel2.Size = UDim2.new(0, 140, 1, 0);
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "ViewOdds";
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.FontFace = Menu.Font;
    TextButton.TextSize = 16;
    TextButton.TextColor3 = Color3_new_ret;
    TextButton.Text = "VIEW ODDS";
    TextButton.Size = UDim2.new(1, 0, 0, 20);
    TextButton.LayoutOrder = 7;
    TextButton.Parent = ImageButton;
    local v104 = game:GetService("StarterGui"):WaitForChild("TreeDonationGui"):WaitForChild("OpenButton"):Clone();
    v104.Name = "OpenPresent";
    v104.Text = Menu.OpenPresent;
    v104.Visible = false;
    v104.Parent = ScreenGui;
    local v105 = v104:Clone();
    v105.Name = "GiftPresent";
    v105.Text = Menu.GiftPresent;
    v104.ZIndex = 6;
    v105.ZIndex = 6;
    v105.Parent = ScreenGui;
    local u106 = nil;
    ScreenGui.Parent = LocalPlayer.PlayerGui;
    local u107 = {};
    local u108 = false;
    local u109 = 0;
    local RobuxPrice = Config.RobuxPrice;

    local function refresh() -- Line: 512
        -- upvalues: script_Parent (ref), LocalPlayer (ref), u4 (ref), Config (ref), u85 (copy), u101 (copy), Menu (ref), Color3_new_ret (copy), u100 (copy), u99 (copy), u109 (ref), u102 (copy), RunService (ref), TextLabel2 (copy), RobuxPrice (ref), TextButton (copy), u87 (copy), paint (copy), u103 (copy)
        local v110 = script_Parent:GetAttribute("Open") == true and (LocalPlayer:GetAttribute("ShopGiftsLeft") == 0 and "Owned" or (u4 and "Busy" or ((LocalPlayer:GetAttribute("Gingerbread") or 0) < Config.Price and "Short" or "Buy"))) or "Closed";
        local v111 = v110 == "Owned";
        local v112 = LocalPlayer:GetAttribute("Gingerbread") or 0;
        local math_floor_ret = math.floor(v112);
        u85.Text = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
        local math_floor_ret2 = math.floor(Config.Price);
        u101.Text = tostring(math_floor_ret2):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
        local v113;

        if v111 or v110 == "Short" then
            v113 = Menu.Short;
        else
            v113 = Color3_new_ret;
        end;

        u101.TextColor3 = v113;
        u100.Visible = v110 ~= "Closed";
        local v114;

        if v110 == "Closed" then
            v114 = Menu.Closed;
        elseif os.clock() < u109 then
            v114 = Menu.Hint;
        else
            v114 = Menu.Roll;
        end;

        u99.Text = v114;
        u99.TextSize = u99.Text == Menu.Hint and 20 or 22;
        u102.Visible = Config.RobuxProduct > 0 and true or RunService:IsStudio();
        local math_floor_ret3 = math.floor(RobuxPrice);
        TextLabel2.Text = tostring(math_floor_ret3):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " ROBUX";
        local v115;

        if v111 then
            v115 = Menu.Short;
        else
            v115 = Menu.RobuxColor;
        end;

        TextLabel2.TextColor3 = v115;
        local v116;

        if v110 == "Closed" then
            v116 = false;
        else
            v116 = LocalPlayer:GetAttribute("CanBuyRandom") == true;
        end;

        TextButton.Visible = v116;

        for _, v in u87 do
            v.red = v111;
            paint(v);
        end;

        u99.TextTransparency = (v110 == "Busy" and true or v110 == "Closed") and 0.5 or 0;
        u103.TextTransparency = u99.TextTransparency;
    end;

    if Config.RobuxProduct > 0 then
        task.spawn(function() -- Line: 535
            -- upvalues: MarketplaceService (ref), Config (ref), RobuxPrice (ref), refresh (copy)
            local success, result = pcall(MarketplaceService.GetProductInfoAsync, MarketplaceService, Config.RobuxProduct, Enum.InfoType.Product);

            if success and (type(result) == "table" and tonumber(result.PriceInRobux)) then
                RobuxPrice = result.PriceInRobux;
                refresh();
            end;
        end);
    end;

    local function closeOverlay() -- Line: 544
        -- upvalues: u93 (ref)
        if u93 then
            u93:Destroy();
            u93 = nil;
        end;
    end;

    local function itemRows() -- Line: 550
        -- upvalues: HttpService (ref), LocalPlayer (ref), ReplicatedStorage (ref)
        local JSONDecode = HttpService.JSONDecode;
        local v117 = LocalPlayer:GetAttribute("ShopGiftOrder") or "[]";
        local success, result = pcall(JSONDecode, HttpService, v117);
        local v118 = {};

        for _, v in require(ReplicatedStorage.Info).Cosmetics do
            v118[v[1]] = v;
        end;

        return (not success or type(result) ~= "table") and {} or result, v118;
    end;

    local function itemName(p119, p120) -- Line: 558
        if p119[p120] then
            p120 = p119[p120].Display or p120;
        end;

        return string.upper(p120);
    end;

    local function overlayFrame(p121, p122) -- Line: 561
        -- upvalues: u93 (ref), Menu (ref), ScreenGui (copy), UIScale (copy)
        if u93 then
            u93:Destroy();
            u93 = nil;
        end;

        local TextButton2 = Instance.new("TextButton");
        TextButton2.Name = p121;
        TextButton2.AutoButtonColor = false;
        TextButton2.Selectable = false;
        TextButton2.Text = "";
        TextButton2.AnchorPoint = Vector2.new(0.5, 0.5);
        TextButton2.Position = UDim2.fromScale(0.5, 0.5);
        TextButton2.Size = UDim2.fromOffset(Menu.Width, p122);
        TextButton2.BackgroundColor3 = Color3.new(0, 0, 0);
        TextButton2.BackgroundTransparency = 0.04;
        TextButton2.BorderSizePixel = 0;
        TextButton2.ZIndex = 20;
        TextButton2.Parent = ScreenGui;
        local UIScale2 = Instance.new("UIScale");
        UIScale2.Scale = UIScale.Scale;
        UIScale2.Parent = TextButton2;
        u93 = TextButton2;

        return TextButton2;
    end;

    local function overlayText(p123, p124, p125, p126, p127, p128) -- Line: 582
        -- upvalues: Menu (ref), Color3_new_ret (copy)
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = Menu.Font;
        TextLabel3.TextColor3 = Color3_new_ret;
        TextLabel3.TextSize = p125;
        TextLabel3.Text = p124;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel3.Parent = p123;
        TextLabel3.TextWrapped = true;
        TextLabel3.AnchorPoint = Vector2.new(0.5, 0);
        TextLabel3.Position = UDim2.new(0.5, 0, 0, p126);
        TextLabel3.Size = UDim2.new(1, -28, 0, p127);
        TextLabel3.TextColor3 = p128 or Color3_new_ret;

        return TextLabel3;
    end;

    local function overlayButton(p129, p130, p131, p132, p133) -- Line: 591
        -- upvalues: Menu (ref), Color3_new_ret (copy), UserInputService (ref), sound (ref)
        local TextButton2 = Instance.new("TextButton");
        TextButton2.AutoButtonColor = false;
        TextButton2.FontFace = Menu.Font;
        TextButton2.TextSize = 22;
        TextButton2.TextColor3 = p131;
        TextButton2.Text = p130;
        TextButton2.BackgroundColor3 = Color3_new_ret;
        TextButton2.BackgroundTransparency = 0.92;
        TextButton2.BorderSizePixel = 0;
        TextButton2.AnchorPoint = Vector2.new(0.5, 1);
        TextButton2.Position = UDim2.new(p132, 0, 1, -12);
        TextButton2.Size = UDim2.new(p133, 0, 0, 34);
        TextButton2.Parent = p129;
        TextButton2.MouseEnter:Connect(function() -- Line: 605
            -- upvalues: TextButton2 (copy)
            TextButton2.BackgroundTransparency = 0.84;
        end);
        TextButton2.MouseLeave:Connect(function() -- Line: 608
            -- upvalues: TextButton2 (copy)
            TextButton2.BackgroundTransparency = 0.92;
        end);
        local u134 = nil;
        TextButton2.MouseEnter:Connect(function() -- Line: 62
            -- upvalues: UserInputService (ref), u134 (copy), sound (ref), Menu (ref)
            if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch and (not u134 or u134()) then
                sound(Menu.Hover);
            end;
        end);

        return TextButton2;
    end;

    TextButton.MouseEnter:Connect(function() -- Line: 62
        -- upvalues: UserInputService (ref), uncovered (copy), sound (ref), Menu (ref)
        if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch and (not uncovered or uncovered()) then
            sound(Menu.Hover);
        end;
    end);
    TextButton.Activated:Connect(function() -- Line: 616
        -- upvalues: sound (ref), Menu (ref), itemRows (copy), itemName (copy), overlayFrame (copy), overlayText (copy), Color3_new_ret (copy), overlayButton (copy), u93 (ref)
        sound(Menu.Click);
        local v135, v136 = itemRows();
        local v137 = {};

        for _, v in v135 do
            table.insert(v137, itemName(v136, v));
        end;

        table.sort(v137);
        local Color3_fromRGB_ret = Color3.fromRGB(197, 197, 197);
        local v138 = overlayFrame("Odds", 340);
        overlayText(v138, "ODDS", 26, 12, 30);
        local v139 = #v137 <= 0 and "" or string.format("%.3f", 100 / #v137):gsub("0+$", ""):gsub("%.$", "");
        overlayText(v138, #v137 <= 0 and "YOU OWN EVERY ITEM" or "EACH ITEM BELOW: " .. v139 .. "% (1 IN " .. #v137 .. ")", 16, 46, 20);
        overlayText(v138, "ALL CHRISTMAS SHOP ITEMS YOU DON\'T OWN HAVE EQUAL ODDS. GINGERBREAD AND ROBUX PURCHASES USE THE SAME ODDS.", 13, 70, 44, Color3_fromRGB_ret);
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.AnchorPoint = Vector2.new(0.5, 0);
        ScrollingFrame.Position = UDim2.new(0.5, 0, 0, 120);
        ScrollingFrame.Size = UDim2.new(1, -28, 0, 160);
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.ScrollBarThickness = 6;
        ScrollingFrame.CanvasSize = UDim2.new();
        ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
        ScrollingFrame.Parent = v138;
        local UIGridLayout = Instance.new("UIGridLayout");
        UIGridLayout.CellSize = UDim2.new(0.5, -4, 0, 20);
        UIGridLayout.CellPadding = UDim2.new(0, 4, 0, 2);
        UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIGridLayout.Parent = ScrollingFrame;

        for i, v in v137 do
            local Left = Enum.TextXAlignment.Left;
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = Menu.Font;
            TextLabel3.TextColor3 = Color3_new_ret;
            TextLabel3.TextSize = 14;
            TextLabel3.Text = v;
            TextLabel3.TextXAlignment = Left or Enum.TextXAlignment.Center;
            TextLabel3.Parent = ScrollingFrame;
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel3.LayoutOrder = i;
        end;

        overlayButton(v138, "CLOSE", Menu.Short, 0.5, 0.4).Activated:Connect(function() -- Line: 650
            -- upvalues: sound (ref), Menu (ref), u93 (ref)
            sound(Menu.Click);

            if u93 then
                u93:Destroy();
                u93 = nil;
            end;
        end);
    end);

    local function askRobux() -- Line: 656
        -- upvalues: Fx (ref)
        Fx:FireServer("Robux");
    end;

    local function preview() -- Line: 659
        -- upvalues: itemRows (copy), overlayFrame (copy), overlayText (copy), overlayButton (copy), Menu (ref), sound (ref), u93 (ref), Fx (ref)
        local v140, v141 = itemRows();
        local v142 = v140[1];

        if not v142 then
            return;
        end;

        local v143 = v141[v142];
        local v144;

        if v143 then
            if type(v143[3]) == "string" then
                v144 = v143[3]:find("rbxassetid") and v143[3];
            else
                v144 = false;
            end;
        else
            v144 = v143;
        end;

        local v145 = overlayFrame("NextRoll", v144 and 330 or 300);
        overlayText(v145, "YOUR NEXT ITEM", 26, 12, 30);
        overlayText(v145, "YOU GET EXACTLY THIS ITEM", 16, 46, 20, Color3.fromRGB(197, 197, 197));

        if v144 then
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Image = v144;
            ImageLabel.ScaleType = Enum.ScaleType.Fit;
            ImageLabel.AnchorPoint = Vector2.new(0.5, 0);
            ImageLabel.Position = UDim2.new(0.5, 0, 0, 76);
            ImageLabel.Size = UDim2.fromOffset(150, 150);
            ImageLabel.Parent = v145;
        end;

        if v141[v142] then
            v142 = v141[v142].Display or v142;
        end;

        overlayText(v145, "1. " .. string.upper(v142), 22, v144 and 232 or 120, 28);
        overlayButton(v145, "BUY THIS", Menu.RobuxColor, 0.3, 0.46).Activated:Connect(function() -- Line: 681
            -- upvalues: sound (ref), Menu (ref), u93 (ref), Fx (ref)
            sound(Menu.Click);

            if u93 then
                u93:Destroy();
                u93 = nil;
            end;

            Fx:FireServer("Robux");
        end);
        overlayButton(v145, "CANCEL", Menu.Short, 0.76, 0.36).Activated:Connect(function() -- Line: 686
            -- upvalues: sound (ref), Menu (ref), u93 (ref)
            sound(Menu.Click);

            if u93 then
                u93:Destroy();
                u93 = nil;
            end;
        end);
    end;

    local u146 = (-1 / 0);

    local function ownedNotice() -- Line: 693
        -- upvalues: u146 (ref), Menu (ref)
        if os.clock() - u146 < 1 or type(shared.createNotification) ~= "function" then
            return;
        end;

        u146 = os.clock();
        pcall(shared.createNotification, {
            Title = "NOTIFICATION",
            Stack = true,
            SFX = "Bad1",
            Text = Menu.Owned
        });
    end;

    u102.Activated:Connect(function() -- Line: 701
        -- upvalues: script_Parent (ref), LocalPlayer (ref), u4 (ref), Config (ref), ownedNotice (copy), sound (ref), Menu (ref), Fx (ref), preview (copy)
        local v147 = script_Parent:GetAttribute("Open") == true and (LocalPlayer:GetAttribute("ShopGiftsLeft") == 0 and "Owned" or (u4 and "Busy" or ((LocalPlayer:GetAttribute("Gingerbread") or 0) < Config.Price and "Short" or "Buy"))) or "Closed";

        if v147 == "Owned" then
            ownedNotice();

            return;
        end;

        if v147 == "Buy" or v147 == "Short" then
            sound(Menu.Click);

            if LocalPlayer:GetAttribute("CanBuyRandom") == true then
                Fx:FireServer("Robux");

                return;
            end;

            preview();
        end;
    end);
    v98.Activated:Connect(function() -- Line: 714
        -- upvalues: script_Parent (ref), LocalPlayer (ref), u4 (ref), Config (ref), ownedNotice (copy), sound (ref), Menu (ref), u101 (copy), u109 (ref), refresh (copy)
        local v148 = script_Parent:GetAttribute("Open") == true and (LocalPlayer:GetAttribute("ShopGiftsLeft") == 0 and "Owned" or (u4 and "Busy" or ((LocalPlayer:GetAttribute("Gingerbread") or 0) < Config.Price and "Short" or "Buy"))) or "Closed";

        if v148 == "Owned" then
            ownedNotice();

            return;
        end;

        if v148 ~= "Short" then
            if v148 == "Buy" then
                sound(Menu.Click);
                u109 = os.clock() + Menu.HintTime;
                refresh();
            end;

            return;
        end;

        sound(Menu.Click);
        u101.TextTransparency = 0.6;
        task.delay(0.35, function() -- Line: 721
            -- upvalues: u101 (ref)
            u101.TextTransparency = 0;
        end);
    end);
    local u150 = holdButton(v98, v86, function() -- Line: 746
        -- upvalues: u108 (ref), u93 (ref), script_Parent (ref), LocalPlayer (ref), u4 (ref), Config (ref)
        local v149 = u108 and not u93 and (script_Parent:GetAttribute("Open") == true and (LocalPlayer:GetAttribute("ShopGiftsLeft") == 0 and "Owned" or (u4 and "Busy" or ((LocalPlayer:GetAttribute("Gingerbread") or 0) < Config.Price and "Short" or "Buy"))) or "Closed") == "Buy";

        return v149;
    end, function() -- Line: 731, Name: purchase
        -- upvalues: u4 (ref), refresh (copy), Buy (ref), u107 (copy)
        if u4 then
            return;
        end;

        u4 = true;
        refresh();
        local success, result = pcall(Buy.InvokeServer, Buy);
        u4 = false;

        if success and result then
            u107.set(false);

            return;
        end;

        refresh();
    end);
    local u151 = nil;

    function u107.set(p152) -- Line: 751
        -- upvalues: u108 (ref), refresh (copy), ImageButton (copy), UIScale (copy), TweenService (ref), u151 (ref), RunService (ref), u150 (copy), u93 (ref), u109 (ref)
        if p152 == u108 then
            return;
        end;

        u108 = p152;

        if not p152 then
            u150.stop();

            if u93 then
                u93:Destroy();
                u93 = nil;
            end;

            u109 = 0;
            ImageButton.Visible = false;

            if u151 then
                u151:Disconnect();
                u151 = nil;
            end;

            return;
        end;

        local math_clamp_ret = math.clamp(workspace.CurrentCamera.ViewportSize.Y / 820, 0.7, 1.5);
        refresh();
        ImageButton.Visible = true;
        UIScale.Scale = math_clamp_ret * 0.92;
        TweenService:Create(UIScale, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = math_clamp_ret
        }):Play();
        local u153 = 0;
        u151 = RunService.Heartbeat:Connect(function(p154) -- Line: 763
            -- upvalues: u153 (ref), u150 (ref), refresh (ref)
            u153 = u153 + p154;

            if u153 > 0.2 and not u150.active() then
                u153 = 0;
                refresh();
            end;
        end);
    end;

    v104.Activated:Connect(function() -- Line: 782
        -- upvalues: Fx (ref)
        Fx:FireServer("Open");
    end);

    local function popper(u155) -- Line: 785
        -- upvalues: GuiService (ref), TweenService (ref)
        local BackgroundTransparency = u155.BackgroundTransparency;
        local TextStrokeTransparency = u155.TextStrokeTransparency;
        local NumberValue = Instance.new("NumberValue");
        local u156 = {
            on = false,
            text = 18,
            at = Vector2.zero,
            size = Vector2.zero
        };

        local function draw() -- Line: 789
            -- upvalues: NumberValue (copy), u155 (copy), u156 (copy)
            local Value = NumberValue.Value;
            local v157 = 0.6 + 0.4 * Value;
            u155.Size = UDim2.fromOffset(u156.size.X * v157, u156.size.Y * v157);
            u155.TextSize = u156.text * v157;
            u155.Position = UDim2.fromOffset(u156.at.X, u156.at.Y + u156.size.Y / 3 * (1 - Value));
            u155.Visible = Value > 0.01;
        end;

        NumberValue.Changed:Connect(function(p158) -- Line: 797
            -- upvalues: u155 (copy), BackgroundTransparency (copy), TextStrokeTransparency (copy), draw (copy)
            local math_clamp_ret = math.clamp(p158, 0, 1);
            u155.BackgroundTransparency = 1 - (1 - BackgroundTransparency) * math_clamp_ret;
            u155.TextTransparency = 1 - math_clamp_ret;
            u155.TextStrokeTransparency = 1 - (1 - TextStrokeTransparency) * math_clamp_ret;
            draw();
        end);

        function u156.place(p159, p160, p161) -- Line: 804
            -- upvalues: u156 (copy), draw (copy)
            u156.at = p159;
            u156.size = p160;
            u156.text = p161;
            draw();
        end;

        function u156.show(p162) -- Line: 808
            -- upvalues: u156 (copy), GuiService (ref), NumberValue (copy), TweenService (ref)
            if p162 == u156.on then
                return;
            end;

            u156.on = p162;
            local v163 = p162 and 1 or 0;
            local success, result = pcall(function() -- Line: 814
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled;
            end);

            if success and result then
                NumberValue.Value = v163;

                return;
            end;

            local v164;

            if p162 then
                v164 = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
            else
                v164 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
            end;

            TweenService:Create(NumberValue, v164, {
                Value = v163
            }):Play();
        end;

        return u156;
    end;

    local u165 = popper(v104);
    local u166 = popper(v105);

    local function u167() -- Line: 827
        -- upvalues: u165 (copy)
        return u165.on;
    end;

    v104.MouseEnter:Connect(function() -- Line: 62
        -- upvalues: UserInputService (ref), u167 (copy), sound (ref), Menu (ref)
        if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch and (not u167 or u167()) then
            sound(Menu.Hover);
        end;
    end);
    v104.Activated:Connect(function() -- Line: 71
        -- upvalues: u167 (copy), sound (ref), Menu (ref)
        if not u167 or u167() then
            sound(Menu.Click);
        end;
    end);

    local function u168() -- Line: 830
        -- upvalues: u166 (copy)
        return u166.on;
    end;

    v105.MouseEnter:Connect(function() -- Line: 62
        -- upvalues: UserInputService (ref), u168 (copy), sound (ref), Menu (ref)
        if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch and (not u168 or u168()) then
            sound(Menu.Hover);
        end;
    end);
    v105.Activated:Connect(function() -- Line: 833
        -- upvalues: u166 (copy), u106 (ref), u1 (ref), ScreenGui (copy)
        if not u166.on then
            return;
        end;

        u106 = u106 or u1.picker(ScreenGui);
        u106.toggle();
    end);

    function u107.hold(p169) -- Line: 841
        -- upvalues: LocalPlayer (ref), Config (ref), u165 (copy), u166 (copy), u106 (ref), u1 (ref), ScreenGui (copy)
        local v170 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild(Config.State);

        if not (p169 and (v170 and not v170:GetAttribute("Catching"))) then
            u165.show(false);
            u166.show(false);

            if u106 then
                u106.set(false);
            end;

            return;
        end;

        local v171, v172, v173 = u1.barSpot(ScreenGui);
        local v174 = math.max(v173, 0.9) * 1.35;
        local v175 = v174 * 17;
        local v176 = v172 - 38 * v173 - v175;

        if v176 - v175 < 60 then
            v176 = v172 + 45 * v173 + v175;
        end;

        local v177 = not u165.on;
        local v178;

        if v170 == nil then
            v178 = false;
        else
            v178 = not v170:GetAttribute("Kept");
        end;

        u165.place(Vector2.new(v171 - (not v178 and 0 or v174 * 49), v176), Vector2.new(v174 * 170, v175 * 2), v174 * 18);
        u165.show(true);

        if v178 or v177 then
            u166.place(Vector2.new(v171 + v174 * 89, v176), Vector2.new(v174 * 90, v175 * 2), v174 * 18);
        end;

        u166.show(v178);

        if u106 then
            u106.place(v171 + v174 * 89, v176 - v175 - 8);
        end;
    end;

    for _, v in { "Gingerbread", "ShopGiftsLeft" } do
        LocalPlayer:GetAttributeChangedSignal(v):Connect(refresh);
    end;

    for _, v in { "CanBuyRandom", "ShopGiftOrder" } do
        LocalPlayer:GetAttributeChangedSignal(v):Connect(function() -- Line: 875
            -- upvalues: u93 (ref), refresh (copy)
            if u93 then
                u93:Destroy();
                u93 = nil;
            end;

            refresh();
        end);
    end;

    script_Parent:GetAttributeChangedSignal("Open"):Connect(refresh);

    return u107;
end;

function u1.barSpot(p179) -- Line: 884
    -- upvalues: LocalPlayer (copy)
    local Bar = LocalPlayer.PlayerGui:FindFirstChild("Bar");
    local v180;

    if Bar then
        v180 = Bar:FindFirstChild("MagicHealth");
    else
        v180 = Bar;
    end;

    local Hotbar = LocalPlayer.PlayerGui:FindFirstChild("Hotbar");

    if Hotbar then
        Hotbar = Hotbar:FindFirstChild("Backpack");
    end;

    if Hotbar then
        Hotbar = Hotbar:FindFirstChild("Hotbar");
    end;

    local AbsoluteSize = p179.AbsoluteSize;
    local AbsolutePosition = p179.AbsolutePosition;
    local v181;

    if v180 == nil then
        v181 = false;
    else
        v181 = v180.AbsoluteSize.Y > 0;
    end;

    local v182 = v181 and Bar.Enabled and v180.Visible;
    local v183 = not v181 and 1 or v180.AbsoluteSize.Y / 25;
    local v184 = not Hotbar and 0 or Hotbar.AbsolutePosition.Y - AbsolutePosition.Y;

    if v184 < AbsoluteSize.Y / 2 or AbsoluteSize.Y - 20 < v184 then
        v184 = AbsoluteSize.Y - 70 * v183;
    end;

    local v185 = v184 - 32.5 * v183;

    if v182 then
        v185 = math.min(v185, v180.AbsolutePosition.Y - AbsolutePosition.Y);
    end;

    local v186;

    if v181 then
        v186 = v180.AbsolutePosition.X - AbsolutePosition.X + v180.AbsoluteSize.X / 2;
    else
        v186 = AbsoluteSize.X / 2;
    end;

    return v186, v185, v183, v182;
end;

local function showBox(p187, p188, p189) -- Line: 905
    local v190 = p187:FindFirstChild(p189 or "Fishing Present");

    for _, v in v190 and v190:GetDescendants() or {} do
        if v:IsA("MeshPart") then
            v.Transparency = p188 and 0 or 1;
        elseif v:IsA("ParticleEmitter") then
            v.Enabled = p188;
        end;
    end;
end;

function u1.middle(p191) -- Line: 916
    for _, child in p191:GetChildren() do
        if child:IsA("Motor6D") and child.Name == "Bottom" then
            return CFrame.new(child.C0.Position);
        end;
    end;

    return CFrame.new();
end;

function u1.fadeGlow(u192, u193) -- Line: 925
    -- upvalues: u1 (copy), Config (copy), RunService (copy)
    local HumanoidRootPart = u192:FindFirstChild("HumanoidRootPart");
    local u194;

    if HumanoidRootPart then
        u194 = HumanoidRootPart:FindFirstChild("MasterBox");
    else
        u194 = HumanoidRootPart;
    end;

    if not u194 then
        return;
    end;

    local C0 = u194.C0;
    local v195 = u1.middle(u193);
    local u196 = v195 * Config.Twist:Inverse() * v195:Inverse();
    local os_clock_ret = os.clock();
    local u197 = nil;
    u197 = RunService.PreSimulation:Connect(function() -- Line: 936
        -- upvalues: u194 (copy), u193 (copy), os_clock_ret (copy), Config (ref), C0 (copy), u192 (copy), u197 (ref), HumanoidRootPart (copy), u196 (copy)
        if u194.Parent and (u193:IsDescendantOf(workspace) and os.clock() - os_clock_ret <= Config.GlowOut) then
            u194.C0 = HumanoidRootPart.CFrame:ToObjectSpace(u193.CFrame * u196) * u194.Transform:Inverse();

            return;
        end;

        u194.C0 = C0;

        for _, v in u192:IsDescendantOf(workspace) and u192["Fishing Present"]:GetDescendants() or {} do
            if v:IsA("ParticleEmitter") then
                v:Clear();
            end;
        end;

        u197:Disconnect();
    end);
end;

function u1.glide(u198, u199, u200, u201, u202) -- Line: 951
    -- upvalues: Config (copy), RunService (copy)
    local C0 = u198.C0;
    local u203;

    if u201 then
        u203 = u199.CFrame:ToObjectSpace(u200);
    else
        u203 = u201;
    end;

    local os_clock_ret = os.clock();
    local u204 = nil;

    local function place() -- Line: 956
        -- upvalues: os_clock_ret (copy), u201 (copy), u202 (copy), Config (ref), u198 (copy), u199 (copy), C0 (copy), u204 (ref), u203 (copy), u200 (copy)
        local v205 = os.clock() - os_clock_ret - (u201 or 0);
        local math_clamp_ret = math.clamp(v205 / (u202 or Config.TakeTime), 0, 1);

        if u198.Parent and (u199.Parent and math_clamp_ret < 1) then
            u198.C0 = ((u203 or u199.CFrame:ToObjectSpace(u200)) * u198.Transform:Inverse()):Lerp(C0, math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));

            return;
        end;

        u198.C0 = C0;
        u204:Disconnect();
    end;

    u204 = RunService.PreSimulation:Connect(place);
    place();
end;

local function takeBox(p206, p207) -- Line: 970
    -- upvalues: u1 (copy), Config (copy), RunService (copy), showBox (copy)
    local v208 = p206:FindFirstChild("Fishing Present");

    if v208 then
        v208 = v208:FindFirstChild("MasterBox");
    end;

    local v209;

    if v208 then
        v209 = u1.middle(v208);
    else
        v209 = v208;
    end;

    if v208 then
        v208 = v208.CFrame * v209 * Config.Twist * v209:Inverse();
    end;

    local v210 = os.clock() + 1;
    local v211, v212;

    while true do
        v211 = p207.Parent and p207:FindFirstChild(Config.Present);
        v212 = p207.Parent and p207:FindFirstChild("HumanoidRootPart");

        if v211 and (v212 and v211:FindFirstChild("MasterBox")) then
            break;
        end;

        RunService.PreRender:Wait();

        if v210 < os.clock() then
            break;
        end;
    end;

    showBox(p206, false);
    local v213 = v211 and v211:FindFirstChild("MasterBox") and v211.MasterBox:FindFirstChild("Hold");

    if not (v213 and (v208 and v212)) then
        return;
    end;

    u1.glide(v213, v212, v208);
    u1.fadeGlow(p206, v211.MasterBox);
end;

local function keeperSounds(p214, u215, u216) -- Line: 994
    -- upvalues: Config (copy), SoundService (copy)
    local Sfx = Config.Sfx;
    local v217 = p214:FindFirstChild("HumanoidRootPart") or p214:FindFirstChild("Head");
    local u218 = {};

    for i, v in Sfx.Tracks do
        local Sound = Instance.new("Sound");
        Sound.Name = "Keeper" .. i;
        Sound.SoundId = v.Id;
        Sound.Volume = v.Volume;
        Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
        Sound.RollOffMinDistance = Sfx.Range[1];
        Sound.RollOffMaxDistance = Sfx.Range[2];
        Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
        Sound.Parent = v217;
        u218[i] = {
            last = -1,
            sound = Sound,
            info = v
        };
    end;

    local v219 = {};
    local u220 = nil;
    local u221 = nil;
    local u222 = 1;
    local os_clock_ret = os.clock();

    local function duck() -- Line: 1013
        -- upvalues: os_clock_ret (ref), u216 (copy), Sfx (copy), u220 (ref), u221 (ref), u222 (ref), u218 (copy)
        local os_clock_ret2 = os.clock();
        local v223 = os_clock_ret2 - os_clock_ret;
        os_clock_ret = os_clock_ret2;
        local v224 = u216:FindFirstChild(Sfx.Music.Name);

        if v224 ~= u220 then
            u220 = v224;

            if v224 then
                v224 = v224.Volume;
            end;

            u221 = v224;
            u222 = 1;
        end;

        local sound2 = u218.Jingle.sound;
        local v225 = sound2.IsLoaded and sound2.Playing and 0 or 1;

        if u220 and u222 ~= v225 then
            local v226;

            if v225 == 0 then
                v226 = math.max(u222 - v223 / Sfx.Music.Out, 0);
            else
                v226 = math.min(u222 + v223 / Sfx.Music.In, 1);
            end;

            u222 = v226;
            u220.Volume = u221 * u222;
        end;
    end;

    function v219.step() -- Line: 1030
        -- upvalues: u218 (copy), u215 (copy), duck (copy)
        for i, v in u218 do
            local v227 = u215[v.info.Track or i];
            local sound2 = v.sound;

            if v227.IsPlaying and (v227.WeightTarget > 0 and v227.Length > 0) then
                local TimePosition = v227.TimePosition;

                if TimePosition < v.last - 0.5 then
                    v.last = -1;
                end;

                if v.last < v.info.At and v.info.At <= TimePosition then
                    sound2.TimePosition = TimePosition - v.info.At;
                    sound2:Play();
                end;

                v.last = TimePosition;
            else
                v.last = -1;
            end;

            if v227.Looped then
                sound2.Volume = v.info.Volume * v227.WeightCurrent;

                if sound2.Playing and not v227.IsPlaying then
                    sound2:Stop();
                end;
            end;
        end;

        duck();
    end;

    function v219.clear() -- Line: 1055
        -- upvalues: u220 (ref), u221 (ref), u218 (copy)
        if u220 then
            u220.Volume = u221;
        end;

        for _, v in u218 do
            v.sound:Destroy();
        end;
    end;

    return v219;
end;

local function runKeeper(u228, p229) -- Line: 1066
    -- upvalues: Config (copy), showBox (copy), Fade (copy), keeperSounds (copy), inZone (copy), LocalPlayer (copy), u2 (ref), u4 (ref), Menu (copy), u3 (ref), RunService (copy), takeBox (copy)
    local Humanoid = u228:WaitForChild("Humanoid", 10);

    if Humanoid then
        Humanoid = Humanoid:WaitForChild("Animator", 10);
    end;

    if not Humanoid then
        return;
    end;

    local u230 = {};

    for i, v in Config.Anims do
        local Animation = Instance.new("Animation");
        Animation.AnimationId = v;
        local v231 = Humanoid:LoadAnimation(Animation);
        v231.Priority = Enum.AnimationPriority.Idle;
        v231.Looped = i == "Idle" and true or i == "ShopIdle";
        u230[i] = v231;
    end;

    local function loaded() -- Line: 1081
        -- upvalues: u230 (copy)
        for _, v in u230 do
            if v.Length <= 0 then
                return false;
            end;
        end;

        return true;
    end;

    showBox(u228, false);
    showBox(u228, false, "gingerbread");
    local u232 = "Idle";
    local u233 = false;
    local u234 = nil;
    local u235 = nil;

    local function v238(p236, p237) -- Line: 1095
        -- upvalues: u234 (ref), u230 (copy), Fade (ref), u235 (ref), u232 (ref)
        u234 = u230[p236];

        for _, v in u230 do
            if v ~= u234 and v.IsPlaying then
                v:Stop(Fade.Enter);
            end;
        end;

        u234:Play(Fade.Enter);
        u235 = os.clock() + u234.Length + Fade.MaxTransition;
        u232 = p237;
    end;

    local v239 = keeperSounds(u228, u230, p229);
    u230.Idle:Play(0);
    local v240 = 0;
    local v241 = (-1 / 0);
    local v242 = nil;

    while true do
        if not (u228:IsDescendantOf(workspace) and p229:IsDescendantOf(workspace)) then
            v239.clear();
            u2.set(false);
            u2.hold(false);

            for _, v in u230 do
                v:Stop(0);
                v:Destroy();
            end;

            return;
        end;

        local os_clock_ret = os.clock();
        local v243 = inZone(p229);
        local Character = LocalPlayer.Character;
        local v244;

        if Character == nil then
            v244 = false;
        else
            v244 = Character:FindFirstChild(Config.State) ~= nil;
        end;

        if v243 then
            v241 = os_clock_ret;
            v242 = v242 or os_clock_ret;
        else
            v242 = nil;
        end;

        local v245;

        if Character == nil or Character:FindFirstChild("Freeze") and Character:FindFirstChild("DoingEmote") == nil then
            v245 = false;
        else
            v245 = not Character:FindFirstChild("Ragdoll");
        end;

        local v246 = v243 and not v244;

        if v246 then
            if u4 or v245 then
                v245 = os_clock_ret - v242 >= Menu.Delay;
            end;
        else
            v245 = v246;
        end;

        u2.set(v245);
        local hold = u2.hold;

        if v244 then
            v244 = not Character:FindFirstChild("Freeze");
        end;

        hold(v244);

        if u3 and u230.HandOver.Length > 0 then
            local u247 = u3;
            u3 = nil;

            local function into() -- Line: 1125
                -- upvalues: u247 (copy)
                return workspace:GetServerTimeNow() - u247.Start;
            end;

            if workspace:GetServerTimeNow() - u247.Start < Config.Take then
                showBox(u228, false);
                v238("HandOver", "Idle");
                local HandOver = u230.HandOver;
                local v248 = workspace:GetServerTimeNow() - u247.Start;
                HandOver.TimePosition = math.max(v248, 0);
                HandOver:AdjustSpeed(0);
                u233 = u247;
                task.spawn(function() -- Line: 1135
                    -- upvalues: HandOver (copy), u233 (ref), u247 (copy), RunService (ref), Config (ref), showBox (ref), u228 (copy), takeBox (ref)
                    while HandOver.IsPlaying and (u233 == u247 and workspace:GetServerTimeNow() - u247.Start < 0) do
                        RunService.PreRender:Wait();
                    end;

                    if u233 ~= u247 then
                        return;
                    end;

                    HandOver:AdjustSpeed(1);
                    local v249 = nil;
                    local v250 = nil;

                    while HandOver.IsPlaying and (u233 == u247 and workspace:GetServerTimeNow() - u247.Start < Config.Take) do
                        if workspace:GetServerTimeNow() - u247.Start - HandOver.TimePosition > Config.Drift then
                            HandOver.TimePosition = workspace:GetServerTimeNow() - u247.Start;
                        end;

                        local TimePosition = HandOver.TimePosition;

                        if v249 ~= (TimePosition < Config.CookieGone) then
                            v249 = TimePosition < Config.CookieGone;
                            showBox(u228, v249, "gingerbread");
                        end;

                        if not v250 and Config.BoxShown <= TimePosition then
                            showBox(u228, true);
                            v250 = true;
                        end;

                        RunService.PreRender:Wait();
                    end;

                    if u233 ~= u247 then
                        return;
                    end;

                    HandOver:AdjustSpeed(0);
                    showBox(u228, false, "gingerbread");
                    takeBox(u228, u247.Char);

                    if u233 ~= u247 then
                        return;
                    end;

                    HandOver:AdjustSpeed(1);
                    u233 = false;
                end);
            end;
        elseif u234 then
            if u235 <= os_clock_ret or not (u233 or u234.IsPlaying and u234.TimePosition < u234.Length - Fade.EndHold) then
                u234:AdjustSpeed(0);
                u230[u232]:Play(Fade.Exit);
                u234:Stop(Fade.Exit);
                u234 = nil;
                v240 = os_clock_ret + Fade.Exit;
            end;
        elseif v240 <= os_clock_ret then
            local v251 = true;

            for _, v in u230 do
                if v.Length <= 0 then
                    v251 = false;
                    break;
                end;
            end;

            if v251 then
                local v252 = os_clock_ret - v241 <= Fade.LeaveDelay and "ShopIdle" or "Idle";

                if v252 ~= u232 then
                    v238(v252 == "ShopIdle" and "ToShop" or "ToIdle", v252);
                end;
            end;
        end;

        v239.step();
        task.wait();
    end;
end;

local function prompt(p253, p254, p255, p256) -- Line: 1198
    -- upvalues: Config (copy)
    local Give = Config.Give;
    local ProximityPrompt = Instance.new("ProximityPrompt");
    ProximityPrompt.Name = "PresentPrompt";
    ProximityPrompt.ActionText = p254;
    ProximityPrompt.ObjectText = p255;
    ProximityPrompt.HoldDuration = Give.Hold;
    ProximityPrompt.MaxActivationDistance = p256;
    ProximityPrompt.RequiresLineOfSight = false;
    ProximityPrompt.Parent = p253;

    return ProximityPrompt;
end;

local function bodyOf(p257) -- Line: 1211
    if p257:IsA("Player") then
        return p257.Character;
    end;

    return p257;
end;

local function nameOf(p258) -- Line: 1215
    if p258:IsA("Player") then
        return p258.DisplayName;
    end;

    return p258.Name;
end;

local u259 = 0;

local function spot(p260) -- Line: 1220
    -- upvalues: u259 (ref), Config (copy), Debris (copy), LocalPlayer (copy), RunService (copy)
    u259 = u259 + 1;
    local Highlight = Config.Highlight;
    local Highlight2 = Instance.new("Highlight");
    Highlight2.Name = "PresentSpot";
    Highlight2.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
    Highlight2.FillColor = Highlight.Fill;
    Highlight2.OutlineColor = Highlight.Outline;
    Highlight2.FillTransparency = 1;
    Highlight2.OutlineTransparency = 1;
    Highlight2.Parent = workspace.Thrown;
    Debris:AddItem(Highlight2, Highlight.Time + 1);
    local os_clock_ret = os.clock();
    local v261 = os_clock_ret + Highlight.Time;

    while u259 == u259 and (Highlight2.Parent and p260.Parent) do
        local os_clock_ret2 = os.clock();
        local v262 = v261 - os_clock_ret2;

        if v262 <= 0 then
            break;
        end;

        local v263;

        if p260:IsA("Player") then
            v263 = p260.Character;
        else
            v263 = p260;
        end;

        if Highlight2.Adornee ~= v263 then
            Highlight2.Adornee = v263;
        end;

        local Character = LocalPlayer.Character;
        local v264;

        if Character then
            v264 = Character:FindFirstChild("HumanoidRootPart");
        else
            v264 = Character;
        end;

        if Character then
            Character = Character:FindFirstChildOfClass("Humanoid");
        end;

        if not (v264 and (Character and Character.Health > 0)) then
            v264 = nil;
        end;

        if v263 then
            v263 = v263:FindFirstChild("HumanoidRootPart");
        end;

        if Highlight.Fade < v262 and (v264 and (v263 and (v263.Position - v264.Position).Magnitude <= Config.Give.Reach)) then
            v261 = os_clock_ret2 + Highlight.Fade;
            v262 = Highlight.Fade;
        end;

        local v265 = math.min(v262, os_clock_ret2 - os_clock_ret) / Highlight.Fade;
        local math_clamp_ret = math.clamp(v265, 0, 1);
        Highlight2.FillTransparency = 1 - (1 - Highlight.FillFade) * math_clamp_ret;
        Highlight2.OutlineTransparency = 1 - math_clamp_ret;
        RunService.PreRender:Wait();
    end;

    Highlight2:Destroy();
end;

local function lookTo(u266) -- Line: 1259
    -- upvalues: Config (copy), LocalPlayer (copy), TweenService (copy), RunService (copy)
    local Highlight = Config.Highlight;
    local Character = LocalPlayer.Character;
    local u267;

    if Character then
        u267 = Character:FindFirstChild("HumanoidRootPart");
    else
        u267 = Character;
    end;

    local u268;

    if Character then
        u268 = Character:FindFirstChildOfClass("Humanoid");
    else
        u268 = Character;
    end;

    if not (u267 and (u268 and u268.Health > 0)) then
        u267 = nil;
        Character = nil;
        u268 = nil;
    end;

    if u266:IsA("Player") then
        u266 = u266.Character;
    end;

    if u266 then
        u266 = u266:FindFirstChild("HumanoidRootPart");
    end;

    if not (u267 and u266) then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local u269, u270 = workspace_CurrentCamera.CFrame:ToOrientation();
    local _, u271 = u267.CFrame:ToOrientation();
    local os_clock_ret = os.clock();
    local u272 = not (Character:FindFirstChild("Freeze") or Character:FindFirstChild("NoRotate"));
    local u273 = nil;

    local function heading() -- Line: 1274
        -- upvalues: TweenService (ref), os_clock_ret (copy), Highlight (copy), u266 (copy), u267 (copy)
        local v274 = (os.clock() - os_clock_ret) / Highlight.Turn;
        local Value = TweenService:GetValue(math.min(v274, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
        local v275 = u266.Position - u267.Position;
        local math_atan2_ret = math.atan2(-v275.X, -v275.Z);
        local Y = v275.Y;
        local math_max_ret = math.max((v275 * Vector3.new(1, 0, 1)).Magnitude, 1);

        return Value, math_atan2_ret, math.atan2(Y, math_max_ret);
    end;

    local function toward(p276, p277, p278) -- Line: 1279
        return p276 + ((p277 - p276 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * p278;
    end;

    pcall(RunService.UnbindFromRenderStep, RunService, "PresentLook");
    RunService:BindToRenderStep("PresentLook", Enum.RenderPriority.Camera.Value + 1, function() -- Line: 1284
        -- upvalues: workspace_CurrentCamera (copy), u266 (copy), u267 (copy), RunService (ref), heading (copy), Highlight (copy), u269 (copy), u270 (copy)
        if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Custom or not (u266.Parent and u267.Parent) then
            RunService:UnbindFromRenderStep("PresentLook");

            return;
        end;

        local v279, v280, v281 = heading();
        local v282 = v281 - math.rad(Highlight.Tilt);
        local math_clamp_ret = math.clamp(v282, -1.0471975511965976, 0.3490658503988659);
        local Position = workspace_CurrentCamera.Focus.Position;
        local Magnitude = (workspace_CurrentCamera.CFrame.Position - Position).Magnitude;
        local v283 = u269;
        local v284 = u270;
        local CFrame_fromOrientation_ret = CFrame.fromOrientation(v283 + ((math_clamp_ret - v283 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v279, v284 + ((v280 - v284 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v279, 0);
        workspace_CurrentCamera.CFrame = CFrame.new(Position) * CFrame_fromOrientation_ret * CFrame.new(0, 0, Magnitude);

        if v279 >= 1 then
            RunService:UnbindFromRenderStep("PresentLook");
        end;
    end);
    u273 = RunService.PreSimulation:Connect(function() -- Line: 1299
        -- upvalues: u272 (copy), u266 (copy), u267 (copy), u268 (copy), Character (copy), u273 (ref), heading (copy), u271 (copy)
        if not (u272 and (u266.Parent and (u267.Parent and (u268.MoveDirection.Magnitude <= 0.05 and not Character:FindFirstChild("Freeze"))))) then
            u273:Disconnect();

            return;
        end;

        local v285, v286 = heading();
        local v287 = u271;
        u267.CFrame = CFrame.new(u267.Position) * CFrame.Angles(0, v287 + ((v286 - v287 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v285, 0);

        if v285 >= 1 then
            u273:Disconnect();
        end;
    end);
end;

function u1.picker(u288) -- Line: 1312
    -- upvalues: LocalPlayer (copy), Menu (copy), UserInputService (copy), sound (copy), Config (copy), spot (copy), lookTo (copy), Players (copy), CollectionService (copy)
    local Frame = LocalPlayer.PlayerGui.Gifting.Frame;
    local ImageButton = Frame.Client.ImageButton;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "PickerCatcher";
    TextButton.AutoButtonColor = false;
    TextButton.Selectable = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.Text = "";
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.ZIndex = 5;
    TextButton.Visible = false;
    TextButton.Parent = u288;
    local u289 = Frame.ReceiverMagic.Receiver:Clone();
    u289.Name = "PresentPicker";
    u289.AnchorPoint = Vector2.new(0.5, 1);
    u289.Active = true;
    u289.ZIndex = 6;
    u289.Visible = false;
    u289.Parent = u288;
    local ScrollingFrame = u289.ScrollingFrame;
    local TextBox = u289.TextBox;

    for _, child in ScrollingFrame:GetChildren() do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;

    TextBox.Text = "";
    TextBox.Visible = true;
    u289.Frame.Visible = true;
    local u290 = {};
    local u291 = {};
    local u292 = {};
    local u293 = false;

    local function filter() -- Line: 1347
        -- upvalues: TextBox (copy), u290 (copy)
        local string_lower_ret = string.lower(TextBox.Text);

        for i, v in u290 do
            local string_lower_ret2 = string.lower(i.Name);
            local v294;

            if string.sub(string_lower_ret2, 1, #string_lower_ret) == string_lower_ret then
                v294 = true;
            else
                local string_lower = string.lower;
                local v295;

                if i:IsA("Player") then
                    v295 = i.DisplayName;
                else
                    v295 = i.Name;
                end;

                local v296 = string_lower(v295);
                v294 = string.sub(v296, 1, #string_lower_ret) == string_lower_ret;
            end;

            v.Visible = v294;
        end;
    end;

    local function fit() -- Line: 1354
        -- upvalues: ScrollingFrame (copy), ImageButton (copy), u291 (copy), u290 (copy)
        local v297 = ScrollingFrame.AbsoluteSize.X * 0.95;
        local v298 = v297 / ImageButton.UIAspectRatioConstraint.AspectRatio;

        for i, v in u291 do
            u290[v].Size = UDim2.fromOffset(v297, v298);
            u290[v].LayoutOrder = i;
        end;

        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, ScrollingFrame.UIListLayout.AbsoluteContentSize.Y);
    end;

    local function add(u299) -- Line: 1364
        -- upvalues: LocalPlayer (ref), u290 (copy), ImageButton (copy), Menu (ref), UserInputService (ref), sound (ref), Config (ref), u292 (copy), spot (ref), lookTo (ref), ScrollingFrame (copy)
        if u299 == LocalPlayer or u290[u299] then
            return;
        end;

        local u300 = ImageButton:Clone();
        local TextLabel = u300.TextLabel;
        local v301;

        if u299:IsA("Player") then
            v301 = u299.DisplayName;
        else
            v301 = u299.Name;
        end;

        TextLabel.Text = v301;
        u300.TextLabel.TextLabel.Text = string.format("(@%s)", u299.Name);
        local Avatar = u300.Avatar;
        local v302;

        if u299:IsA("Player") then
            v302 = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", u299.UserId);
        else
            v302 = Menu.RollIcon;
        end;

        Avatar.Image = v302;
        u300.MouseEnter:Connect(function() -- Line: 1372
            -- upvalues: u300 (copy)
            u300.BackgroundTransparency = 0.75;
        end);
        u300.MouseLeave:Connect(function() -- Line: 1375
            -- upvalues: u300 (copy)
            u300.BackgroundTransparency = 1;
        end);
        local u303 = nil;
        u300.MouseEnter:Connect(function() -- Line: 62
            -- upvalues: UserInputService (ref), u303 (copy), sound (ref), Menu (ref)
            if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch and (not u303 or u303()) then
                sound(Menu.Hover);
            end;
        end);
        u300.Activated:Connect(function() -- Line: 1379
            -- upvalues: sound (ref), Config (ref), u292 (ref), u299 (copy), spot (ref), lookTo (ref)
            sound(Config.Give.ClickSound);
            u292.set(false);

            if u299.Parent then
                task.spawn(spot, u299);
                lookTo(u299);
            end;
        end);
        u290[u299] = u300;
        u300.Parent = ScrollingFrame;
    end;

    local function rebuild() -- Line: 1391
        -- upvalues: u290 (copy), Players (ref), add (copy), CollectionService (ref), LocalPlayer (ref), u291 (copy), filter (copy), fit (copy)
        for i, v in u290 do
            if not i.Parent then
                v:Destroy();
                u290[i] = nil;
            end;
        end;

        for _, v in Players:GetPlayers() do
            add(v);
        end;

        for _, v in CollectionService:GetTagged("GiftDummy") do
            if v:GetAttribute("GiftOwner") == LocalPlayer.UserId and v.Parent then
                add(v);
            end;
        end;

        table.clear(u291);

        for i in u290 do
            table.insert(u291, i);
        end;

        table.sort(u291, function(p304, p305) -- Line: 1410
            local string_lower = string.lower;
            local v306;

            if p304:IsA("Player") then
                v306 = p304.DisplayName;
            else
                v306 = p304.Name;
            end;

            local v307 = string_lower(v306);
            local string_lower2 = string.lower;
            local v308;

            if p305:IsA("Player") then
                v308 = p305.DisplayName;
            else
                v308 = p305.Name;
            end;

            return v307 < string_lower2(v308);
        end);
        filter();
        fit();
    end;

    function u292.set(p309) -- Line: 1417
        -- upvalues: u289 (copy), TextButton (copy), UserInputService (ref), TextBox (copy), ScrollingFrame (copy), rebuild (copy), u293 (ref), u288 (copy)
        if u289.Visible == p309 then
            return;
        end;

        u289.Visible = p309;
        local v310;

        if p309 then
            v310 = UserInputService.PreferredInput ~= Enum.PreferredInput.Touch;
        else
            v310 = p309;
        end;

        TextButton.Visible = v310;

        if p309 then
            TextBox.Text = "";
            ScrollingFrame.CanvasPosition = Vector2.zero;
            rebuild();
        else
            TextBox:ReleaseFocus();
        end;

        if not (p309 and (UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and shared.virtualcursor)) then
            if u293 then
                u293 = false;
                shared.virtualcursor(false);
            end;

            return;
        end;

        u293 = true;
        shared.virtualcursor(true, u288);
    end;

    function u292.toggle() -- Line: 1439
        -- upvalues: sound (ref), Config (ref), u292 (copy), u289 (copy)
        sound(Config.Give.ClickSound);
        u292.set(not u289.Visible);
    end;

    function u292.place(p311, p312) -- Line: 1444
        -- upvalues: u289 (copy), u288 (copy)
        if not u289.Visible then
            return;
        end;

        local math_clamp_ret = math.clamp(u288.AbsoluteSize.Y * 0.36, 190, 420);
        local math_min_ret = math.min(math_clamp_ret, p312 - 50);
        local math_max_ret = math.max(math_min_ret, 120);
        local math_max_ret2 = math.max(math_max_ret * 0.893, 190);
        local math_clamp_ret2 = math.clamp(p311, math_max_ret2 / 2 + 8, u288.AbsoluteSize.X - math_max_ret2 / 2 - 8);
        u289.Size = UDim2.fromOffset(math_max_ret2, math_max_ret);
        u289.Position = UDim2.fromOffset(math_clamp_ret2, p312);
    end;

    TextButton.Activated:Connect(function() -- Line: 1456
        -- upvalues: u292 (copy)
        u292.set(false);
    end);
    TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1459
        -- upvalues: filter (copy), ScrollingFrame (copy)
        filter();
        ScrollingFrame.CanvasPosition = Vector2.zero;
    end);
    ScrollingFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit);
    ScrollingFrame.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(fit);

    local function changed() -- Line: 1465
        -- upvalues: u289 (copy), rebuild (copy)
        if u289.Visible then
            task.defer(rebuild);
        end;
    end;

    Players.PlayerAdded:Connect(changed);
    Players.PlayerRemoving:Connect(changed);

    return u292;
end;

local function givePrompt(p313, p314) -- Line: 1475
    -- upvalues: Config (copy), Players (copy), CollectionService (copy), LocalPlayer (copy), Fx (copy)
    local Give = Config.Give;
    local HumanoidRootPart = p313:FindFirstChild("HumanoidRootPart");
    local v315 = nil;
    local v316 = nil;

    while HumanoidRootPart and p314.Parent == p313 do
        local u317 = nil;
        local Reach = Give.Reach;

        if not (p313:FindFirstChild("Freeze") or (p314:GetAttribute("Opening") or p314:GetAttribute("Kept"))) then
            local Players2 = Players:GetPlayers();

            for _, v in CollectionService:GetTagged("GiftDummy") do
                if v:GetAttribute("GiftOwner") == LocalPlayer.UserId and v.Parent then
                    table.insert(Players2, v);
                end;
            end;

            for _, v in Players2 do
                local v318;

                if v == LocalPlayer then
                    v318 = false;
                elseif v:IsA("Player") then
                    v318 = v.Character;
                else
                    v318 = v;
                end;

                local v319;

                if v318 then
                    v319 = v318:FindFirstChild("HumanoidRootPart");
                else
                    v319 = v318;
                end;

                local v320;

                if v318 then
                    v320 = v318:FindFirstChildOfClass("Humanoid");
                else
                    v320 = v318;
                end;

                if v319 and (v320 and (v320.Health > 0 and not (v318:FindFirstChild(Config.State) or v318:FindFirstChild("Freeze")))) then
                    local v321 = v319.Position - HumanoidRootPart.Position;
                    local v322 = v321.Magnitude - (v == v315 and 1 or 0);

                    if v322 < Reach and math.abs(v321.Y) <= Give.Height then
                        u317 = v;
                        Reach = v322;
                    end;
                end;
            end;
        end;

        if u317 ~= v315 or v316 and not v316.Parent then
            if v316 then
                v316:Destroy();
                v316 = nil;
            end;

            v315 = u317;

            if u317 then
                local v323 = u317;

                if v323:IsA("Player") then
                    v323 = v323.Character;
                end;

                local HumanoidRootPart2 = v323.HumanoidRootPart;
                local GiveText = Give.GiveText;
                local v324 = u317;
                local v325;

                if v324:IsA("Player") then
                    v325 = v324.DisplayName;
                else
                    v325 = v324.Name;
                end;

                local v326 = Give.Reach + 1;
                local Give2 = Config.Give;
                v316 = Instance.new("ProximityPrompt");
                v316.Name = "PresentPrompt";
                v316.ActionText = GiveText;
                v316.ObjectText = v325;
                v316.HoldDuration = Give2.Hold;
                v316.MaxActivationDistance = v326;
                v316.RequiresLineOfSight = false;
                v316.Parent = HumanoidRootPart2;
                v316.Triggered:Connect(function() -- Line: 1509
                    -- upvalues: Fx (ref), u317 (ref)
                    Fx:FireServer("Offer", u317);
                end);
            end;
        end;

        task.wait(0.1);
    end;

    if v316 then
        v316:Destroy();
    end;
end;

local u327 = {};
local u328 = 0;

local function counter() -- Line: 1523
    -- upvalues: LocalPlayer (copy), u327 (copy), UserInputService (copy)
    local GingerbreadHUD = LocalPlayer.PlayerGui:FindFirstChild("GingerbreadHUD");

    if GingerbreadHUD then
        GingerbreadHUD = GingerbreadHUD:FindFirstChild("HUD");
    end;

    if GingerbreadHUD then
        GingerbreadHUD.Visible = next(u327) == nil and true or UserInputService.PreferredInput == Enum.PreferredInput.Touch;
    end;
end;

local function offered(p329) -- Line: 1531
    -- upvalues: Config (copy), u327 (copy), script_Parent (copy), LocalPlayer (copy), UserInputService (copy), u328 (ref), sound (copy), Menu (copy), Fx (copy)
    local Give = Config.Give;
    local From = p329.From;

    if not From then
        return;
    end;

    if u327[From] then
        u327[From]:Destroy();
        u327[From] = nil;
    end;

    local v330;

    if From:IsA("Player") then
        v330 = From.Character;
    else
        v330 = From;
    end;

    local Requests = script_Parent:FindFirstChild("Requests");

    if not (p329.For and (v330 and Requests)) then
        return;
    end;

    local PresentRequests = LocalPlayer.PlayerGui:FindFirstChild("PresentRequests");

    if not PresentRequests then
        PresentRequests = Requests:Clone();
        PresentRequests.Name = "PresentRequests";
        PresentRequests.Frame.Frame:Destroy();
        PresentRequests.Parent = LocalPlayer.PlayerGui;
    end;

    local v331;

    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
        v331 = Enum.VerticalAlignment.Center;
    else
        v331 = Enum.VerticalAlignment.Bottom;
    end;

    PresentRequests.Frame.UIListLayout.VerticalAlignment = v331;
    u328 = u328 + 1;
    local u332 = Requests.Frame.Frame:Clone();
    local TextLabel = u332.TextLabel;
    u332.Name = "Request";
    u332.LayoutOrder = u328;
    TextLabel.Text = Give.RequestText;
    local TextLabel2 = TextLabel.TextLabel;
    local v333;

    if From:IsA("Player") then
        v333 = From.DisplayName;
    else
        v333 = From.Name;
    end;

    TextLabel2.Text = v333;
    u327[From] = u332;
    local u334 = nil;
    TextLabel.Accept.MouseEnter:Connect(function() -- Line: 62
        -- upvalues: UserInputService (ref), u334 (copy), sound (ref), Menu (ref)
        if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch and (not u334 or u334()) then
            sound(Menu.Hover);
        end;
    end);
    local u335 = nil;
    TextLabel.Deny.MouseEnter:Connect(function() -- Line: 62
        -- upvalues: UserInputService (ref), u335 (copy), sound (ref), Menu (ref)
        if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch and (not u335 or u335()) then
            sound(Menu.Hover);
        end;
    end);
    TextLabel.Accept.Activated:Connect(function() -- Line: 1564
        -- upvalues: sound (ref), Give (copy), Fx (ref), From (copy)
        sound(Give.ClickSound);
        Fx:FireServer("Accept", From);
    end);
    TextLabel.Deny.Activated:Connect(function() -- Line: 1568
        -- upvalues: sound (ref), Give (copy), Fx (ref), From (copy), u332 (copy)
        sound(Give.ClickSound);
        Fx:FireServer("Deny", From);
        u332:Destroy();
    end);
    local SliceScale = u332.SliceScale;
    u332:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 1574, Name: fit
        -- upvalues: u332 (copy), SliceScale (copy), Give (copy)
        u332.SliceScale = SliceScale * math.clamp(u332.AbsoluteSize.Y / Give.RequestHeight, 0.1, 1);
    end);
    u332.Parent = PresentRequests.Frame;
    u332.SliceScale = SliceScale * math.clamp(u332.AbsoluteSize.Y / Give.RequestHeight, 0.1, 1);
    local GingerbreadHUD = LocalPlayer.PlayerGui:FindFirstChild("GingerbreadHUD");

    if GingerbreadHUD then
        GingerbreadHUD = GingerbreadHUD:FindFirstChild("HUD");
    end;

    if GingerbreadHUD then
        GingerbreadHUD.Visible = next(u327) == nil and true or UserInputService.PreferredInput == Enum.PreferredInput.Touch;
    end;

    sound(Give.RequestSound);
    local v336 = os.clock() + p329.For;

    while os.clock() < v336 and u332.Parent do
        local Character = LocalPlayer.Character;

        if not (From.Parent and (v330:FindFirstChild(Config.State) and not (v330:FindFirstChild("Freeze") or Character and Character:FindFirstChild(Config.State)))) then
            break;
        end;

        task.wait(0.1);
    end;

    u332:Destroy();

    if u327[From] == u332 then
        u327[From] = nil;
    end;

    local GingerbreadHUD2 = LocalPlayer.PlayerGui:FindFirstChild("GingerbreadHUD");

    if GingerbreadHUD2 then
        GingerbreadHUD2 = GingerbreadHUD2:FindFirstChild("HUD");
    end;

    if GingerbreadHUD2 then
        GingerbreadHUD2.Visible = next(u327) == nil and true or UserInputService.PreferredInput == Enum.PreferredInput.Touch;
    end;
end;

local u337 = {
    [Enum.AnimationPriority.Core] = 1,
    [Enum.AnimationPriority.Idle] = 2,
    [Enum.AnimationPriority.Movement] = 3
};

local function playRest(p338, p339) -- Line: 1598
    -- upvalues: u337 (copy)
    local v340 = nil;

    for _, v in p338:GetPlayingAnimationTracks() do
        if u337[v.Priority] and (v.Looped and (v.Animation and (v.WeightTarget > 0.5 and (not v340 or u337[v.Priority] > u337[v340.Priority])))) then
            v340 = v;
        end;
    end;

    if not v340 then
        return nil;
    end;

    local v341 = p338:LoadAnimation(v340.Animation);
    v341.Priority = Enum.AnimationPriority.Action4;
    v341.Looped = true;
    v341:Play(p339, 1, v340.Speed);
    v341.TimePosition = v340.TimePosition;

    return v341;
end;

local function playOnce(p342, p343, p344, p345, p346, p347, p348, p349) -- Line: 1616
    -- upvalues: RunService (copy), playRest (copy)
    local v350 = p342:FindFirstChildOfClass("Humanoid");

    if v350 then
        v350 = v350:FindFirstChildOfClass("Animator");
    end;

    if not v350 then
        return;
    end;

    local Animation = Instance.new("Animation");
    Animation.AnimationId = p343;
    local v351 = v350:LoadAnimation(Animation);
    local v352 = nil;
    local v353;

    if p349 then
        v353 = Enum.AnimationPriority.Action3;
    else
        v353 = Enum.AnimationPriority.Action4;
    end;

    v351.Priority = v353;
    v351.Looped = false;

    while workspace:GetServerTimeNow() < p345 do
        RunService.PreSimulation:Wait();
    end;

    v351:Play(p344);
    local v354 = os.clock() + 2;

    while v351.Length <= 0 and (os.clock() < v354 and p342:FindFirstChild("Freeze")) do
        RunService.PreSimulation:Wait();
    end;

    local v355 = workspace:GetServerTimeNow() - p345;

    if v355 > 0.15 and v355 < p346 then
        v351.TimePosition = v355;
    end;

    while (v351.IsPlaying or p348 and workspace:GetServerTimeNow() - p345 < p346 - 0.04) and (v351.TimePosition < p346 - 0.04 and p342:FindFirstChild("Freeze")) do
        local v356 = workspace:GetServerTimeNow() - p345;

        if not v351.IsPlaying then
            v351:Play(p344);
            v351.TimePosition = v356;
        end;

        if p348 and (v356 < p346 - 0.04 and p348 < v356 - v351.TimePosition) then
            v351.TimePosition = v356;
        end;

        if p349 and (not v352 and v351.TimePosition >= p349.At) then
            v352 = playRest(v350, p349.Fade);
            p349 = nil;
        end;

        RunService.PreSimulation:Wait();
    end;

    if p342:FindFirstChild("Freeze") then
        v351:AdjustSpeed(0);
        local v357 = os.clock() + 1;

        while os.clock() < v357 and (p342:FindFirstChild("Freeze") and not p347()) do
            RunService.PreSimulation:Wait();
        end;
    end;

    v351:Stop(v352 and v352.WeightCurrent > 0.95 and 0 or 0.2);
    task.delay(0.5, v351.Destroy, v351);

    if v352 then
        v352:Stop(0.2);
        task.delay(0.5, v352.Destroy, v352);
    end;
end;

local function piece(p358, p359) -- Line: 1669
    for _, child in p358:GetChildren() do
        if child.Name == p359 and (child:IsA("BasePart") and child:FindFirstChildWhichIsA("MeshPart", true)) then
            return child;
        end;
    end;

    return nil;
end;

local function present(p360) -- Line: 1678
    -- upvalues: Config (copy), piece (copy)
    local v361 = p360 and p360.Parent and p360:FindFirstChild(Config.Present);

    if v361 then
        v361 = v361:FindFirstChild("MasterBox");
    end;

    if v361 and (v361:FindFirstChild("Hold") and (piece(v361, "Bottom") and piece(v361, "Top"))) then
        return v361;
    end;

    return nil;
end;

local function giveSound(p362, p363) -- Line: 1684
    -- upvalues: SoundService (copy), script_Parent (copy)
    local Sound = Instance.new("Sound");
    Sound.Name = p363;
    Sound.SoundId = p362.Id;
    Sound.Volume = p362.Volume;
    Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
    Sound.RollOffMinDistance = p362.Range[1];
    Sound.RollOffMaxDistance = p362.Range[2];
    Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
    Sound.Parent = script_Parent;

    return Sound;
end;

local u364 = giveSound(Config.Give.Sound, "PresentGive");
local u365 = giveSound(Config.Give.Aww, "PresentAww");

local function giving(u366) -- Line: 1700
    -- upvalues: Config (copy), u364 (ref), giveSound (copy), Debris (copy), u365 (ref), LocalPlayer (copy), glideTo (copy), u1 (copy), playOnce (copy), present (copy), piece (copy), RunService (copy)
    local Give = Config.Give;
    local From = u366.From;
    local To = u366.To;

    if not (From and To) then
        return;
    end;

    local function _() -- Line: 1706
        -- upvalues: u366 (copy)
        return workspace:GetServerTimeNow() - u366.Start;
    end;

    local v367 = u364;
    u364 = giveSound(Give.Sound, "PresentGive");
    v367.Parent = From:FindFirstChild("HumanoidRootPart");
    Debris:AddItem(v367, 6);
    local task_delay = task.delay;
    local v368 = u366.Start + Give.Catch - workspace:GetServerTimeNow();
    task_delay(math.max(v368, 0), function() -- Line: 1714
        -- upvalues: To (copy), u365 (ref), giveSound (ref), Give (copy), Debris (ref)
        local v369 = To.Parent and To:FindFirstChild("HumanoidRootPart");

        if not v369 then
            return;
        end;

        local v370 = u365;
        u365 = giveSound(Give.Aww, "PresentAww");
        v370.Parent = v369;
        v370:Play();
        Debris:AddItem(v370, 4);
    end);
    local Character = LocalPlayer.Character;
    local v371 = false;

    for i, v in {
        [From] = u366.FromSpot,
        [To] = u366.ToSpot
    } do
        glideTo(v, Give.Lead + Give.Length + 0.5, i);
    end;

    if Character and (Character == From or Character == To) then
        if Character == From then
            u1.handing = u366.Start;
        end;

        local v372;

        if Character == From then
            v372 = Give.Giver;
        else
            v372 = Give.Receiver;
        end;

        local function v373() -- Line: 1733
            -- upvalues: Character (copy), From (copy), Config (ref)
            if Character == From then
                return not Character:FindFirstChild(Config.State);
            end;

            return Character:FindFirstChild(Config.State) ~= nil;
        end;

        local v374;

        if Character == From then
            v374 = Give.Settle;
        else
            v374 = nil;
        end;

        task.spawn(playOnce, Character, v372, Give.Fade, u366.Start, Give.Length, v373, nil, v374);
    end;

    local v375 = u366.Start + Give.Length + 2;
    local v376 = nil;

    while workspace:GetServerTimeNow() < v375 do
        if v371 or workspace:GetServerTimeNow() - u366.Start < 0 then
            if v367.Playing and v367.TimePosition > 0 then
                local v377 = v367.TimePosition - (workspace:GetServerTimeNow() - u366.Start);

                if math.abs(v377) > 0.12 then
                    v367.TimePosition = workspace:GetServerTimeNow() - u366.Start;
                end;
            end;
        else
            v367.TimePosition = workspace:GetServerTimeNow() - u366.Start;
            v367:Play();
            v371 = true;
        end;

        local v378 = present(To);
        local v379 = To.Parent and To:FindFirstChild("HumanoidRootPart");

        if v378 and v379 then
            if v376 then
                u1.glide(v378.Hold, v379, v376, Config.Carry.Fade);
            end;

            return;
        end;

        local v380 = present(From);

        if v380 then
            local CFrame_new_ret = CFrame.new((v380.CFrame:PointToObjectSpace(piece(v380, "Bottom").Position)));
            v376 = v380.CFrame * CFrame_new_ret * CFrame.Angles(0, 3.141592653589793, 0) * CFrame_new_ret:Inverse();
        end;

        RunService.PreRender:Wait();
    end;
end;

local u381 = nil;

local function toss(p382, p383) -- Line: 1766
    -- upvalues: Config (copy), piece (copy), LocalPlayer (copy), RunService (copy)
    local Unwrap = Config.Unwrap;
    local u384 = p382.Parent:Clone();
    u384.Name = "OpenedPresent";

    for _, descendant in u384:GetDescendants() do
        if descendant:IsA("Motor6D") then
            descendant:Destroy();
        elseif descendant:IsA("BasePart") then
            descendant.CanQuery = false;
            descendant.CanTouch = false;
        end;
    end;

    local MasterBox = u384:FindFirstChild("MasterBox");
    local u385 = piece(MasterBox, "Top");
    MasterBox.Anchored = true;
    piece(MasterBox, "Bottom").Anchored = true;
    u385.CanCollide = true;
    u385.CustomPhysicalProperties = PhysicalProperties.new(0.2, 0.7, 0.25);

    for _, v in { p383, LocalPlayer.Character } do
        for _, child in v:GetChildren() do
            if child:IsA("BasePart") then
                local NoCollisionConstraint = Instance.new("NoCollisionConstraint");
                NoCollisionConstraint.Part0 = u385;
                NoCollisionConstraint.Part1 = child;
                NoCollisionConstraint.Parent = u385;
            end;
        end;
    end;

    local v386 = p382.CFrame:VectorToWorldSpace(Unwrap.Throw);
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterDescendantsInstances = { workspace:FindFirstChild("Live"), workspace:FindFirstChild("Thrown"), p383 };
    RaycastParams_new_ret.RespectCanCollide = true;
    local Vector3_new_ret = Vector3.new(p382.Position.X, u385.Position.Y, p382.Position.Z);
    local v387 = u385.Position - Vector3_new_ret;
    local v388;

    if v387.Magnitude > 0.01 then
        v388 = workspace:Raycast(Vector3_new_ret, v387 + v387.Unit * 1.5, RaycastParams_new_ret);
    else
        v388 = false;
    end;

    if v388 then
        u385.CFrame = u385.CFrame.Rotation + Vector3_new_ret + v387.Unit * math.max(v388.Distance - 1.6, 0);
        v386 = v388.Normal * 6;
    end;

    u384.Parent = workspace:FindFirstChild("Thrown") or workspace;
    u385.AssemblyLinearVelocity = v386;
    u385.AssemblyAngularVelocity = p382.CFrame:VectorToWorldSpace(Unwrap.Spin);
    local Position = u385.Position;
    task.delay(0.2, function() -- Line: 1809
        -- upvalues: u385 (copy), Position (copy)
        if (u385.Position - Position).Magnitude < 0.05 then
            u385:Destroy();
        end;
    end);
    task.delay(Unwrap.Stay, function() -- Line: 1814
        -- upvalues: u384 (copy), Unwrap (copy), RunService (ref)
        local os_clock_ret = os.clock();

        while u384.Parent and os.clock() - os_clock_ret < Unwrap.Vanish do
            for _, descendant in u384:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.LocalTransparencyModifier = (os.clock() - os_clock_ret) / Unwrap.Vanish;
                end;
            end;

            RunService.PreRender:Wait();
        end;

        u384:Destroy();
    end);

    return u384;
end;

local function lights(p389, p390) -- Line: 1829
    for _, descendant in p389:GetDescendants() do
        if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
            descendant.Enabled = p390;
        end;
    end;
end;

local function burst(p391) -- Line: 1837
    for _, descendant in p391:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant:Emit(descendant:GetAttribute("EmitCount") or 1);
        end;
    end;
end;

local u392 = giveSound(Config.Unwrap.Sound, "PresentOpen");

local function unwrapping(p393) -- Line: 1847
    -- upvalues: Config (copy), present (copy), script_Parent (copy), piece (copy), Debris (copy), LocalPlayer (copy), playOnce (copy), u392 (ref), giveSound (copy), burst (copy), u381 (ref), lights (copy), toss (copy), RunService (copy)
    local Unwrap = Config.Unwrap;
    local Char = p393.Char;
    local v394 = present(Char);

    if not v394 then
        return;
    end;

    local v395 = script_Parent.OpenVFX:Clone();
    local Enable = v395.Enable;
    local Emit1 = v395.Emit1;
    local v396 = v395["Emit1.5"];
    local v397 = piece(v394, "Bottom");
    local CFrame2 = v397.CFrame;
    Enable.CFrame = v397.CFrame;
    Emit1.CFrame = CFrame2;
    v395.Parent = workspace:FindFirstChild("Thrown") or workspace;
    Debris:AddItem(v395, Unwrap.Length + 8);

    local function kick() -- Line: 1860
        -- upvalues: Char (copy), LocalPlayer (ref), Unwrap (copy)
        if Char == LocalPlayer.Character and shared.addshake then
            shared.addshake(Unwrap.Shake);
        end;
    end;

    local v398 = false;
    local v399 = false;
    local v400 = false;
    local v401 = nil;

    if Char == LocalPlayer.Character then
        task.spawn(playOnce, Char, Unwrap.Anim, Unwrap.Fade, p393.Start, Unwrap.Length, function() -- Line: 1868
            return false;
        end, Unwrap.Drift, Unwrap.Settle);
    end;

    local v402 = Char:FindFirstChildOfClass("Humanoid");

    if v402 then
        v402 = v402:FindFirstChildOfClass("Animator");
    end;

    local v403 = Unwrap.Anim:match("%d+");
    local v404 = nil;
    local v405 = false;
    local v406 = false;
    local v407 = u392;
    u392 = giveSound(Unwrap.Sound, "PresentOpen");
    v407.Parent = Emit1;
    local v408 = false;

    while v394:IsDescendantOf(workspace) do
        if not v404 and v402 then
            for _, v in v402:GetPlayingAnimationTracks() do
                if v.Animation and v.Animation.AnimationId:match("%d+") == v403 then
                    v404 = v;
                end;
            end;
        end;

        local v409 = workspace:GetServerTimeNow() - p393.Start;
        local v410;

        if v404 and v404.IsPlaying then
            v410 = v404.TimePosition;
        else
            v410 = v409 <= 1 and 0 or v409;
        end;

        local CFrame3 = v397.CFrame;
        Enable.CFrame = v397.CFrame;
        Emit1.CFrame = CFrame3;

        if v410 > 0 and not v408 then
            v407.TimePosition = v410;
            v407:Play();
            v408 = true;
        end;

        if Unwrap.Hit <= v410 and not v398 then
            v398 = true;
            burst(Emit1);

            if Char == LocalPlayer.Character and shared.addshake then
                shared.addshake(Unwrap.Shake);
            end;
        end;

        if Unwrap.Land <= v410 and not v399 then
            v399 = true;
            local HumanoidRootPart = Char:FindFirstChild("HumanoidRootPart");

            if HumanoidRootPart then
                v396.CFrame = HumanoidRootPart.CFrame * Unwrap.LandAt;
                burst(v396);

                if Char == LocalPlayer.Character and shared.addshake then
                    shared.addshake(Unwrap.Shake);
                end;
            end;
        end;

        if Unwrap.Pop <= v410 and not v405 then
            v405 = true;
            u381({
                Quiet = true,
                At = v394.CFrame,
                Floor = Unwrap.Floor
            });
            lights(Enable, true);
            burst(Emit1);

            if Char == LocalPlayer.Character and shared.addshake then
                shared.addshake(Unwrap.Shake);
            end;
        end;

        if Unwrap.Toss <= v410 and not v406 then
            v401 = toss(v394, Char);
            v397 = piece(v401.MasterBox, "Bottom");
            lights(v394.Parent, false);
            v406 = true;
        end;

        if Unwrap.Done <= v410 and not v400 then
            lights(Enable, false);
            v400 = true;
        end;

        if v406 then
            for _, descendant in v394.Parent:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.LocalTransparencyModifier = 1;
                end;
            end;
        end;

        RunService.PreRender:Wait();
    end;

    lights(Enable, false);

    if v401 then
        lights(v401, false);
    end;

    Debris:AddItem(v395, 3);
end;

local u411 = setmetatable({}, {
    __mode = "k"
});

function u1.caught(p412) -- Line: 1946
    -- upvalues: u411 (copy)
    u411[p412] = os.clock();
end;

local function catching(u413, u414) -- Line: 1950
    -- upvalues: Config (copy), u411 (copy), RunService (copy)
    local Catch = Config.Catch;
    local u415 = u413:FindFirstChildOfClass("Humanoid");
    local v416;

    if u415 then
        v416 = u415:FindFirstChildOfClass("Animator");
    else
        v416 = u415;
    end;

    if not v416 then
        return;
    end;

    local Animation = Instance.new("Animation");
    Animation.AnimationId = Catch.Anim;
    local v417 = v416:LoadAnimation(Animation);
    v417.Priority = Enum.AnimationPriority.Action4;
    v417.Looped = false;
    v417:Play(Catch.Fade, 1, 0);

    local function on() -- Line: 1963
        -- upvalues: u414 (copy), u413 (copy), u415 (copy)
        local v418;

        if u414.Parent == u413 then
            v418 = u414:GetAttribute("Catching") and u415.Health > 0;
        else
            v418 = false;
        end;

        return v418;
    end;

    local v419 = os.clock() + Catch.Wait;

    while true do
        local v420;

        if u414.Parent == u413 then
            v420 = u414:GetAttribute("Catching") and u415.Health > 0;
        else
            v420 = false;
        end;

        if not (v420 and (os.clock() - (u411[u413] or (-1 / 0)) > 2 and os.clock() < v419)) then
            break;
        end;

        RunService.PreSimulation:Wait();
    end;

    v417:AdjustSpeed(1);

    while true do
        local v421;

        if u414.Parent == u413 then
            v421 = u414:GetAttribute("Catching") and u415.Health > 0;
        else
            v421 = false;
        end;

        if not (v421 and (v417.IsPlaying and v417.TimePosition < Catch.Length - 0.04)) then
            v417:Stop(0.2);
            task.delay(0.5, v417.Destroy, v417);

            return;
        end;

        RunService.PreSimulation:Wait();
    end;
end;

local function carry(p422, p423) -- Line: 1978
    -- upvalues: Config (copy), u1 (copy), RunService (copy)
    local v424 = p422:FindFirstChildOfClass("Humanoid");
    local v425;

    if v424 then
        v425 = v424:FindFirstChildOfClass("Animator");
    else
        v425 = v424;
    end;

    if not v425 then
        return;
    end;

    local u426 = {};

    for _, v in { "Idle", "Walk" } do
        local Animation = Instance.new("Animation");
        Animation.AnimationId = Config.Carry[v];
        local v427 = v425:LoadAnimation(Animation);
        v427.Priority = Enum.AnimationPriority.Action2;
        v427.Looped = true;
        u426[v] = v427;
    end;

    local v428 = nil;
    local v429 = 1;
    local u430 = 0;

    local function play(p431, p432) -- Line: 1996
        -- upvalues: u426 (copy), u430 (ref)
        u426[p431]:Play(p432);

        if p431 == "Walk" then
            u426.Walk.TimePosition = u430;
        end;
    end;

    while p423.Parent == p422 and (v424.Health > 0 and not p423:GetAttribute("Opening")) do
        local v433 = v424.MoveDirection.Magnitude > 0.05 and "Walk" or "Idle";
        local v434 = workspace:GetServerTimeNow() - (u1.handing or (-1 / 0));

        if v434 > 0.3 and (v434 < Config.Give.Length + 1 and p422:FindFirstChild("Freeze")) then
            v433 = nil;
        end;

        if v433 == v428 then
            if v433 and not u426[v433].IsPlaying then
                u426[v433]:Play(0.1);

                if v433 == "Walk" then
                    u426.Walk.TimePosition = u430;
                end;
            end;
        else
            if v428 then
                u426[v428]:Stop(Config.Carry.Fade);
            end;

            if v433 then
                u426[v433]:Play(Config.Carry.Fade);

                if v433 == "Walk" then
                    u426.Walk.TimePosition = u430;
                    v428 = v433;
                else
                    v428 = v433;
                end;
            else
                v428 = v433;
            end;
        end;

        v429 = v433 == "Walk" and v424.RootPart and (v424.MoveDirection:Dot(v424.RootPart.CFrame.LookVector) < -0.3 and -1 or 1) or v429;
        u426.Walk:AdjustSpeed(v429 * math.max(v424.WalkSpeed, 1) / Config.Carry.Stride);

        if v433 == "Walk" then
            u430 = u426.Walk.TimePosition;
        end;

        RunService.PreSimulation:Wait();
    end;

    for _, v in u426 do
        v:Stop(Config.Carry.Fade);
        task.delay(1, v.Destroy, v);
    end;
end;

local function steps(p435, p436) -- Line: 2034
    -- upvalues: Config (copy), SoundService (copy), RunService (copy)
    local Step = Config.Carry.Step;
    local Humanoid = p435:WaitForChild("Humanoid", 10);

    if Humanoid then
        Humanoid = Humanoid:WaitForChild("Animator", 10);
    end;

    local HumanoidRootPart = p435:WaitForChild("HumanoidRootPart", 10);

    if not (Humanoid and HumanoidRootPart) then
        return;
    end;

    local Sound = Instance.new("Sound");
    Sound.Name = "PresentSteps";
    Sound.SoundId = Step.Id;
    Sound.Looped = true;
    Sound.Volume = 0;
    Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
    Sound.RollOffMinDistance = Step.Range[1];
    Sound.RollOffMaxDistance = Step.Range[2];
    Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
    Sound.Parent = HumanoidRootPart;
    local v437 = nil;

    while p436.Parent == p435 and (Sound.Parent and not p436:GetAttribute("Opening")) do
        local v438 = nil;

        for _, v in Humanoid:GetPlayingAnimationTracks() do
            if v.Animation and v.Animation.AnimationId == Config.Carry.Walk then
                v438 = v;
            end;
        end;

        if v438 and (v438.Length > 0 and (v438.Speed ~= 0 and Sound.TimeLength > 0)) then
            Sound.PlaybackSpeed = Sound.TimeLength * math.abs(v438.Speed) / v438.Length;
            Sound.Volume = Step.Volume * v438.WeightCurrent;
            local v439 = v438.TimePosition / v438.Length;
            local v440;

            if v438.Speed < 0 then
                v440 = Step.Back - v439;
            else
                v440 = Step.Phase + v439;
            end;

            local v441 = v440 % 1;
            local math_abs_ret = math.abs((Sound.TimePosition / Sound.TimeLength - v441 + 0.5) % 1 - 0.5);
            local v442 = v437 ~= math.sign(v438.Speed);
            v437 = math.sign(v438.Speed);

            if not Sound.Playing or v442 or (v438.WeightCurrent < 0.5 and 0.03 or 0.25) < math_abs_ret then
                Sound.TimePosition = v441 * Sound.TimeLength;
            end;

            if not Sound.Playing then
                Sound:Play();
            end;
        elseif Sound.Playing then
            Sound:Stop();
        end;

        RunService.PreRender:Wait();
    end;

    Sound:Destroy();
end;

local function holdLoop(p443, p444) -- Line: 2082
    -- upvalues: Config (copy), SoundService (copy), TweenService (copy), Debris (copy)
    local Loop = Config.Carry.Loop;
    local HumanoidRootPart = p443:WaitForChild("HumanoidRootPart", 10);

    if not HumanoidRootPart then
        return;
    end;

    local Sound = Instance.new("Sound");
    Sound.Name = "PresentLoop";
    Sound.SoundId = Loop.Id;
    Sound.Looped = true;
    Sound.Volume = 0;
    Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
    Sound.RollOffMinDistance = Loop.Range[1];
    Sound.RollOffMaxDistance = Loop.Range[2];
    Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
    Sound.Parent = HumanoidRootPart;
    local v445 = nil;

    while p444.Parent == p443 and Sound.Parent do
        if not v445 and p444:GetAttribute("Opening") then
            v445 = os.clock();
        end;

        if v445 and os.clock() - v445 >= Config.Unwrap.Pop then
            break;
        end;

        if not Sound.Playing and Sound.TimeLength > 0 then
            Sound.TimePosition = workspace:GetServerTimeNow() % Sound.TimeLength;
            Sound:Play();
            TweenService:Create(Sound, TweenInfo.new(Loop.Fade), {
                Volume = Loop.Volume
            }):Play();
        end;

        task.wait(0.05);
    end;

    TweenService:Create(Sound, TweenInfo.new(Loop.Fade), {
        Volume = 0
    }):Play();
    Debris:AddItem(Sound, Loop.Fade);
end;

local function watchCarrier(u446) -- Line: 2117
    -- upvalues: Config (copy), holdLoop (copy), steps (copy)
    u446.ChildAdded:Connect(function(p447) -- Line: 2118
        -- upvalues: Config (ref), holdLoop (ref), u446 (copy), steps (ref)
        if p447.Name == Config.State then
            task.spawn(holdLoop, u446, p447);
            steps(u446, p447);
        end;
    end);
    local v448 = u446:FindFirstChild(Config.State);

    if v448 then
        task.spawn(holdLoop, u446, v448);
        task.spawn(steps, u446, v448);
    end;
end;

local function watchSteps(p449) -- Line: 2131
    -- upvalues: watchCarrier (copy)
    p449.CharacterAdded:Connect(watchCarrier);

    if p449.Character then
        watchCarrier(p449.Character);
    end;
end;

local function reward(p450) -- Line: 2138
    -- upvalues: LocalPlayer (copy), RunService (copy)
    local Character = LocalPlayer.Character;
    local v451;

    if Character then
        v451 = Character:FindFirstChild("HumanoidRootPart");
    else
        v451 = Character;
    end;

    local v452;

    if Character then
        v452 = Character:FindFirstChildOfClass("Humanoid");
    else
        v452 = Character;
    end;

    if not (v451 and (v452 and v452.Health > 0)) then
        Character = nil;
    end;

    local v453;

    if Character then
        v453 = Character:FindFirstChild("Communicate");
    else
        v453 = Character;
    end;

    if not v453 then
        return;
    end;

    if p450.Kind ~= "Emote" then
        if p450.Kind == "Cosmetic" and not Character:GetAttribute("WC_" .. string.gsub(p450.Name, " ", "")) then
            v453:FireServer({
                Goal = "Wear Cosmetic",
                bought = true,
                cosmetic = p450.Name
            });
        end;

        return;
    end;

    local v454 = os.clock() + 2;

    while (Character:FindFirstChild("Freeze") or Character:FindFirstChild("NoRotate")) and os.clock() < v454 do
        RunService.Heartbeat:Wait();
    end;

    Character:SetAttribute("EmoteStarted", tick());
    Character:SetAttribute("SideDashDisable", tick());
    v453:FireServer({
        Goal = "Emote",
        Emote = p450.Name
    });
end;

u381 = function(p455) -- Line: 2157, Name: opened
    -- upvalues: ReplicatedStorage (copy)
    local Fishing = ReplicatedStorage:FindFirstChild("Fishing");

    if not Fishing then
        return;
    end;

    local Sounds = require(Fishing.Config).Sounds;
    local v456 = p455.At.Position + Vector3.new(0, 2, 0);

    if not p455.Quiet then
        require(Fishing.Effects).sound(Sounds.PresentPop, v456, Sounds.PresentPopVolume);
    end;

    require(Fishing.Confetti).play(v456, v456.Y - (p455.Floor or 4), math.random(1, 1073741824));
end;

function u1.start() -- Line: 2170
    -- upvalues: u2 (ref), buildMenu (copy), Fx (copy), u3 (ref), LocalPlayer (copy), glideTo (copy), Config (copy), playOnce (copy), u381 (ref), unwrapping (copy), giving (copy), offered (copy), reward (copy), givePrompt (copy), catching (copy), carry (copy), CollectionService (copy), watchCarrier (copy), Players (copy), watchSteps (copy), Menu (copy), script_Parent (copy), ContentProvider (copy), runKeeper (copy)
    u2 = buildMenu();
    Fx.OnClientEvent:Connect(function(p457, u458) -- Line: 2172
        -- upvalues: u3 (ref), LocalPlayer (ref), u2 (ref), glideTo (ref), Config (ref), playOnce (ref), u381 (ref), unwrapping (ref), giving (ref), offered (ref), reward (ref)
        if p457 == "HandOver" then
            u3 = u458;

            if u458.Char == LocalPlayer.Character then
                u2.set(false);
                glideTo(u458.Spot, Config.Lead + Config.Take);
                task.spawn(playOnce, u458.Char, Config.Receive, Config.Give.Fade, u458.Start, Config.Serve, function() -- Line: 2178
                    -- upvalues: u458 (copy), Config (ref)
                    return u458.Char:FindFirstChild(Config.State) ~= nil;
                end, Config.Drift);
            end;
        else
            if p457 == "Opened" then
                u381(u458);

                return;
            end;

            if p457 == "Unwrap" then
                unwrapping(u458);

                return;
            end;

            if p457 == "Give" then
                giving(u458);

                return;
            end;

            if p457 == "Offer" then
                offered(u458);

                return;
            end;

            if p457 == "Reward" then
                reward(u458);
            end;
        end;
    end);
    LocalPlayer.CharacterAdded:Connect(function(u459) -- Line: 2194, Name: character
        -- upvalues: Config (ref), givePrompt (ref), catching (ref), carry (ref)
        u459.ChildAdded:Connect(function(p460) -- Line: 2195
            -- upvalues: Config (ref), givePrompt (ref), u459 (copy), catching (ref), carry (ref)
            if p460.Name == Config.State then
                task.spawn(givePrompt, u459, p460);

                if p460:GetAttribute("Catching") then
                    task.spawn(catching, u459, p460);
                end;

                carry(u459, p460);
            end;
        end);
    end);

    if LocalPlayer.Character then
        local Character = LocalPlayer.Character;
        Character.ChildAdded:Connect(function(p461) -- Line: 2195
            -- upvalues: Config (ref), givePrompt (ref), Character (copy), catching (ref), carry (ref)
            if p461.Name == Config.State then
                task.spawn(givePrompt, Character, p461);

                if p461:GetAttribute("Catching") then
                    task.spawn(catching, Character, p461);
                end;

                carry(Character, p461);
            end;
        end);
    end;

    CollectionService:GetInstanceAddedSignal("GiftDummy"):Connect(watchCarrier);
    Players.PlayerAdded:Connect(watchSteps);

    for _, v in Players:GetPlayers() do
        v.CharacterAdded:Connect(watchCarrier);

        if v.Character then
            watchCarrier(v.Character);
        end;
    end;

    task.spawn(function() -- Line: 2214
        -- upvalues: Menu (ref), script_Parent (ref), Config (ref), ContentProvider (ref)
        local v462 = {
            Menu.RollIcon,
            Menu.Background,
            script_Parent:WaitForChild("OpenVFX"),
            script_Parent:WaitForChild("Present")
        };

        for _, v in {
            Config.Anims,
            Config.Carry,
            {
                Config.Receive,
                Config.Unwrap.Anim,
                Config.Catch.Anim,
                Config.Give.Giver,
                Config.Give.Receiver
            }
        } do
            for _, v2 in v do
                if type(v2) == "string" then
                    local Animation = Instance.new("Animation");
                    Animation.AnimationId = v2;
                    table.insert(v462, Animation);
                end;
            end;
        end;

        for _, v in { Config.Carry.Step, Config.Carry.Loop } do
            local Sound = Instance.new("Sound");
            Sound.SoundId = v.Id;
            table.insert(v462, Sound);
        end;

        ContentProvider:PreloadAsync(v462);
    end);

    while true do
        local v463 = workspace:FindFirstChild(Config.World);
        local v464;

        if v463 then
            v464 = v463:FindFirstChild(Config.Keeper);
        else
            v464 = v463;
        end;

        if v463 then
            v463 = v463:FindFirstChild(Config.Zone);
        end;

        if v464 and v463 then
            runKeeper(v464, v463);
        end;

        task.wait(1);
    end;
end;

return u1;