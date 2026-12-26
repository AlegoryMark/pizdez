-- LocalScript: LocalScript
-- Path: Players/Justice_Coder/PlayerGui/Hotbar/Backpack/LocalScript

-- Decompiled with Potassium's decompiler.

game.StarterGui:SetCoreGuiEnabled(2, false);

if not game:GetService("UserInputService").TouchEnabled or game:GetService("UserInputService").KeyboardEnabled then
    pcall(game.StarterGui.SetCoreGuiEnabled, game.StarterGui, Enum.CoreGuiType.PlayerList, false);
end;

local LocalPlayer = game.Players.LocalPlayer;
local u1 = LocalPlayer.Character or LocalPlayer.CharacterAdded:wait();
local Humanoid = u1:WaitForChild("Humanoid");
local Backpack = LocalPlayer.Backpack;
local Info = require(game.ReplicatedStorage.Info);
local UserInputService = game:GetService("UserInputService");
local TweenService = game:GetService("TweenService");
local script_Parent = script.Parent;
local u2 = {};
local u3 = {};
local Hotbar = script_Parent.Hotbar;
shared.hotbarMain = script_Parent;

if UserInputService.TouchEnabled and script_Parent.Parent then
    script_Parent.Parent.ScreenInsets = Enum.ScreenInsets.None;
end;

local u4 = Hotbar:FindFirstChildOfClass("UIScale");

if not u4 and UserInputService.TouchEnabled then
    u4 = Instance.new("UIScale");
    u4.Parent = Hotbar;
end;

if UserInputService.TouchEnabled and not shared.hotbarPos then
    task.spawn(function() -- Line: 34
        -- upvalues: LocalPlayer (copy), u4 (ref), script_Parent (copy)
        LocalPlayer:WaitForChild("LoadedData", 10);

        if shared.hotbarPos then
            return warn("no");
        end;

        local v5 = tick();

        repeat
            task.wait();
        until LocalPlayer:GetAttribute("HotbarLayout") or tick() - v5 >= 5;

        wait(0.5);
        local Attribute = LocalPlayer:GetAttribute("HotbarLayout");

        if Attribute and (Attribute ~= "{}" and Attribute ~= "") then
            local success, result = pcall(function() -- Line: 49
                -- upvalues: Attribute (copy)
                return game:GetService("HttpService"):JSONDecode(Attribute);
            end);

            if success and (typeof(result) == "table" and result.Position) then
                shared.hotbarPos = UDim2.new(result.Position[1], result.Position[2], result.Position[3], result.Position[4]);
                shared.hotbarScale = result.Scale;

                if u4 and shared.hotbarScale then
                    u4.Scale = shared.hotbarScale;
                end;

                script_Parent.Position = shared.hotbarPos;
            end;
        end;
    end);
end;

if LocalPlayer:GetAttribute("HotbarLayout") and UserInputService.TouchEnabled then
    if u4 and shared.hotbarScale then
        u4.Scale = shared.hotbarScale;
    end;

    if shared.hotbarPos then
        script_Parent.Position = shared.hotbarPos;
    end;
end;

local function _() -- Line: 74
    return shared.hotbarPos or UDim2.new(0, 0, 0, 0);
end;

local function _() -- Line: 77
    local v6 = shared.hotbarPos or UDim2.new(0, 0, 0, 0);

    return UDim2.new(v6.X.Scale, v6.X.Offset, v6.Y.Scale, v6.Y.Offset + 140);
end;

local u7 = script:FindFirstChild("Base") or script:WaitForChild("Base", 10);
local u8 = script:FindFirstChild("Cooldown") or script:WaitForChild("Cooldown", 10);

for i = 1, 13 do
    local v9 = u7:Clone();
    v9.Name = i;
    v9.Base.Number.Text = i;
    v9.Base.Number.Number.Text = i;
    v9.Visible = false;
    v9.Parent = Hotbar;
    local _ = i;
end;

local u10 = u7:Clone();
u10.Name = "Special";
u10.LayoutOrder = 100;
u10.Visible = false;
u10.Base.Overlay.ImageTransparency = 1;
u10.Base.Reuse.Visible = false;
u10.Base.Reuse.Text = "HOLD";
u10.Base.Reuse.Reuse.Text = "HOLD";
u10.Base.Bar.Visible = false;
local math_round_ret = math.round(u7.Size.X.Offset * 0.9);
u10.Size = UDim2.fromOffset(math_round_ret, u7.Size.Y.Offset);
u10.Base.AnchorPoint = Vector2.new(0.5, 0.5);
u10.Base.Position = UDim2.new(0.5, 0, 1, -math_round_ret / 2);
u10.Base.Size = UDim2.fromOffset(math_round_ret, math_round_ret);
local u11 = {};

for i, v in ipairs({ -100, 100 }) do
    local Frame = Instance.new("Frame");
    Frame.Name = i == 1 and "SpecialSpacer" or "SpecialHolder";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromOffset(0, u7.Size.Y.Offset);
    Frame.LayoutOrder = v;
    Frame.Visible = false;
    Frame.Parent = Hotbar;
    u11[i] = Frame;
end;

u10.Position = UDim2.fromOffset(0, 0);
u10.Parent = u11[2];
local UIScale = Instance.new("UIScale");
UIScale.Parent = u10.Base;
local u12 = {};

local function addSpecialLooks(p13) -- Line: 136
    -- upvalues: u12 (copy)
    local v14;

    if p13:IsA("UIStroke") then
        v14 = { "Transparency" };
    elseif p13:IsA("TextLabel") or (p13:IsA("TextButton") or p13:IsA("TextBox")) then
        v14 = { "BackgroundTransparency", "TextTransparency", "TextStrokeTransparency" };
    elseif p13:IsA("ImageLabel") or p13:IsA("ImageButton") then
        v14 = { "BackgroundTransparency", "ImageTransparency" };
    else
        if not p13:IsA("GuiObject") then
            return;
        end;

        v14 = { "BackgroundTransparency" };
    end;

    for _, v in ipairs(v14) do
        if p13[v] < 1 then
            table.insert(u12, { p13, v, p13[v] });
        end;
    end;
end;

addSpecialLooks(u10.Base);
local u15 = false;
local u16 = false;

local function specialName() -- Line: 121
    -- upvalues: Info (copy), LocalPlayer (copy), u1 (copy)
    local v17 = Info.Skillsets[LocalPlayer:GetAttribute("Character")];
    local v18;

    if v17 then
        v18 = v17.Special;
    else
        v18 = v17;
    end;

    if LocalPlayer:GetAttribute("Character") == "Tech" and (u1:GetAttribute("Ulted") or u1:GetAttribute("InMech")) then
        v18 = nil;
    end;

    return type(v18) == "string" and v18 and v18 or nil, v17;
end;

local u19 = nil;

for _, descendant in ipairs(u10.Base:GetDescendants()) do
    addSpecialLooks(descendant);
end;

local Frame = Instance.new("Frame");
Frame.Name = "PopFlash";
Frame.BackgroundColor3 = Color3.new(1, 1, 1);
Frame.BackgroundTransparency = 1;
Frame.BorderSizePixel = 0;
Frame.Size = UDim2.fromScale(1, 1);
Frame.ZIndex = 5;
Frame.Active = false;
Frame.Parent = u10.Base;
local u20 = {};
local u21 = 0;
local u22 = {
    ["Head Bash"] = "Rage",
    ["Trinity Tear Variant"] = "Tetra Strike"
};

local function refreshSpecial() -- Line: 171
    -- upvalues: specialName (copy), u19 (ref), u1 (copy), u2 (copy), u15 (ref), u10 (copy), u22 (copy), u16 (ref), u21 (ref), u20 (copy), TweenService (copy), u11 (copy), UIScale (copy), u12 (copy), Frame (copy), u3 (copy)
    local v23 = specialName();
    local v24 = u19 or v23;
    local v25 = v24 == "Trinity Tear Variant" and u1:GetAttribute("TrinityWindow") ~= nil and "Heaven\'s Tear" or v24;
    local v26;

    if v25 == nil then
        v26 = false;
    else
        v26 = next(u2) ~= nil;
    end;

    u15 = v26;

    if v25 then
        u10.Base.ToolName.Text = u22[v25] or v25;
        u10.Base.Reuse.Visible = v25 == "Head Bash";
    end;

    if v26 == u16 then
        return;
    end;

    u16 = v26;
    u21 = u21 + 1;

    for _, v in ipairs(u20) do
        v:Cancel();
    end;

    table.clear(u20);

    local function tween(p27, p28, p29) -- Line: 192
        -- upvalues: TweenService (ref), u20 (ref)
        local v30 = TweenService:Create(p27, p28, p29);
        table.insert(u20, v30);
        v30:Play();
    end;

    if v26 then
        u10.Visible = true;
        u11[1].Visible = true;
        u11[2].Visible = true;
        local TweenInfo_new_ret = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        UIScale.Scale = 0.85;
        local v31 = TweenService:Create(UIScale, TweenInfo_new_ret, {
            Scale = 1
        });
        table.insert(u20, v31);
        v31:Play();

        for _, v in ipairs(u12) do
            v[1][v[2]] = 1;
            local v32 = TweenService:Create(v[1], TweenInfo_new_ret, {
                [v[2]] = v[3]
            });
            table.insert(u20, v32);
            v32:Play();
        end;

        Frame.BackgroundTransparency = 0.25;
        local v33 = TweenService:Create(Frame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        });
        table.insert(u20, v33);
        v33:Play();
    else
        Frame.BackgroundTransparency = 1;
        local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

        for _, v in ipairs(u12) do
            local v34 = TweenService:Create(v[1], TweenInfo_new_ret, {
                [v[2]] = 1
            });
            table.insert(u20, v34);
            v34:Play();
        end;

        local u35 = u21;
        task.delay(0.2, function() -- Line: 217
            -- upvalues: u35 (copy), u21 (ref), u16 (ref), u10 (ref), u11 (ref)
            if u35 == u21 and not u16 then
                u10.Visible = false;
                u11[1].Visible = false;
                u11[2].Visible = false;
            end;
        end);
    end;

    if v26 then
        if v23 then
            v26 = u3[v23];
        else
            v26 = v23;
        end;
    end;

    if v26 then
        local v36 = v26.done and v26.done - os.clock();

        if not v36 or v36 > 0 then
            shared.CooldownIndicator({
                Name = v23,
                Cooldown = v26.length,
                Remaining = v36
            });
        end;
    end;
end;

LocalPlayer:GetAttributeChangedSignal("Character"):Connect(refreshSpecial);
u1:GetAttributeChangedSignal("Ulted"):Connect(refreshSpecial);
u1:GetAttributeChangedSignal("InMech"):Connect(refreshSpecial);
u1:GetAttributeChangedSignal("TrinityWindow"):Connect(refreshSpecial);
LocalPlayer:GetMouse();
local u37 = {};
local u38 = { "ButtonL1", "ButtonL2", "ButtonR2", "ButtonR1" };

local function paintNumber(p39, p40, p41) -- Line: 250
    -- upvalues: u10 (copy), u7 (copy)
    p39.Text = p40;
    local v42 = not p41;

    if v42 then
        if p39 == u10.Base.Number then
            v42 = false;
        else
            v42 = u7.Base.Number.TextWrapped;
        end;
    end;

    p39.TextWrapped = v42;
    p39.TextXAlignment = p41 and Enum.TextXAlignment.Left or u7.Base.Number.TextXAlignment;
    p39.Number.Text = p40;
    p39.Number.TextWrapped = p39.TextWrapped;
    p39.Number.TextXAlignment = p39.TextXAlignment;
end;

local function updkeys() -- Line: 259
    -- upvalues: u37 (copy), u38 (copy), LocalPlayer (copy), UserInputService (copy), Hotbar (copy), paintNumber (copy), u10 (copy)
    table.clear(u37);

    for i, v in ipairs(u38) do
        u37[Enum.KeyCode[LocalPlayer:GetAttribute("S_ControllerSkill" .. i) or v]] = i;
    end;

    local v43;

    if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
        v43 = UserInputService.GamepadEnabled;
    else
        v43 = false;
    end;

    for i = 1, 13 do
        local Number = Hotbar[i].Base.Number;
        local v44 = v43 and "" or tostring(i);
        local v45;

        if v43 and LocalPlayer:GetAttribute("S_ControllerHints") ~= false then
            v45 = i;

            for i2, v in pairs(u37) do
                if v == v45 then
                    v44 = string.gsub(UserInputService:GetStringForKeyCode(i2), "Button", "");
                    break;
                end;
            end;
        else
            v45 = i;
        end;

        paintNumber(Number, v44, v43);
    end;

    local v46 = "R";
    local v47;

    if v43 then
        v47 = LocalPlayer:GetAttribute("S_ControllerHints") == false and "" or string.gsub(UserInputService:GetStringForKeyCode(Enum.KeyCode[LocalPlayer:GetAttribute("S_ControllerSpecial") or "DPadDown"]), "Button", "");
    else
        v47 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and "" or v46;
    end;

    paintNumber(u10.Base.Number, v47, v43);
end;

UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(updkeys);
UserInputService.GamepadConnected:Connect(updkeys);
UserInputService.GamepadDisconnected:Connect(updkeys);
LocalPlayer:GetAttributeChangedSignal("S_ControllerHints"):Connect(updkeys);
LocalPlayer:GetAttributeChangedSignal("S_ControllerSpecial"):Connect(updkeys);

local function u48() -- Line: 239
    -- upvalues: u2 (copy)
    for i = 1, 13 do
        if not u2[i] then
            return i;
        end;

        local _ = i;
    end;
end;

for i = 1, 4 do
    LocalPlayer:GetAttributeChangedSignal("S_ControllerSkill" .. i):Connect(updkeys);
    local _ = i;
end;

updkeys();

local function u52(...) -- Line: 296
    local v49 = { ... };
    local v50 = v49[1];
    table.remove(v49, 1);
    local v51 = v49[1];

    if v51 and (typeof(v51) == "table" and v51.Goal == "Console Move") then
        v51.IsAutoActivate = true;
    end;

    v50:FireServer(unpack(v49));
end;

local u53 = {};

local function release(p54) -- Line: 310
    -- upvalues: u53 (copy), u52 (copy), u1 (copy)
    local v55 = u53[p54];

    if not v55 then
        return;
    end;

    u53[p54] = nil;

    if v55.special then
        u52(u1.Communicate, {
            Goal = "Special Move End"
        });

        return;
    end;

    u52(u1.Communicate, {
        Goal = "Console Move End",
        Tool = v55.tool
    });
end;

local u57 = { UserInputService.GamepadDisconnected:Connect(function(p56) -- Line: 322
        -- upvalues: u53 (copy), release (copy)
        for i, v in pairs(u53) do
            if v.input == p56 then
                release(i);
            end;
        end;
    end), UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- Line: 327
        -- upvalues: UserInputService (copy), u53 (copy), release (copy)
        if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
            for i in pairs(u53) do
                release(i);
            end;
        end;
    end) };

for _, v in ipairs({ "GameExtraSettingsOpen", "GameControllerRebinding" }) do
    local AttributeChangedSignal = LocalPlayer:GetAttributeChangedSignal(v);
    table.insert(u57, AttributeChangedSignal:Connect(function() -- Line: 334
        -- upvalues: LocalPlayer (copy), v (copy), u53 (copy), release (copy)
        if LocalPlayer:GetAttribute(v) then
            for i in pairs(u53) do
                release(i);
            end;
        end;
    end));
end;

script.Destroying:Once(function() -- Line: 340
    -- upvalues: u53 (copy), release (copy), u57 (copy)
    for i in pairs(u53) do
        release(i);
    end;

    for _, v in ipairs(u57) do
        v:Disconnect();
    end;
end);

local function pressSpecial(p58, p59) -- Line: 346
    -- upvalues: Info (copy), LocalPlayer (copy), specialName (copy), u15 (ref), release (copy), u53 (copy), u52 (copy), u1 (copy)
    local v60 = Info.Skillsets[LocalPlayer:GetAttribute("Character")];

    if not (v60 and v60.SpecialDuring or specialName() and u15) then
        return;
    end;

    release(p58);
    u53[p58] = {
        special = true,
        input = p59
    };
    u52(u1.Communicate, {
        Goal = "Special Move"
    });
end;

u10.Base.MouseButton1Down:Connect(function() -- Line: 355
    -- upvalues: pressSpecial (copy)
    if shared.draggingButtons or (shared.draggingBar or shared.draggingHotbar) then
        return;
    end;

    pressSpecial("SpecialTouch");
end);
u10.Base.MouseButton1Up:Connect(function() -- Line: 359
    -- upvalues: release (copy)
    release("SpecialTouch");
end);
local u61 = false;
LocalPlayer:GetAttributeChangedSignal("DamageNeed"):Connect(function() -- Line: 364
    -- upvalues: LocalPlayer (copy), u61 (ref), Info (copy), u1 (copy)
    local Attribute = LocalPlayer:GetAttribute("DamageNeed");

    if Attribute then
        if Info.UFWrequirement <= Attribute and u1:GetAttribute("Character") == "KJ" then
            if not u61 then
                u61 = true;

                local function u65(p62, p63, p64) -- Line: 370
                    -- upvalues: u1 (ref)
                    require(game.ReplicatedStorage.Resources.UFW.TekrinnDialogue).Speak(u1, {
                        {
                            Italic = false,
                            HigherUp = true,
                            Text = p62,
                            Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 17, 17)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)) }),
                            TextStrokeColor = Color3.new(0, 0, 0),
                            Bold = p64,
                            Shake = {
                                Intensity = 1,
                                Lifetime = 2
                            },
                            TypeSpeed = p63
                        }
                    });
                end;

                shared.sfx({
                    SoundId = "rbxassetid://132515779133572",
                    Volume = 2.5,
                    Parent = workspace
                }):Play();
                task.delay(0.1, function() -- Line: 395
                    -- upvalues: u65 (copy), u1 (ref)
                    u65("I\'m done playing around", 0.082);
                    wait(2.564);

                    if u1:FindFirstChild("usingufw") then
                        return;
                    end;

                    u65("This should end it all..", 0.0965, true);
                end);

                return;
            end;
        else
            u61 = false;
        end;

        return;
    end;

    u61 = false;
end);
local u66 = {};
local u67 = nil;
local u68 = {
    ["Cut Through"] = "Straight Through",
    ["Machete Barrage"] = "Slice and Dice",
    Combo = "Massacre",
    ["Line Drive"] = "Fly Ball",
    Tornado = "Twister"
};

local function v87(u69) -- Line: 421
    -- upvalues: u48 (copy), u2 (copy), Hotbar (copy), u68 (copy), updkeys (copy), u7 (copy), TweenService (copy), refreshSpecial (copy), u3 (copy), LocalPlayer (copy), Info (copy), u66 (copy), Humanoid (copy), Backpack (copy), u67 (ref), u52 (copy), u1 (copy), UserInputService (copy)
    if not (u69 and (not u69:GetAttribute("Regged") and u69:IsA("Tool"))) then
        return;
    end;

    u69:SetAttribute("Regged", true);
    local u70 = u48();

    if u70 then
        u2[u70] = u69;
        local u71 = Hotbar[u70];
        Hotbar[u70].Base.ToolName.Text = u69.Name == "Heads or Tails" and "Heads\nor\nTails" or nil or u69:GetAttribute("FakeName") or (u68[u69.Name] or u69.Name);
        updkeys();

        for i = 1, 3 do
            local Cooldown = Hotbar[u70].Base:FindFirstChild("Cooldown");

            if not Cooldown then
                break;
            end;

            game:GetService("Debris"):AddItem(Cooldown, 0);
            local _ = i;
        end;

        local table_find_ret = table.find({ "Straight On", "Ignition Burst", "Expulsive Push", "Five Seasons", "Vanishing Kick", "Laser Rush", "Volt Drive", "Kernel Panic" }, u69.Name);
        local table_find_ret2 = table.find({ "Doom Dive" }, u69.Name);
        local table_find_ret3 = table.find({ "Pinpoint Cut", "Crushing Pull", "Crushed Rock", "Trinity Tear", "Hammer Heel", "Terrible Tornado", "Searing Shot", "Blazing Downfall", "Lightning Flash" }, u69.Name);

        if table_find_ret or table_find_ret2 then
            local v72 = table_find_ret and "USE TWICE" or "USE THRICE";
            Hotbar[u70].Base.Reuse.Visible = true;
            Hotbar[u70].Base.Reuse.Text = v72;
            Hotbar[u70].Base.Reuse.Reuse.Text = v72;
        elseif table_find_ret3 then
            Hotbar[u70].Base.Reuse.Visible = true;
            Hotbar[u70].Base.Reuse.Text = "VARIANT";
            Hotbar[u70].Base.Reuse.Reuse.Text = "VARIANT";
        elseif u69.Name == "Hunter\'s Mark" then
            Hotbar[u70].Base.Reuse.Visible = true;
            Hotbar[u70].Base.Reuse.Text = "MARK";
            Hotbar[u70].Base.Reuse.Reuse.Text = "MARK";
        elseif u69.Name == "Homerun" or (u69.Name == "Great Fajin" or (u69.Name == "Nuclear Fission" or (u69.Name == "Phantom Frenzy" or u69.Name == "High Caliber"))) then
            Hotbar[u70].Base.Reuse.Visible = true;
            Hotbar[u70].Base.Reuse.Text = "HOLD";
            Hotbar[u70].Base.Reuse.Reuse.Text = "HOLD";
        else
            Hotbar[u70].Base.Reuse.Visible = false;
        end;

        Hotbar[u70].Base.Overlay.ImageTransparency = 1;
        Hotbar[u70].Size = UDim2.new(0, -7, 0, u7.Size.X.Offset);
        Hotbar[u70].Base.Position = UDim2.new(0.5, 0, 2, 0);
        TweenService:Create(Hotbar[u70].Base, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }):Play();
        TweenService:Create(Hotbar[u70], TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, u7.Size.X.Offset, 0, u7.Size.Y.Offset)
        }):Play();
        Hotbar[u70].Visible = true;
        refreshSpecial();
        local u73 = u3[u69.Name];

        if u73 then
            task.defer(function() -- Line: 519
                -- upvalues: u73 (copy), u2 (ref), u70 (copy), u69 (copy), u3 (ref)
                local v74 = u73.done and u73.done - os.clock();

                if u2[u70] == u69 and (u69.Parent and (u3[u69.Name] == u73 and (not v74 or v74 > 0))) then
                    shared.CooldownIndicator({
                        Name = u69.Name,
                        Cooldown = u73.length,
                        Remaining = v74
                    });
                end;
            end);
        end;

        if u69.Name == "Unlimited Flex Works" then
            Hotbar[u70].Base.Bar.Size = UDim2.new(0.915, 0, 0.075, 0);
            Hotbar[u70].Base.Bar.Visible = true;
            Hotbar[u70].Base.Bar.Fill.BackgroundColor3 = Color3.fromRGB(255, 79, 79);
            local u75 = nil;

            local function v81() -- Line: 534
                -- upvalues: Hotbar (ref), u70 (copy), u75 (ref), LocalPlayer (ref), Info (ref), u66 (ref), TweenService (ref)
                if not Hotbar[u70].Visible or Hotbar[u70].Base.ToolName.Text ~= "Unlimited Flex Works" then
                    return u75:Disconnect();
                end;

                local v76 = (LocalPlayer:GetAttribute("DamageNeed") or 0) / Info.UFWrequirement;
                local math_clamp_ret = math.clamp(v76, 0, 1);
                Hotbar[u70].Base.Bar.Fill.Size = UDim2.new(math_clamp_ret, 0, 1, 0);

                if math_clamp_ret == 1 and not u66[u70] then
                    local u77 = script.Flipbook:Clone();
                    u77.Parent = Hotbar[u70].Base;
                    u77.Visible = true;
                    u77:FindFirstChildOfClass("LocalScript").Enabled = true;
                    game:GetService("TweenService"):Create(u77, TweenInfo.new(0.25), {
                        ImageTransparency = 0
                    }):Play();
                    local v78 = script.Vignette:Clone();
                    game:GetService("Debris"):AddItem(v78, 3);
                    v78.Parent = LocalPlayer.PlayerGui.MobileJunk;
                    TweenService:Create(v78, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        ImageTransparency = 1
                    }):Play();
                    local u79 = nil;
                    u66[u70] = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 562
                        -- upvalues: LocalPlayer (ref), Info (ref), Hotbar (ref), u70 (ref), u66 (ref), u77 (copy), u79 (ref)
                        local v80 = (LocalPlayer:GetAttribute("DamageNeed") or 0) / Info.UFWrequirement;
                        local math_clamp_ret2 = math.clamp(v80, 0, 1);

                        if Hotbar[u70].Visible and (Hotbar[u70].Base.ToolName.Text == "Unlimited Flex Works" and math_clamp_ret2 >= 1) then
                            if Hotbar[u70].Base.Bar.Size ~= UDim2.new(0, 0, 0, 0) and (not u79 or u79.PlaybackState ~= Enum.PlaybackState.Playing) then
                                u79 = game:GetService("TweenService"):Create(Hotbar[u70].Base.Bar, TweenInfo.new(1), {
                                    Size = UDim2.new(0, 0, 0, 0)
                                });
                                u79:Play();
                            end;

                            return;
                        end;

                        u66[u70]:Disconnect();
                        u66[u70] = nil;

                        if u77 and u77.Parent then
                            game:GetService("TweenService"):Create(u77, TweenInfo.new(0.5), {
                                ImageTransparency = 1
                            }):Play();
                            game.Debris:AddItem(u77, 1);
                        end;
                    end);
                end;
            end;

            u75 = LocalPlayer:GetAttributeChangedSignal("DamageNeed"):Connect(v81);
            v81();
        else
            Hotbar[u70].Base.Bar.Visible = false;
        end;

        local u82 = nil;
        u82 = u69:GetAttributeChangedSignal("FakeName"):Connect(function() -- Line: 594
            -- upvalues: u69 (copy), u82 (ref), u71 (copy), u68 (ref)
            if not (u69 and u69.Parent) then
                return u82:Disconnect();
            end;

            u71.Base.ToolName.Text = u69:GetAttribute("FakeName") or (u68[u69.Name] or u69.Name);
        end);
        local u83 = Hotbar[u70].Base.MouseButton1Down:Connect(function() -- Line: 602
            -- upvalues: u69 (copy), LocalPlayer (ref), Humanoid (ref), Backpack (ref), u67 (ref)
            if shared.draggingButtons or (shared.draggingBar or shared.draggingHotbar) then
                return;
            end;

            if not (u69:GetAttribute("Skill") and (LocalPlayer:GetAttribute("S_AutoUnequip") or u69:GetAttribute("ZombieUlt") and u69.Name == "Arsenal")) then
                return;
            end;

            Humanoid:EquipTool(u69);
            u69.Parent = Backpack;

            if u67 then
                u67.Overlay.ImageTransparency = 1;
                local Cooldown = u67:FindFirstChild("Cooldown");

                if Cooldown then
                    Cooldown.BackgroundColor3 = Color3.fromRGB(255, 78, 78);
                end;

                u67 = nil;
            end;
        end);
        local u84 = Hotbar[u70].Base.MouseButton1Click:Connect(function() -- Line: 620
            -- upvalues: u69 (copy), LocalPlayer (ref), u67 (ref), Hotbar (ref), u70 (copy), Humanoid (ref)
            if shared.draggingButtons or (shared.draggingBar or shared.draggingHotbar) then
                return;
            end;

            if u69:GetAttribute("Skill") and (LocalPlayer:GetAttribute("S_AutoUnequip") or u69:GetAttribute("ZombieUlt") and u69.Name == "Arsenal") then
                if u67 then
                    u67.Overlay.ImageTransparency = 1;
                    local Cooldown = u67:FindFirstChild("Cooldown");

                    if Cooldown then
                        Cooldown.BackgroundColor3 = Color3.fromRGB(255, 78, 78);
                    end;

                    u67 = nil;
                end;

                return;
            end;

            if u67 == Hotbar[u70].Base then
                u67.Overlay.ImageTransparency = 1;
                local Cooldown = u67:FindFirstChild("Cooldown");

                if Cooldown then
                    Cooldown.BackgroundColor3 = Color3.fromRGB(255, 78, 78);
                end;

                u67 = nil;
                Humanoid:UnequipTools();

                return;
            end;

            if u67 then
                u67.Overlay.ImageTransparency = 1;
                local Cooldown = u67:FindFirstChild("Cooldown");

                if Cooldown then
                    Cooldown.BackgroundColor3 = Color3.fromRGB(255, 78, 78);
                end;
            end;

            local Cooldown = Hotbar[u70].Base:FindFirstChild("Cooldown");

            if Cooldown then
                Cooldown.BackgroundColor3 = Color3.fromRGB(70, 166, 255);
            end;

            Hotbar[u70].Base.Overlay.ImageTransparency = 0;
            u67 = Hotbar[u70].Base;
            Humanoid:EquipTool(u69);
        end);
        local u85 = Hotbar[u70].Base.MouseButton1Up:Connect(function() -- Line: 662
            -- upvalues: u69 (copy), LocalPlayer (ref), u52 (ref), u1 (ref)
            if shared.draggingButtons or (shared.draggingBar or shared.draggingHotbar) then
                return;
            end;

            if u69:GetAttribute("Skill") and (LocalPlayer:GetAttribute("S_AutoUnequip") or u69:GetAttribute("ZombieUlt") and u69.Name == "Arsenal") then
                return u52(u1.Communicate, {
                    Goal = "Auto Use End",
                    Tool = u69
                });
            end;
        end);
        u69:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 672
            -- upvalues: u69 (copy), u84 (copy), u85 (copy), u83 (copy), TweenService (ref), Hotbar (ref), u70 (copy), u2 (ref), u7 (ref), refreshSpecial (ref), u67 (ref)
            if not u69.Parent then
                if u84 then
                    u84:Disconnect();
                end;

                if u85 then
                    u85:Disconnect();
                end;

                if u83 then
                    u83:Disconnect();
                end;

                TweenService:Create(Hotbar[u70].Base, TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                    Position = UDim2.new(0.5, 0, 3, 0)
                }):Play();
                local u86 = u2[u70];
                task.delay(0.35, function() -- Line: 683
                    -- upvalues: u2 (ref), u70 (ref), u86 (copy), TweenService (ref), Hotbar (ref), u7 (ref)
                    if u2[u70] ~= u86 and u2[u70] ~= nil then
                        return;
                    end;

                    TweenService:Create(Hotbar[u70], TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                        Size = UDim2.new(0, -7, 0, u7.Size.Y.Offset)
                    }):Play();
                    task.delay(0.6, function() -- Line: 690
                        -- upvalues: u2 (ref), u70 (ref), u86 (ref), Hotbar (ref)
                        if u2[u70] ~= u86 and u2[u70] ~= nil then
                            return;
                        end;

                        Hotbar[u70].Visible = false;
                    end);
                end);
                u2[u70] = nil;
                refreshSpecial();
                u67 = nil;
            end;
        end);
    end;

    if not UserInputService.TouchEnabled or UserInputService.KeyboardEnabled then
        pcall(game.StarterGui.SetCoreGuiEnabled, game.StarterGui, Enum.CoreGuiType.PlayerList, false);
    end;

    game.StarterGui:SetCoreGuiEnabled(2, false);
end;

local u88 = {
    [Enum.KeyCode.One] = 1,
    [Enum.KeyCode.Two] = 2,
    [Enum.KeyCode.Three] = 3,
    [Enum.KeyCode.Four] = 4,
    [Enum.KeyCode.Five] = 5,
    [Enum.KeyCode.Six] = 6,
    [Enum.KeyCode.Seven] = 7,
    [Enum.KeyCode.Eight] = 8,
    [Enum.KeyCode.Nine] = 9,
    [Enum.KeyCode.Zero] = 10
};

local function _(p89, p90) -- Line: 729
    local unit = (Vector3.new(p90.X, p89.p.Y, p90.Z) - p89.p).unit;
    local v91 = p89.LookVector:Dot(unit);
    local math_acos_ret = math.acos(v91);

    return math.deg(math_acos_ret);
end;

local OverlapParams_new_ret = OverlapParams.new();
OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
OverlapParams_new_ret.FilterDescendantsInstances = { workspace.Live };

function shared.GetCrushingPullHit(p92) -- Line: 741
    -- upvalues: LocalPlayer (copy), u1 (copy), OverlapParams_new_ret (copy)
    if p92 and p92.Name == "Crushing Pull" then
        local CFrame2 = LocalPlayer.Character.PrimaryPart.CFrame;

        if u1:GetAttribute("HoldingSpace") then
            local CFrame3 = workspace.CurrentCamera.CFrame;
            CFrame2 = CFrame.new(CFrame2.Position, CFrame3.Position + CFrame3.LookVector * 5000);
        end;

        local v93 = {};

        for _, v in pairs(workspace:GetPartBoundsInBox(CFrame2 * CFrame.new(0, 0, -23), Vector3.new(14, 14, 52), OverlapParams_new_ret)) do
            local Parent = v.Parent;
            local v94 = Parent:FindFirstChildOfClass("Humanoid");
            local v95 = Parent:IsA("Model") and Parent.PrimaryPart;
            local RootAnchor = Parent:FindFirstChild("RootAnchor");

            if RootAnchor and RootAnchor:GetAttribute("CanPull") then
                RootAnchor = nil;
            end;

            local v96 = Parent:FindFirstChildOfClass("ForceField");

            if v96 and v96:GetAttribute("CanPull") then
                v96 = nil;
            end;

            if Parent and (not RootAnchor and (v94 and (v95 and (v94.Name ~= "FakeHumanoid" and (Parent ~= u1 and not (v96 or table.find(v93, v95))))))) then
                table.insert(v93, v95);
            end;
        end;

        if #v93 > 1 then
            table.sort(v93, function(p97, p98) -- Line: 773
                -- upvalues: CFrame2 (ref)
                local v99 = CFrame2;
                local Position = p97.Position;
                local unit = (Vector3.new(Position.X, v99.p.Y, Position.Z) - v99.p).unit;
                local v100 = v99.LookVector:Dot(unit);
                local math_acos_ret = math.acos(v100);
                local math_deg_ret = math.deg(math_acos_ret);
                local v101 = CFrame2;
                local Position2 = p98.Position;
                local unit2 = (Vector3.new(Position2.X, v101.p.Y, Position2.Z) - v101.p).unit;
                local v102 = v101.LookVector:Dot(unit2);
                local math_acos_ret2 = math.acos(v102);

                return math_deg_ret < math.deg(math_acos_ret2);
            end);
        end;

        local v103 = rawget(v93, 1);

        return v103 and v103.Parent or nil;
    end;
end;

UserInputService.InputBegan:Connect(function(p104, p105) -- Line: 782
    -- upvalues: u1 (copy), LocalPlayer (copy), UserInputService (copy), pressSpecial (copy), u37 (copy), u2 (copy), u53 (copy), Hotbar (copy), u52 (copy), u88 (copy), Humanoid (copy), Backpack (copy), u67 (ref)
    if p105 then
        return;
    end;

    local KeyCode = p104.KeyCode;

    if u1:FindFirstChild("buildingg") then
        return;
    end;

    if KeyCode == Enum.KeyCode.R or KeyCode == Enum.KeyCode[LocalPlayer:GetAttribute("S_ControllerSpecial") or "DPadDown"] then
        if KeyCode ~= Enum.KeyCode.R and (UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad or (LocalPlayer:GetAttribute("GameExtraSettingsOpen") or (LocalPlayer:GetAttribute("GameControllerRebinding") or (LocalPlayer:GetAttribute("GameTopbarMenuOpen") or (LocalPlayer:GetAttribute("GameTopbarFocused") or game:GetService("GuiService").SelectedObject))))) then
            return;
        end;

        pressSpecial(p104.KeyCode, p104.UserInputType);

        return;
    end;

    if u37[KeyCode] then
        if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad or (LocalPlayer:GetAttribute("GameExtraSettingsOpen") or (LocalPlayer:GetAttribute("GameControllerRebinding") or (LocalPlayer:GetAttribute("GameTopbarMenuOpen") or (LocalPlayer:GetAttribute("GameTopbarFocused") or game:GetService("GuiService").SelectedObject)))) then
            return;
        end;

        local v106 = u37[KeyCode];

        if u2[v106] then
            local v107 = u2[v106];
            u53[p104.KeyCode] = {
                tool = v107,
                input = p104.UserInputType
            };
            v107:SetAttribute("Name", Hotbar[v106].Base.ToolName.Text);
            u52(u1.Communicate, {
                Goal = "Console Move",
                CrushingPull = shared.GetCrushingPullHit(v107),
                Tool = v107
            });
        end;

        return;
    end;

    if not u88[KeyCode] then
        return;
    end;

    local v108 = u88[KeyCode];

    if u2[v108] then
        local v109 = u2[v108];

        if v109:GetAttribute("Skill") and (LocalPlayer:GetAttribute("S_AutoUnequip") or v109:GetAttribute("ZombieUlt") and v109.Name == "Arsenal") then
            v109:SetAttribute("Name", Hotbar[v108].Base.ToolName.Text);
            Humanoid:EquipTool(v109);
            v109.Parent = Backpack;

            if u67 then
                u67.Overlay.ImageTransparency = 1;
                local Cooldown = u67:FindFirstChild("Cooldown");

                if Cooldown then
                    Cooldown.BackgroundColor3 = Color3.fromRGB(255, 78, 78);
                end;

                u67 = nil;
            end;

            return;
        end;

        if u67 == Hotbar[v108].Base then
            u67.Overlay.ImageTransparency = 1;
            local Cooldown = u67:FindFirstChild("Cooldown");

            if Cooldown then
                Cooldown.BackgroundColor3 = Color3.fromRGB(255, 78, 78);
            end;

            u67 = nil;
            Humanoid:UnequipTools();

            return;
        end;

        if u67 then
            u67.Overlay.ImageTransparency = 1;
            local Cooldown = u67:FindFirstChild("Cooldown");

            if Cooldown then
                Cooldown.BackgroundColor3 = Color3.fromRGB(255, 78, 78);
            end;
        end;

        local Cooldown = Hotbar[v108].Base:FindFirstChild("Cooldown");

        if Cooldown then
            Cooldown.BackgroundColor3 = Color3.fromRGB(70, 166, 255);
        end;

        Hotbar[v108].Base.Overlay.ImageTransparency = 0;
        u67 = Hotbar[v108].Base;
        v109:SetAttribute("Name", Hotbar[v108].Base.ToolName.Text);
        Humanoid:EquipTool(v109);
    end;
end);
UserInputService.InputEnded:Connect(function(p110, p111) -- Line: 866
    -- upvalues: u53 (copy), release (copy), u88 (copy), u2 (copy), LocalPlayer (copy), u52 (copy), u1 (copy)
    if u53[p110.KeyCode] then
        release(p110.KeyCode);

        return;
    end;

    if p111 then
        return;
    end;

    local KeyCode = p110.KeyCode;

    if not u88[KeyCode] then
        return;
    end;

    local v112 = u88[KeyCode];

    if u2[v112] then
        local v113 = u2[v112];

        if v113:GetAttribute("Skill") and (LocalPlayer:GetAttribute("S_AutoUnequip") or v113:GetAttribute("ZombieUlt") and v113.Name == "Arsenal") then
            return u52(u1.Communicate, {
                Goal = "Auto Use End",
                Tool = v113
            });
        end;
    end;
end);
Backpack.ChildAdded:Connect(v87);

for _, child in pairs(Backpack:GetChildren()) do
    if child:IsA("Tool") then
        v87(child);
    end;
end;

local u114 = {};

function shared.ResetCooldowns(p115) -- Line: 901
    -- upvalues: u3 (copy), u114 (copy), u8 (copy), TweenService (copy)
    for i in pairs(u3) do
        if not table.find(p115.Exclusion, i) then
            u3[i] = nil;
        end;
    end;

    for _, v in pairs(u114) do
        if not table.find(p115.Exclusion, v[2]) then
            local v116 = v[1];

            if v116.Parent then
                local Parent = v116.Parent;
                v116:Destroy();
                local v117 = u8:Clone();
                v117.Name = "";
                v117.BackgroundColor3 = Color3.new(1, 1, 1);
                v117.Parent = Parent;
                TweenService:Create(v117, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    BackgroundTransparency = 1
                }):Play();
                game:service("Debris"):AddItem(v117, 0.5);
            end;
        end;
    end;

    table.clear(u114);
end;

function shared.CooldownIndicator(p118) -- Line: 930
    -- upvalues: u3 (copy), u2 (copy), Hotbar (copy), u1 (copy), specialName (copy), u10 (copy), u8 (copy), u114 (copy), TweenService (copy)
    local Name = p118.Name;
    local v119 = p118.Cut and u3[Name] and u3[Name].length or p118.Cooldown;
    local v120 = p118.Remaining or v119;
    local v121 = {
        length = v119
    };
    local v122;

    if v119 >= 0 and v119 ~= 101 then
        v122 = os.clock() + v120 or nil;
    else
        v122 = nil;
    end;

    v121.done = v122;
    u3[Name] = v121;
    local v123 = {};

    for i, v in pairs(u2) do
        if v and (v.Parent and v.Name == Name) then
            table.insert(v123, { Hotbar[i], v.Parent == u1 });
            break;
        end;
    end;

    if Name == specialName() and u10.Visible then
        table.insert(v123, { u10, false });
    end;

    for _, v in ipairs(v123) do
        local u124 = v[1];
        local u125 = u8:Clone();

        if v[2] then
            u125.BackgroundColor3 = Color3.fromRGB(70, 166, 255);
        end;

        local Cooldown = u124.Base:FindFirstChild("Cooldown");

        if Cooldown then
            Cooldown:Destroy();
        end;

        u125.Parent = u124.Base;

        if v119 > 0 and v120 < v119 then
            u125.Size = UDim2.new(u125.Size.X.Scale, u125.Size.X.Offset, u125.Size.Y.Scale * v120 / v119, u125.Size.Y.Offset);
        end;

        for i = #u114, 1, -1 do
            local v126;

            if u114[i][1].Parent then
                v126 = i;
            else
                table.remove(u114, i);
                v126 = i;
            end;
        end;

        table.insert(u114, { u125, Name });

        if v119 >= 0 and v119 ~= 101 then
            TweenService:Create(u125, TweenInfo.new(v120, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                Size = UDim2.new(1, 0, 0, 0)
            }):Play();
            task.delay(v120, function() -- Line: 972
                -- upvalues: u125 (copy), u8 (ref), u124 (copy), TweenService (ref)
                if not u125.Parent then
                    return;
                end;

                local v127 = u8:Clone();
                v127.Name = "";
                v127.BackgroundColor3 = Color3.new(1, 1, 1);
                v127.Parent = u124.Base;
                TweenService:Create(v127, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    BackgroundTransparency = 1
                }):Play();
                game:service("Debris"):AddItem(v127, 0.5);
                u125:Destroy();
            end);
        end;

        local u128 = nil;
        u128 = u124:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 991
            -- upvalues: u124 (copy), u125 (copy), u128 (ref)
            if not u124.Visible then
                game:GetService("Debris"):AddItem(u125, 0);

                return u128:Disconnect();
            end;
        end);
        u125.Destroying:Once(function() -- Line: 997
            -- upvalues: u128 (ref)
            u128:Disconnect();
        end);
    end;
end;

local u129 = true;

function shared.BackpackVisibility(p130, p131) -- Line: 1006
    -- upvalues: u129 (ref), TweenService (copy)
    if shared.draggingHotbar then
        return;
    end;

    local script_Parent2 = script.Parent;

    if not script_Parent2 then
        return;
    end;

    local HideUlt = game.Players.LocalPlayer.Character:FindFirstChild("HideUlt");

    if HideUlt and HideUlt:GetAttribute("Force") and true or false then
        p130 = false;
    end;

    local v132 = p131 and true or p130;
    u129 = v132 and true or false;
    local TweenInfo_new_ret = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local v133 = {};
    local v134 = v132 and (shared.hotbarPos or UDim2.new(0, 0, 0, 0));

    if not v134 then
        local v135 = shared.hotbarPos or UDim2.new(0, 0, 0, 0);
        v134 = UDim2.new(v135.X.Scale, v135.X.Offset, v135.Y.Scale, v135.Y.Offset + 140);
    end;

    v133.Position = v134;
    TweenService:Create(script_Parent2, TweenInfo_new_ret, v133):Play();
end;

u1.ChildAdded:Connect(function(p136) -- Line: 1032
    -- upvalues: LocalPlayer (copy), u52 (copy), u1 (copy)
    if p136.ClassName == "Tool" and (LocalPlayer:GetAttribute("S_AutoUnequip") or p136:GetAttribute("ZombieUlt") and p136.Name == "Arsenal") then
        u52(u1.Communicate, {
            Goal = "Console Move",
            ToolName = p136:GetAttribute("Name"),
            CrushingPull = shared.GetCrushingPullHit(p136),
            Tool = p136
        });
    end;
end);
local Color3_fromRGB_ret = Color3.fromRGB(215, 215, 215);
local NumberSequence_new_ret = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 1), NumberSequenceKeypoint.new(1, 1) });

local function makeGlow() -- Line: 1046
    -- upvalues: Color3_fromRGB_ret (copy), NumberSequence_new_ret (copy)
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "SpecialGlow";
    Frame2.BackgroundColor3 = Color3_fromRGB_ret;
    Frame2.BorderSizePixel = 0;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.ZIndex = 2;
    Frame2.Active = false;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = -90;
    UIGradient.Transparency = NumberSequence_new_ret;
    UIGradient.Parent = Frame2;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3.new(1, 1, 1);
    UIStroke.Thickness = 1;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = Frame2;
    local v137 = UIGradient:Clone();
    v137.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0.6) });
    v137.Parent = UIStroke;
    local u138 = {
        { Frame2, "BackgroundTransparency", 0.5 },
        { UIStroke, "Transparency", 0.3 }
    };
    pcall(function() -- Line: 1067
        -- upvalues: Frame2 (copy), u138 (copy)
        for _, v in ipairs({ { 0.9, false }, { 0.7, true } }) do
            local UIShadow = Instance.new("UIShadow");
            UIShadow.Color = Color3.new(0, 0, 0);
            UIShadow.BlurRadius = UDim.new(0, 20);
            UIShadow.Inset = v[2];
            UIShadow.ZIndex = -1;
            UIShadow.Parent = Frame2;
            table.insert(u138, { UIShadow, "Transparency", v[1] });
        end;
    end);

    for _, v in ipairs(u138) do
        v[1][v[2]] = 1;
    end;

    return Frame2, u138;
end;

local function tweenLooks(p139, p140, p141) -- Line: 1083
    -- upvalues: TweenService (copy)
    for _, v in ipairs(p139) do
        TweenService:Create(v[1], TweenInfo.new(p141, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            [v[2]] = p140 and v[3] or 1
        }):Play();
    end;
end;

local function slotFor(p142) -- Line: 1088
    -- upvalues: u2 (copy), Hotbar (copy)
    for i, v in pairs(u2) do
        if v and (v.Parent and v.Name == p142) then
            return Hotbar[i].Base;
        end;
    end;
end;

local u143 = {
    QuickSliceWindup = "Quick Slice",
    FlowingWaterWindup = "Flowing Water",
    SkyHighWindup = "Sky High",
    SunsetWindup = "Sunset",
    DeathBlowCounter = "Death Blow",
    DeathBlowRise = "Death Blow",
    DeathCounterScene = "Death Counter"
};
local u144 = {
    ["Quick Slice"] = "Blade Burst",
    ["Flowing Water"] = "Raging River",
    ["Sky High"] = "Axe Throw",
    Sunset = "Flaming Cage",
    ["Death Blow"] = "Throw",
    ["Death Counter"] = "Spare",
    ["Explosive Shuriken"] = "Flash Strike",
    ["Crushing Pull"] = "Shatter Pulse",
    ["Stone Coffin"] = "Crush"
};
local u145 = {};

local function setOpen(p146, p147) -- Line: 1116
    -- upvalues: u145 (copy), u144 (copy), u19 (ref), refreshSpecial (copy)
    local v148;

    if type(p147) == "string" then
        v148 = u144[p147] or (p147 or nil);
    else
        v148 = nil;
    end;

    u145[p146] = v148;
    local v149 = nil;

    for _, v in pairs(u145) do
        v149 = v;
        break;
    end;

    if v149 ~= u19 then
        u19 = v149;
        refreshSpecial();
    end;
end;

local function glower(u150) -- Line: 1128
    -- upvalues: setOpen (copy), slotFor (copy), tweenLooks (copy), TweenService (copy), makeGlow (copy)
    local u151 = nil;
    local u152 = nil;
    local u153 = nil;
    local u154 = {};

    local function hide(p155) -- Line: 1131
        -- upvalues: u154 (copy)
        if p155.Name == "Cooldown" and (p155:IsA("GuiObject") and not u154[p155]) then
            u154[p155] = p155.BackgroundTransparency;
            p155.Visible = false;
        end;
    end;

    return function(p156) -- Line: 1137
        -- upvalues: setOpen (ref), u150 (copy), slotFor (ref), u151 (ref), u152 (ref), u153 (ref), tweenLooks (ref), u154 (copy), TweenService (ref), makeGlow (ref), hide (copy)
        setOpen(u150, p156);
        local v157 = type(p156) == "string" and slotFor(p156) or nil;

        if u151 and u151.Parent ~= v157 then
            local v158 = u151;
            local v159 = u152;
            u151 = nil;
            u152 = nil;

            if u153 then
                u153:Disconnect();
                u153 = nil;
            end;

            tweenLooks(v159, false, 0.2);
            game:GetService("Debris"):AddItem(v158, 0.25);

            for i, v in pairs(u154) do
                if i.Parent then
                    i.BackgroundTransparency = 1;
                    i.Visible = true;
                    TweenService:Create(i, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        BackgroundTransparency = v
                    }):Play();
                end;
            end;

            table.clear(u154);
        end;

        if v157 and not u151 then
            local v160, v161 = makeGlow();
            u151 = v160;
            u152 = v161;
            u151.Parent = v157;

            for _, child in ipairs(v157:GetChildren()) do
                if child.Name == "Cooldown" and (child:IsA("GuiObject") and not u154[child]) then
                    u154[child] = child.BackgroundTransparency;
                    child.Visible = false;
                end;
            end;

            u153 = v157.ChildAdded:Connect(hide);
            tweenLooks(u152, true, 0.12);
        end;
    end;
end;

local function track(u162) -- Line: 1169
    -- upvalues: u143 (copy), glower (copy), u1 (copy)
    local u163 = u143[u162.Name];

    if u162.Name ~= "SpecialWindow" and not u163 then
        return;
    end;

    local u164 = glower(u162);

    local function upd() -- Line: 1175
        -- upvalues: u164 (copy), u162 (copy), u1 (ref), u163 (copy)
        local v165;

        if u162.Parent == u1 then
            v165 = u163 and u162:GetAttribute("Result") == nil and u163 or u162:GetAttribute("Glow");
        else
            v165 = false;
        end;

        u164(v165);
    end;

    u162.AttributeChanged:Connect(upd);
    u162.AncestryChanged:Connect(upd);

    if u162.Parent == u1 then
        if not (u163 and (u162:GetAttribute("Result") == nil and u163)) then
            u163 = u162:GetAttribute("Glow");
        end;
    else
        u163 = false;
    end;

    u164(u163);
end;

u1.ChildAdded:Connect(track);

for _, child in ipairs(u1:GetChildren()) do
    track(child);
end;

local u166 = glower("FocusPull");
local u167 = glower("Coffin");
local CollectionService = game:GetService("CollectionService");

local function pulling() -- Line: 1189
    -- upvalues: u1 (copy)
    local Attribute = u1:GetAttribute("FocusPull");
    local v168;

    if Attribute == nil then
        v168 = false;
    else
        v168 = u1:GetAttribute("FocusPulse") ~= Attribute;
    end;

    return v168;
end;

local function updCoffin() -- Line: 1193
    -- upvalues: u1 (copy), slotFor (copy), CollectionService (copy), LocalPlayer (copy), u167 (copy)
    local v169 = nil;
    local Attribute = u1:GetAttribute("FocusPull");
    local v170;

    if Attribute == nil then
        v170 = false;
    else
        v170 = u1:GetAttribute("FocusPulse") ~= Attribute;
    end;

    if not v170 and slotFor("Stone Coffin") then
        for _, v in ipairs(CollectionService:GetTagged("StoneGrave")) do
            if v:GetAttribute("CoffinOwner") == LocalPlayer.UserId and (not v:GetAttribute("Detonate") and v:IsDescendantOf(workspace)) then
                v169 = "Stone Coffin";
                break;
            end;
        end;
    end;

    u167(v169);
end;

CollectionService:GetInstanceAddedSignal("StoneGrave"):Connect(function(p171) -- Line: 1209, Name: watchCoffin
    -- upvalues: updCoffin (copy)
    p171:GetAttributeChangedSignal("CoffinOwner"):Connect(updCoffin);
    p171:GetAttributeChangedSignal("Detonate"):Connect(updCoffin);
    updCoffin();
end);
CollectionService:GetInstanceRemovedSignal("StoneGrave"):Connect(function() -- Line: 1215
    -- upvalues: updCoffin (copy)
    task.defer(updCoffin);
end);

local function updPull() -- Line: 1205
    -- upvalues: u166 (copy), u1 (copy), updCoffin (copy)
    local Attribute = u1:GetAttribute("FocusPull");
    local v172;

    if Attribute == nil then
        v172 = false;
    else
        v172 = u1:GetAttribute("FocusPulse") ~= Attribute;
    end;

    u166(v172 and "Crushing Pull" or nil);
    updCoffin();
end;

for _, v in ipairs(CollectionService:GetTagged("StoneGrave")) do
    v:GetAttributeChangedSignal("CoffinOwner"):Connect(updCoffin);
    v:GetAttributeChangedSignal("Detonate"):Connect(updCoffin);
    updCoffin();
end;

u1:GetAttributeChangedSignal("FocusPull"):Connect(updPull);
u1:GetAttributeChangedSignal("FocusPulse"):Connect(updPull);
local Attribute = u1:GetAttribute("FocusPull");
local v173;

if Attribute == nil then
    v173 = false;
else
    v173 = u1:GetAttribute("FocusPulse") ~= Attribute;
end;

u166(v173 and "Crushing Pull" or nil);
updCoffin();
local u174 = nil;
local u175 = nil;
local TweenInfo_new_ret = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut);
game:GetService("RunService").Heartbeat:Connect(function() -- Line: 1229
    -- upvalues: u1 (copy), u174 (ref), u175 (ref), u129 (ref), TweenService (copy), script_Parent (copy), TweenInfo_new_ret (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v176;

    if workspace_CurrentCamera == nil or workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
        v176 = false;
    else
        v176 = u1:FindFirstChild("DoingEmote") ~= nil;
    end;

    if v176 == (u174 == true) or shared.draggingHotbar then
        return;
    end;

    u174 = v176;

    if u175 then
        u175:Cancel();
    end;

    local v177 = u129 and (shared.hotbarPos or UDim2.new(0, 0, 0, 0));

    if not v177 then
        local v178 = shared.hotbarPos or UDim2.new(0, 0, 0, 0);
        v177 = UDim2.new(v178.X.Scale, v178.X.Offset, v178.Y.Scale, v178.Y.Offset + 140);
    end;

    local v179 = {};

    if v176 then
        v177 = (shared.hotbarPos or UDim2.new(0, 0, 0, 0)) + UDim2.fromOffset(0, 250) or v177;
    end;

    v179.Position = v177;
    u175 = TweenService:Create(script_Parent, TweenInfo_new_ret, v179);
    u175:Play();
end);