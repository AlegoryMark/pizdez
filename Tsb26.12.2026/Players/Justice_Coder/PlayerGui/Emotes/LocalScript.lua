-- LocalScript: LocalScript
-- Path: Players/Justice_Coder/PlayerGui/Emotes/LocalScript

-- Decompiled with Potassium's decompiler.

repeat
    task.wait();
until game.IsLoaded;

local LocalPlayer = game.Players.LocalPlayer;
local script_Parent = script.Parent;
local ImageLabel = script_Parent.ImageLabel;
local Emotes = require(game.ReplicatedStorage.Emotes);
local Table = require(game.ReplicatedStorage.Emotes):GetTable();

for i in pairs(Table) do
    Table[i] = true;
end;

local Table2 = require(game.ReplicatedStorage.Emotes):GetTable(true);
local UserInputService = game:GetService("UserInputService");
local u1 = UserInputService.PreferredInput == Enum.PreferredInput.Gamepad;
local u2 = UserInputService.PreferredInput == Enum.PreferredInput.Touch;
local ActionCheck = require(game.ReplicatedStorage.ActionCheck);
local Info = require(game.ReplicatedStorage.Info);
local u3 = game:GetService("RunService"):IsStudio();
local TweenService = game:GetService("TweenService");
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(171, 66, 66);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 194, 38);
local script_ScrollingFrame = script.ScrollingFrame;
local Owned = script_ScrollingFrame.Owned;
local v4 = {};
local u5 = {};
local u6 = {};
local u7 = {};
local u8 = { "Boundless Rage", "Final Stand", "Divine Form", "Inner Rage", "Shadow Eruption", "True Aura", "Demon King", "Super Emeralds", "Legendary Rage", "Nuclear Impact", "Lifeform", "Speedster", "Beast Form", "Demon Soul", "Over Heaven", "King of Curses", "Immortal Weapon" };
local u9 = nil;
local u10 = false;
local u11 = {};
local u12 = nil;
local u13 = "ALL";
local u14 = {};

for _, child in pairs(ImageLabel:GetChildren()) do
    table.insert(v4, child.Name);
end;

if u2 then
    ImageLabel.Position = UDim2.new(0.5, 0, 0.45, 0);
end;

local u15 = {
    KillEmote = {
        Text = "Kill Emote",
        AttributeName = "KillEmote",
        Table = u6,
        ImageColor3 = Color3_fromRGB_ret2
    },
    MeleeEffects = {
        Text = "Melee Effect",
        AttributeName = "MeleeEffect",
        Table = u7,
        ImageColor3 = Color3_fromRGB_ret
    },
    AuraEffect = {
        Text = "Aura Effect",
        AttributeName = "AuraEffect",
        Table = u8,
        ImageColor3 = Color3_fromRGB_ret3
    }
};
local script_ColorFrame = script.ColorFrame;
local script_extraScrollingFrame = script.extraScrollingFrame;
local u16 = {};
local u17 = "";

local function _(p18) -- Line: 88
    -- upvalues: u16 (copy), u17 (ref), script_ScrollingFrame (copy), u2 (copy), u5 (copy), Table2 (copy), u3 (copy)
    if p18 then
        for _, v in pairs(u16) do
            v:Disconnect();
        end;

        u17 = "";

        return;
    end;

    local Visualise = script_ScrollingFrame:FindFirstChild("Visualise");
    Visualise.Visible = false;

    if u2 then
        Visualise.Position = UDim2.new(-2.45, 0, 0.15, 0);
    end;

    local ScrollingFrame = script_ScrollingFrame.ScrollingFrame;
    local EmoteName = Visualise.EmoteName;
    local Preview = Visualise.ViewportFrame.WorldModel.Preview;
    local Humanoid = Preview.Humanoid;
    local u19 = Preview:FindFirstChildOfClass("Animation");

    if not u19 then
        u19 = Instance.new("Animation");
        u19.Parent = Preview;
    end;

    if not table.find(u5, Humanoid.Parent) then
        table.insert(u5, Humanoid.Parent);
    end;

    local u20 = {};
    table.insert(u16, u19.Changed:Connect(function() -- Line: 124
        -- upvalues: u20 (copy), Humanoid (copy), u19 (ref), u16 (ref)
        if #u20 > 0 then
            for _, v in pairs(u20) do
                v:Disconnect();
            end;
        end;

        for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
            v:Stop(0);
        end;

        local v21 = Humanoid:LoadAnimation(u19);
        v21:Play();
        local Attribute = u19:GetAttribute("Idle");

        if not Attribute then
            v21.Looped = true;

            return;
        end;

        v21.Looped = false;
        local v22 = v21.Stopped:Once(function() -- Line: 142
            -- upvalues: Attribute (copy), u19 (ref)
            if Attribute then
                u19:SetAttribute("Idle", nil);
                u19.AnimationId = "rbxassetid://" .. Attribute;
            end;
        end);
        table.insert(u20, v22);
        table.insert(u16, v22);
    end));

    local function u25(p23) -- Line: 155
        -- upvalues: u17 (ref), EmoteName (copy), Table2 (ref), u19 (ref), u3 (ref), Visualise (copy)
        local Text = p23.Text;

        if u17 ~= Text then
            u17 = Text;
            EmoteName.Text = Text;
            local u24 = Table2[Text];

            local function _() -- Line: 164
                -- upvalues: u19 (ref), u24 (copy)
                u19:SetAttribute("Idle", u24.Idle or nil);
                u19.AnimationId = "rbxassetid://" .. u24.Animation;
            end;

            if u3 then
                task.delay(0.3, function() -- Line: 169
                    -- upvalues: u17 (ref), Text (ref), u19 (ref), u24 (copy)
                    if u17 == Text then
                        u19:SetAttribute("Idle", u24.Idle or nil);
                        u19.AnimationId = "rbxassetid://" .. u24.Animation;
                    end;
                end);
            else
                u19:SetAttribute("Idle", u24.Idle or nil);
                u19.AnimationId = "rbxassetid://" .. u24.Animation;
            end;

            if not Visualise.Visible then
                Visualise.Visible = true;
            end;
        end;
    end;

    local u26 = {};

    local function u29(u27) -- Line: 186
        -- upvalues: u26 (copy), u25 (copy), u16 (ref)
        if u27:IsA("TextButton") and not table.find(u26, u27) then
            table.insert(u26, u27);
            local v28 = u27.MouseEnter:Connect(function() -- Line: 190
                -- upvalues: u25 (ref), u27 (copy)
                u25(u27);
            end);
            table.insert(u16, v28);
        end;
    end;

    for _, child in ipairs(ScrollingFrame:GetChildren()) do
        u29(child);
    end;

    table.insert(u16, ScrollingFrame.ChildAdded:Connect(function(p30) -- Line: 201
        -- upvalues: u29 (copy)
        u29(p30);
    end));
end;

local u31 = {};
local Switch = script.Parent.ImageLabel:WaitForChild("Switch", 1);
script_ScrollingFrame:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 211
    -- upvalues: script_ScrollingFrame (copy), ImageLabel (copy), Table2 (copy), script_ColorFrame (copy), Switch (copy), script_extraScrollingFrame (copy), u31 (copy), LocalPlayer (copy)
    local v32 = script_ScrollingFrame.Parent == script;
    ImageLabel.Spin.Visible = v32;
    ImageLabel.Bulk.Visible = v32;
    ImageLabel.Limited.Visible = v32;

    if v32 then
        Switch.Visible = LocalPlayer:GetAttribute("EmoteSearchBar") == true;
        script_ColorFrame.Parent = script;
        script_extraScrollingFrame.Parent = script;
        loadoutupd();
    else
        local Attribute = script_ScrollingFrame.Parent:GetAttribute("Emote");
        local v33 = Table2[Attribute];

        if v33 then
            if v33.CanColor then
                script_ColorFrame.Parent = script_ScrollingFrame.Parent;
            end;

            if v33.extraoptions then
                Switch.Visible = false;

                local function u36(p34, p35) -- Line: 229
                    game:GetService("TweenService"):Create(p34.EmoteGlow, TweenInfo.new(0.15), {
                        ImageColor3 = p34:GetAttribute("enabled") and Color3.fromRGB(93, 171, 112) or Color3.fromRGB(171, 69, 71)
                    }):Play();
                end;

                for _, child in pairs(script_extraScrollingFrame:GetChildren()) do
                    if not child:IsA("UIListLayout") then
                        child:Destroy();
                    end;
                end;

                for _, v in pairs(u31) do
                    v:Disconnect();
                end;

                table.clear(u31);
                local v37 = game:GetService("HttpService"):JSONDecode(LocalPlayer:GetAttribute("EmoteExtraOptions") or "[]");

                for i, v in pairs(v33.extraoptions) do
                    local u38 = script.itemtemplate:Clone();
                    local v39 = v.defaultenabled ~= false;
                    u38.Parent = script_extraScrollingFrame;
                    u38.Text = i;

                    if v37[Attribute] and v37[Attribute][i] ~= nil then
                        v39 = v37[Attribute][i];
                    end;

                    u38:SetAttribute("enabled", v39);
                    u36(u38);
                    table.insert(u31, u38.MouseButton1Down:Connect(function() -- Line: 257
                        -- upvalues: u38 (copy), u36 (copy), LocalPlayer (ref), Attribute (copy), i (copy)
                        local v40 = not u38:GetAttribute("enabled");
                        u38:SetAttribute("enabled", v40);
                        u36(u38);

                        if LocalPlayer.Character then
                            LocalPlayer.Character.Communicate:FireServer({
                                Goal = "EmoteExtraOption",
                                Emote = Attribute,
                                Option = i,
                                Enabled = v40
                            });
                        end;
                    end));
                end;

                script_extraScrollingFrame.Parent = script_ScrollingFrame.Parent;
            end;
        end;
    end;
end);
local string_format_ret = string.format("<font size=\"30\">CLAIM NEW EMOTE</font>\n<font size=\"18\">%s ME!</font>", u2 and "PRESS" or "CLICK");
local u41 = {};
local u42 = {};
local u43 = {};

local function _(p44) -- Line: 338
    -- upvalues: u43 (copy)
    local v45 = u43[p44];

    if v45 then
        u43[p44] = nil;
        v45();
    end;
end;

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local u46 = false;
local u47 = 0;
local u48 = {};
local Vector2_zero = Vector2.zero;
local u49 = 0;
local u50 = nil;

local function restorelimited() -- Line: 355
    -- upvalues: u48 (copy)
    for i, v in pairs(u48) do
        if i.Parent then
            i.Selectable = v;
        end;
    end;

    table.clear(u48);
end;

local function stopnav() -- Line: 362
    -- upvalues: u46 (ref), u47 (ref), Vector2_zero (ref), u49 (ref), LocalPlayer (copy), u48 (copy), u50 (ref), GuiService (copy), ImageLabel (copy)
    u46 = false;
    u47 = u47 + 1;
    Vector2_zero = Vector2.zero;
    u49 = 0;
    LocalPlayer:SetAttribute("GameEmotesNavigation", false);

    for i, v in pairs(u48) do
        if i.Parent then
            i.Selectable = v;
        end;
    end;

    table.clear(u48);

    if u50 then
        u50:Disconnect();
        u50 = nil;
    end;

    local SelectedObject = GuiService.SelectedObject;

    if SelectedObject and SelectedObject:IsDescendantOf(ImageLabel) then
        GuiService.SelectedObject = nil;
    end;
end;

local function focuswheel() -- Line: 374
    -- upvalues: u42 (copy), GuiService (copy)
    for _, v in ipairs(u42) do
        if v.Visible and (v.Button.Visible and v.Button.Selectable) then
            GuiService.SelectedObject = v.Button;

            return;
        end;
    end;
end;

local function canselect(p51) -- Line: 383
    -- upvalues: ImageLabel (copy), script_Parent (copy)
    if not (p51 and (p51:IsA("GuiButton") and (p51.Selectable and (p51.Active and p51:IsDescendantOf(ImageLabel))))) then
        return false;
    end;

    local v52 = ImageLabel:FindFirstChild("NextEmotesPreview") or (ImageLabel:FindFirstChild("EmoteOddsInfo") or ImageLabel:FindFirstChild("KeybindEditor"));

    if v52 and not p51:IsDescendantOf(v52) then
        return false;
    end;

    local v53 = p51.AbsolutePosition + p51.AbsoluteSize / 2;
    local v54 = p51;

    while p51 and p51 ~= script_Parent do
        if p51:IsA("GuiObject") then
            if not p51.Visible then
                return false;
            end;

            if p51.ClipsDescendants then
                local AbsolutePosition = p51.AbsolutePosition;
                local AbsoluteSize = p51.AbsoluteSize;

                if v53.X < AbsolutePosition.X or (v53.Y < AbsolutePosition.Y or (v53.X > AbsolutePosition.X + AbsoluteSize.X or v53.Y > AbsolutePosition.Y + AbsoluteSize.Y)) then
                    return false;
                end;
            end;
        end;

        p51 = p51.Parent;
    end;

    local v55;

    if v54.AbsoluteSize.X > 0 then
        v55 = v54.AbsoluteSize.Y > 0;
    else
        v55 = false;
    end;

    return v55;
end;

local function stepnav() -- Line: 402
    -- upvalues: u46 (ref), ImageLabel (copy), script_Parent (copy), GuiService (copy), Vector2_zero (ref), u49 (ref), canselect (copy), focuswheel (copy)
    if not (u46 and (ImageLabel.Visible and (script_Parent.Enabled and not (GuiService.MenuIsOpen or (Vector2_zero.Magnitude < 0.45 or (os.clock() < u49 or ImageLabel:FindFirstChild("Preview"))))))) then
        return;
    end;

    u49 = os.clock() + (u49 == 0 and 0.24 or 0.11);
    local SelectedObject = GuiService.SelectedObject;

    if not canselect(SelectedObject) then
        local v56 = ImageLabel:FindFirstChild("NextEmotesPreview") or (ImageLabel:FindFirstChild("EmoteOddsInfo") or ImageLabel:FindFirstChild("KeybindEditor"));

        if v56 then
            for _, descendant in ipairs(v56:GetDescendants()) do
                if canselect(descendant) then
                    GuiService.SelectedObject = descendant;

                    return;
                end;
            end;

            return;
        end;

        focuswheel();

        return;
    end;

    local Unit = Vector2_zero.Unit;
    local v57;

    if math.abs(Unit.X) > math.abs(Unit.Y) then
        v57 = Unit.X > 0 and "Right" or "Left";
    else
        v57 = Unit.Y > 0 and "Down" or "Up";
    end;

    local v58 = SelectedObject["NextSelection" .. v57];

    if canselect(v58) then
        GuiService.SelectedObject = v58;

        return;
    end;

    local v59 = SelectedObject.AbsolutePosition + SelectedObject.AbsoluteSize / 2;
    local v60 = (1 / 0);
    local v61 = nil;

    for _, descendant in ipairs(ImageLabel:GetDescendants()) do
        if descendant ~= SelectedObject and canselect(descendant) then
            local v62 = descendant.AbsolutePosition + descendant.AbsoluteSize / 2 - v59;
            local Magnitude = v62.Magnitude;

            if Magnitude > 0 then
                local v63 = v62.Unit:Dot(Unit);
                local v64 = Magnitude / (v63 * v63);

                if v63 > 0.5 and v64 < v60 then
                    v61 = descendant;
                    v60 = v64;
                end;
            end;
        end;
    end;

    if v61 then
        GuiService.SelectedObject = v61;
    end;
end;

local function startnav() -- Line: 437
    -- upvalues: stopnav (copy), u46 (ref), LocalPlayer (copy), ImageLabel (copy), u48 (copy), u47 (ref), RunService (copy), script_Parent (copy), UserInputService (copy), focuswheel (copy), u50 (ref), stepnav (copy)
    stopnav();
    u46 = true;
    LocalPlayer:SetAttribute("GameEmotesNavigation", true);

    for _, descendant in ipairs(ImageLabel.Limited:GetDescendants()) do
        if descendant:IsA("GuiButton") then
            u48[descendant] = descendant.Selectable;
            descendant.Selectable = false;
        end;
    end;

    game:GetService("GamepadService"):DisableGamepadCursor();
    local u65 = u47;
    task.defer(function() -- Line: 449
        -- upvalues: RunService (ref), u65 (copy), u47 (ref), u46 (ref), ImageLabel (ref), script_Parent (ref), UserInputService (ref), stopnav (ref), focuswheel (ref), u48 (ref)
        RunService.PreRender:Wait();

        if u65 ~= u47 or not u46 then
            return;
        end;

        if not (ImageLabel.Visible and (script_Parent.Enabled and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad)) then
            stopnav();

            return;
        end;

        focuswheel();

        for i, v in pairs(u48) do
            if i.Parent then
                i.Selectable = v;
            end;
        end;

        table.clear(u48);
    end);
    u50 = RunService.Heartbeat:Connect(stepnav);
end;

local u68 = {
    UserInputService.InputChanged:Connect(function(p66) -- Line: 460
        -- upvalues: u46 (ref), Vector2_zero (ref), u49 (ref), stepnav (copy)
        if not u46 or p66.KeyCode ~= Enum.KeyCode.Thumbstick2 then
            return;
        end;

        local Vector2_new_ret = Vector2.new(p66.Position.X, -p66.Position.Y);

        if Vector2_new_ret.Magnitude < 0.45 or (Vector2_zero.Magnitude < 0.45 or Vector2_new_ret.Unit:Dot(Vector2_zero.Unit) < 0.8) then
            u49 = 0;
        end;

        Vector2_zero = Vector2_new_ret;
        stepnav();
    end),
    UserInputService.InputEnded:Connect(function(p67) -- Line: 467
        -- upvalues: Vector2_zero (ref), u49 (ref)
        if p67.KeyCode == Enum.KeyCode.Thumbstick2 then
            Vector2_zero = Vector2.zero;
            u49 = 0;
        end;
    end),
    UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- Line: 470
        -- upvalues: UserInputService (copy), stopnav (copy)
        if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
            stopnav();
        end;
    end),
    UserInputService.GamepadDisconnected:Connect(function() -- Line: 473
        -- upvalues: UserInputService (copy), stopnav (copy)
        if not UserInputService.GamepadEnabled then
            stopnav();
        end;
    end),
    script_Parent:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 476
        -- upvalues: script_Parent (copy), stopnav (copy)
        if not script_Parent.Enabled then
            stopnav();
        end;
    end),
    GuiService.MenuOpened:Connect(function() -- Line: 479
        -- upvalues: Vector2_zero (ref), u49 (ref)
        Vector2_zero = Vector2.zero;
        u49 = 0;
    end)
};
script.Destroying:Once(function() -- Line: 481
    -- upvalues: stopnav (copy), u68 (copy)
    stopnav();

    for _, v in ipairs(u68) do
        v:Disconnect();
    end;
end);
LocalPlayer:SetAttribute("GameEmotesNavigation", false);
local Keybinds = require(game.ReplicatedStorage.Resources:WaitForChild("FNF"):WaitForChild("Keybinds"));
local ContextActionService = game:GetService("ContextActionService");
local Font_new_ret = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_new_ret2 = Color3.new(0, 0, 0);
local Color3_fromRGB_ret4 = Color3.fromRGB(160, 160, 160);
local u69 = {
    Color3.fromRGB(194, 75, 153),
    Color3.fromRGB(0, 255, 255),
    Color3.fromRGB(18, 250, 5),
    Color3.fromRGB(249, 57, 63)
};
local u70 = nil;
local u71 = nil;
local u72 = nil;
local u73 = nil;
local u74 = nil;
local u75 = nil;
local u76 = nil;
local u77 = nil;
local u78 = {};
local u79 = {};
local u80 = {};
local u81 = 0;

local function sound(p82) -- Line: 499
    shared.sfx({
        Volume = 0.5,
        SoundId = p82,
        Parent = workspace
    }):Play();
end;

local function padMode() -- Line: 507
    -- upvalues: UserInputService (copy)
    return UserInputService.PreferredInput == Enum.PreferredInput.Gamepad;
end;

local function text(p83, p84, p85, p86) -- Line: 511
    -- upvalues: Font_new_ret (copy), Color3_new_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.TextStrokeTransparency = 0;
    TextLabel.TextSize = p86;
    TextLabel.Text = p84;
    TextLabel.Size = p85;
    TextLabel.ZIndex = 42;
    TextLabel.Parent = p83;

    return TextLabel;
end;

local function bar(p87, p88, p89, p90) -- Line: 525
    -- upvalues: Color3_new_ret2 (copy), Font_new_ret (copy), Color3_new_ret (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundColor3 = Color3_new_ret2;
    TextButton.BackgroundTransparency = 0.35;
    TextButton.BorderSizePixel = 0;
    TextButton.FontFace = Font_new_ret;
    TextButton.TextColor3 = Color3_new_ret;
    TextButton.TextStrokeTransparency = 0;
    TextButton.TextSize = 15;
    TextButton.Text = p88;
    TextButton.Size = p89;
    TextButton.Position = p90;
    TextButton.ZIndex = 41;
    TextButton.Parent = p87;

    return TextButton;
end;

local function paint(p91, p92) -- Line: 543
    -- upvalues: Color3_new_ret (copy), Color3_new_ret2 (copy)
    p91.BackgroundColor3 = p92 and Color3_new_ret or Color3_new_ret2;
    p91.BackgroundTransparency = p92 and 0.05 or 0.35;
end;

local function refresh() -- Line: 548
    -- upvalues: u70 (ref), u78 (copy), u76 (ref), u75 (ref), u77 (ref), UserInputService (copy), Color3_new_ret (copy), Color3_new_ret2 (copy), Keybinds (copy), u73 (ref)
    if not u70 then
        return;
    end;

    for i, v in ipairs(u78) do
        local v93 = u76[u75][i];
        local v94 = u77 == i;
        local v95 = u75 == "Gamepad" and not v94 and (UserInputService:GetImageForKeyCode(Enum.KeyCode[v93]) or "") or "";
        local box = v.box;
        box.BackgroundColor3 = v94 and Color3_new_ret or Color3_new_ret2;
        box.BackgroundTransparency = v94 and 0.05 or 0.35;
        v.glyph.Image = v95;
        v.glyph.Visible = v95 ~= "";
        v.key.Visible = v95 == "";
        local key = v.key;
        local v96;

        if v94 then
            v96 = u75 == "Gamepad" and "PRESS A BUTTON" or "PRESS A KEY";
        else
            v96 = Keybinds.label(v93);
        end;

        key.Text = v96;
        v.key.TextColor3 = v94 and Color3_new_ret2 or Color3_new_ret;
        v.key.TextStrokeTransparency = v94 and 1 or 0;
    end;

    u73.Text = u75 == "Gamepad" and "D-PAD DOWN IS ALWAYS LEAVE" or "";
end;

local function stopListen() -- Line: 567
    -- upvalues: u77 (ref), u81 (ref), ContextActionService (copy), GuiService (copy), refresh (copy)
    if u77 then
        u77 = nil;
        u81 = u81 + 1;
        ContextActionService:UnbindAction("EmoteKeybindListen");
        GuiService.GuiNavigationEnabled = true;
    end;

    refresh();
end;

local function save() -- Line: 577
    -- upvalues: u76 (ref), u80 (copy), u74 (ref), LocalPlayer (copy)
    local v97 = {
        Keyboard = table.clone(u76.Keyboard),
        Gamepad = table.clone(u76.Gamepad)
    };
    u80[u74] = v97;
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("Communicate");
    end;

    if Character then
        Character:FireServer({
            Goal = "EmoteKeybinds",
            Emote = u74,
            Keyboard = v97.Keyboard,
            Gamepad = v97.Gamepad
        });
    end;
end;

local function assign(p98, p99) -- Line: 592
    -- upvalues: u76 (ref), u75 (ref), save (copy)
    local v100 = u76[u75];

    for i, v in ipairs(v100) do
        if v == p99 and i ~= p98 then
            v100[i] = v100[p98];
        end;
    end;

    v100[p98] = p99;
    save();
end;

local function listen(u101) -- Line: 603
    -- upvalues: u77 (ref), u81 (ref), ContextActionService (copy), GuiService (copy), refresh (copy), u75 (ref), Keybinds (copy), assign (copy)
    if u77 == u101 then
        if u77 then
            u77 = nil;
            u81 = u81 + 1;
            ContextActionService:UnbindAction("EmoteKeybindListen");
            GuiService.GuiNavigationEnabled = true;
        end;

        refresh();

        return;
    end;

    if u77 then
        u77 = nil;
        u81 = u81 + 1;
        ContextActionService:UnbindAction("EmoteKeybindListen");
        GuiService.GuiNavigationEnabled = true;
    end;

    refresh();
    u77 = u101;
    u81 = u81 + 1;
    local u102 = u81;
    local u103 = os.clock() + 0.15;
    local u104 = u75;
    local v105 = {};

    for i in pairs(Keybinds.ALLOWED[u104]) do
        table.insert(v105, Enum.KeyCode[i]);
    end;

    if u104 == "Gamepad" then
        GuiService.GuiNavigationEnabled = false;
        table.insert(v105, Enum.KeyCode.DPadDown);
    end;

    ContextActionService:BindActionAtPriority("EmoteKeybindListen", function(p106, p107, p108) -- Line: 622
        -- upvalues: u102 (copy), u81 (ref), u103 (copy), Keybinds (ref), u104 (copy), assign (ref), u101 (copy), u77 (ref), ContextActionService (ref), GuiService (ref), refresh (ref)
        if p107 ~= Enum.UserInputState.Begin or (u102 ~= u81 or os.clock() < u103) then
            return Enum.ContextActionResult.Sink;
        end;

        if Keybinds.ALLOWED[u104][p108.KeyCode.Name] then
            shared.sfx({
                SoundId = "rbxassetid://6895079853",
                Volume = 0.5,
                Parent = workspace
            }):Play();
            assign(u101, p108.KeyCode.Name);
        end;

        if u77 then
            u77 = nil;
            u81 = u81 + 1;
            ContextActionService:UnbindAction("EmoteKeybindListen");
            GuiService.GuiNavigationEnabled = true;
        end;

        refresh();

        return Enum.ContextActionResult.Sink;
    end, false, Enum.ContextActionPriority.High.Value + 200, table.unpack(v105));
    refresh();
    task.delay(6, function() -- Line: 634
        -- upvalues: u102 (copy), u81 (ref), u77 (ref), ContextActionService (ref), GuiService (ref), refresh (ref)
        if u102 == u81 then
            if u77 then
                u77 = nil;
                u81 = u81 + 1;
                ContextActionService:UnbindAction("EmoteKeybindListen");
                GuiService.GuiNavigationEnabled = true;
            end;

            refresh();
        end;
    end);
end;

local function close() -- Line: 641
    -- upvalues: u70 (ref), u77 (ref), u81 (ref), ContextActionService (copy), GuiService (copy), refresh (copy), u79 (copy), u78 (copy), u42 (copy), UserInputService (copy), u46 (ref), ImageLabel (copy), focuswheel (copy)
    if not u70 then
        return;
    end;

    if u77 then
        u77 = nil;
        u81 = u81 + 1;
        ContextActionService:UnbindAction("EmoteKeybindListen");
        GuiService.GuiNavigationEnabled = true;
    end;

    refresh();

    for _, v in ipairs(u79) do
        v:Disconnect();
    end;

    table.clear(u79);
    u70:Destroy();
    u70 = nil;
    table.clear(u78);

    for _, v in pairs(u42) do
        v.Visible = true;
    end;

    if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and (u46 and ImageLabel.Visible) then
        focuswheel();
    end;
end;

local function build() -- Line: 661
    -- upvalues: u70 (ref), u71 (ref), u79 (copy), Color3_new_ret2 (copy), u72 (ref), Font_new_ret (copy), Color3_new_ret (copy), Keybinds (copy), u69 (copy), listen (copy), u78 (copy), u73 (ref), Color3_fromRGB_ret4 (copy), u77 (ref), u81 (ref), ContextActionService (copy), GuiService (copy), refresh (copy), u76 (ref), u75 (ref), save (copy), close (copy), UserInputService (copy), stopListen (copy), ImageLabel (copy), script_Parent (copy)
    u70 = Instance.new("TextButton");
    u70.Name = "KeybindEditor";
    u70.AutoButtonColor = false;
    u70.Text = "";
    u70.BackgroundTransparency = 1;
    u70.AnchorPoint = Vector2.new(0.5, 0.5);
    u70.Position = UDim2.new(0.5, 0, 0.5, 0);
    u70.Size = UDim2.new(0, 250, 0, 178);
    u70.Selectable = false;
    u70.SelectionGroup = true;
    u70.SelectionBehaviorUp = Enum.SelectionBehavior.Stop;
    u70.SelectionBehaviorDown = Enum.SelectionBehavior.Stop;
    u70.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop;
    u70.SelectionBehaviorRight = Enum.SelectionBehavior.Stop;
    u70.ZIndex = 40;
    u71 = Instance.new("UIScale");
    u71.Parent = u70;

    local function rescale() -- Line: 679
        -- upvalues: u71 (ref)
        local workspace_CurrentCamera = workspace.CurrentCamera;
        u71.Scale = math.clamp((workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize.Y or 620) / 620, 0.7, 2.5);
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    u71.Scale = math.clamp((workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize.Y or 620) / 620, 0.7, 2.5);

    if workspace.CurrentCamera then
        local PropertyChangedSignal = workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize");
        table.insert(u79, PropertyChangedSignal:Connect(rescale));
    end;

    local Frame = Instance.new("Frame");
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = Color3_new_ret2;
    Frame.BackgroundTransparency = 0.35;
    Frame.Position = UDim2.new(0, 0, 0, 0);
    Frame.Size = UDim2.new(1, 0, 0, 152);
    Frame.ZIndex = 41;
    Frame.Parent = u70;
    local UDim2_new_ret = UDim2.new(1, -20, 0, 22);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.TextStrokeTransparency = 0;
    TextLabel.TextSize = 18;
    TextLabel.Text = "";
    TextLabel.Size = UDim2_new_ret;
    TextLabel.ZIndex = 42;
    TextLabel.Parent = Frame;
    u72 = TextLabel;
    u72.Position = UDim2.new(0, 10, 0, 6);
    u72.TextXAlignment = Enum.TextXAlignment.Left;
    u72.TextTruncate = Enum.TextTruncate.AtEnd;

    for i, v in ipairs(Keybinds.LANES) do
        local TextButton = Instance.new("TextButton");
        TextButton.AutoButtonColor = false;
        TextButton.Text = "";
        TextButton.BackgroundTransparency = 1;
        TextButton.Position = UDim2.new(0, 10, 0, 34 + (i - 1) * 26);
        TextButton.Size = UDim2.new(1, -20, 0, 22);
        TextButton.ZIndex = 42;
        TextButton.Parent = Frame;
        local Frame2 = Instance.new("Frame");
        Frame2.BorderSizePixel = 0;
        Frame2.BackgroundColor3 = u69[i];
        Frame2.Position = UDim2.new(0, 0, 0, 3);
        Frame2.Size = UDim2.new(0, 4, 0, 16);
        Frame2.ZIndex = 43;
        Frame2.Parent = TextButton;
        local UDim2_new_ret2 = UDim2.new(0, 70, 1, 0);
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = Font_new_ret;
        TextLabel2.TextColor3 = Color3_new_ret;
        TextLabel2.TextStrokeTransparency = 0;
        TextLabel2.TextSize = 15;
        TextLabel2.Text = v;
        TextLabel2.Size = UDim2_new_ret2;
        TextLabel2.ZIndex = 42;
        TextLabel2.Parent = TextButton;
        TextLabel2.Position = UDim2.new(0, 10, 0, 0);
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.ZIndex = 43;
        local Frame3 = Instance.new("Frame");
        Frame3.BorderSizePixel = 0;
        Frame3.AnchorPoint = Vector2.new(1, 0);
        Frame3.Position = UDim2.new(1, 0, 0, 0);
        Frame3.Size = UDim2.new(0, 140, 1, 0);
        Frame3.ZIndex = 43;
        Frame3.Parent = TextButton;
        local UDim2_new_ret3 = UDim2.new(1, 0, 1, 0);
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = Font_new_ret;
        TextLabel3.TextColor3 = Color3_new_ret;
        TextLabel3.TextStrokeTransparency = 0;
        TextLabel3.TextSize = 15;
        TextLabel3.Text = "";
        TextLabel3.Size = UDim2_new_ret3;
        TextLabel3.ZIndex = 42;
        TextLabel3.Parent = Frame3;
        TextLabel3.ZIndex = 44;
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel2.Position = UDim2.new(0.5, 0, 0.5, 0);
        ImageLabel2.Size = UDim2.new(0, 18, 0, 18);
        ImageLabel2.ZIndex = 44;
        ImageLabel2.Parent = Frame3;
        TextButton.Activated:Connect(function() -- Line: 738
            -- upvalues: listen (ref), i (copy)
            shared.sfx({
                SoundId = "rbxassetid://6895079853",
                Volume = 0.5,
                Parent = workspace
            }):Play();
            listen(i);
        end);
        u78[i] = {
            hit = TextButton,
            box = Frame3,
            key = TextLabel3,
            glyph = ImageLabel2
        };
    end;

    local UDim2_new_ret2 = UDim2.new(1, -20, 0, 14);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = Font_new_ret;
    TextLabel2.TextColor3 = Color3_new_ret;
    TextLabel2.TextStrokeTransparency = 0;
    TextLabel2.TextSize = 12;
    TextLabel2.Text = "";
    TextLabel2.Size = UDim2_new_ret2;
    TextLabel2.ZIndex = 42;
    TextLabel2.Parent = Frame;
    u73 = TextLabel2;
    u73.Position = UDim2.new(0, 10, 0, 138);
    u73.TextColor3 = Color3_fromRGB_ret4;
    u73.TextXAlignment = Enum.TextXAlignment.Left;
    local UDim2_new_ret3 = UDim2.new(0, 123, 0, 22);
    local UDim2_new_ret4 = UDim2.new(0, 0, 0, 156);
    local TextButton = Instance.new("TextButton");
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundColor3 = Color3_new_ret2;
    TextButton.BackgroundTransparency = 0.35;
    TextButton.BorderSizePixel = 0;
    TextButton.FontFace = Font_new_ret;
    TextButton.TextColor3 = Color3_new_ret;
    TextButton.TextStrokeTransparency = 0;
    TextButton.TextSize = 15;
    TextButton.Text = "RESET";
    TextButton.Size = UDim2_new_ret3;
    TextButton.Position = UDim2_new_ret4;
    TextButton.ZIndex = 41;
    TextButton.Parent = u70;
    local UDim2_new_ret5 = UDim2.new(0, 123, 0, 22);
    local UDim2_new_ret6 = UDim2.new(0, 127, 0, 156);
    local TextButton2 = Instance.new("TextButton");
    TextButton2.AutoButtonColor = false;
    TextButton2.BackgroundColor3 = Color3_new_ret2;
    TextButton2.BackgroundTransparency = 0.35;
    TextButton2.BorderSizePixel = 0;
    TextButton2.FontFace = Font_new_ret;
    TextButton2.TextColor3 = Color3_new_ret;
    TextButton2.TextStrokeTransparency = 0;
    TextButton2.TextSize = 15;
    TextButton2.Text = "DONE";
    TextButton2.Size = UDim2_new_ret5;
    TextButton2.Position = UDim2_new_ret6;
    TextButton2.ZIndex = 41;
    TextButton2.Parent = u70;
    TextButton.Activated:Connect(function() -- Line: 751
        -- upvalues: u77 (ref), u81 (ref), ContextActionService (ref), GuiService (ref), refresh (ref), u76 (ref), u75 (ref), Keybinds (ref), save (ref)
        shared.sfx({
            SoundId = "rbxassetid://6895079853",
            Volume = 0.5,
            Parent = workspace
        }):Play();

        if u77 then
            u77 = nil;
            u81 = u81 + 1;
            ContextActionService:UnbindAction("EmoteKeybindListen");
            GuiService.GuiNavigationEnabled = true;
        end;

        refresh();
        u76[u75] = table.clone(Keybinds.DEFAULT[u75]);
        save();
        refresh();
    end);
    TextButton2.Activated:Connect(function() -- Line: 758
        -- upvalues: close (ref)
        shared.sfx({
            SoundId = "rbxassetid://6895079853",
            Volume = 0.5,
            Parent = workspace
        }):Play();
        close();
    end);
    table.insert(u79, UserInputService.InputBegan:Connect(function(p109) -- Line: 763
        -- upvalues: u77 (ref), u81 (ref), ContextActionService (ref), GuiService (ref), refresh (ref)
        if u77 and (p109.UserInputType == Enum.UserInputType.MouseButton1 or p109.UserInputType == Enum.UserInputType.Touch) then
            if u77 then
                u77 = nil;
                u81 = u81 + 1;
                ContextActionService:UnbindAction("EmoteKeybindListen");
                GuiService.GuiNavigationEnabled = true;
            end;

            refresh();
        end;
    end));
    table.insert(u79, GuiService.MenuOpened:Connect(stopListen));
    local PropertyChangedSignal = UserInputService:GetPropertyChangedSignal("PreferredInput");
    table.insert(u79, PropertyChangedSignal:Connect(function() -- Line: 769
        -- upvalues: UserInputService (ref), u75 (ref), u77 (ref), u81 (ref), ContextActionService (ref), GuiService (ref), refresh (ref), u78 (ref)
        local v110 = UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and "Gamepad" or "Keyboard";

        if v110 ~= u75 then
            if u77 then
                u77 = nil;
                u81 = u81 + 1;
                ContextActionService:UnbindAction("EmoteKeybindListen");
                GuiService.GuiNavigationEnabled = true;
            end;

            refresh();
            u75 = v110;
            refresh();

            if v110 == "Gamepad" and u78[1] then
                GuiService.SelectedObject = u78[1].hit;
            end;
        end;
    end));
    local PropertyChangedSignal2 = ImageLabel:GetPropertyChangedSignal("Visible");
    table.insert(u79, PropertyChangedSignal2:Connect(function() -- Line: 780
        -- upvalues: ImageLabel (ref), close (ref)
        if not ImageLabel.Visible then
            close();
        end;
    end));
    local PropertyChangedSignal3 = script_Parent:GetPropertyChangedSignal("Enabled");
    table.insert(u79, PropertyChangedSignal3:Connect(function() -- Line: 785
        -- upvalues: script_Parent (ref), close (ref)
        if not script_Parent.Enabled then
            close();
        end;
    end));
    u70.Parent = ImageLabel;
end;

local function open(p111) -- Line: 793
    -- upvalues: close (copy), u74 (ref), u80 (copy), Keybinds (copy), LocalPlayer (copy), u76 (ref), u75 (ref), UserInputService (copy), script_ScrollingFrame (copy), u42 (copy), build (copy), u72 (ref), refresh (copy), GuiService (copy), u78 (copy)
    close();
    u74 = p111;
    local v112 = u80[p111] or Keybinds.forPlayer(LocalPlayer, p111);
    u76 = {
        Keyboard = table.clone(v112.Keyboard),
        Gamepad = table.clone(v112.Gamepad)
    };
    u75 = UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and "Gamepad" or "Keyboard";
    script_ScrollingFrame.Parent = script;

    for _, v in pairs(u42) do
        v.Visible = false;
    end;

    build();
    u72.Text = string.upper(p111) .. " CONTROLS";
    refresh();
    shared.sfx({
        SoundId = "rbxassetid://6895079853",
        Volume = 0.5,
        Parent = workspace
    }):Play();

    if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
        GuiService.SelectedObject = u78[1].hit;
    end;
end;

local function u117(p113, p114, p115) -- Line: 812
    -- upvalues: Keybinds (copy), Color3_new_ret2 (copy), open (copy), UserInputService (copy)
    local KeybindBadge = p113:FindFirstChild("KeybindBadge");

    if not KeybindBadge then
        if not Keybinds.EMOTES[p114] then
            return;
        end;

        KeybindBadge = Instance.new("ImageButton");
        KeybindBadge.Name = "KeybindBadge";
        KeybindBadge.AutoButtonColor = false;
        KeybindBadge.Image = "";
        KeybindBadge.BackgroundColor3 = Color3_new_ret2;
        KeybindBadge.BackgroundTransparency = 0.35;
        KeybindBadge.BorderSizePixel = 0;

        if p115 then
            KeybindBadge.AnchorPoint = Vector2.new(0.5, 0.5);
            KeybindBadge.Position = UDim2.new(0.5, 0, 0.16, 0);
            KeybindBadge.Size = UDim2.new(0.34, 0, 0.34, 0);
            KeybindBadge.SizeConstraint = Enum.SizeConstraint.RelativeXX;
            KeybindBadge.ZIndex = 31;
        else
            KeybindBadge.AnchorPoint = Vector2.new(1, 0.5);
            KeybindBadge.Position = UDim2.new(1, -2, 0.5, 0);
            KeybindBadge.Size = UDim2.new(0.85, 0, 0.85, 0);
            KeybindBadge.SizeConstraint = Enum.SizeConstraint.RelativeYY;
            KeybindBadge.ZIndex = p113.ZIndex + 3;
        end;

        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(1, 0);
        UICorner.Parent = KeybindBadge;
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.Image = "rbxassetid://101708694952341";
        ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel2.Position = UDim2.new(0.5, 0, 0.5, 0);
        ImageLabel2.Size = UDim2.new(0.62, 0, 0.62, 0);
        ImageLabel2.ZIndex = KeybindBadge.ZIndex + 1;
        ImageLabel2.Parent = KeybindBadge;
        KeybindBadge.Parent = p113;
        KeybindBadge.Activated:Connect(function() -- Line: 850
            -- upvalues: KeybindBadge (ref), open (ref)
            local Attribute = KeybindBadge:GetAttribute("Emote");

            if Attribute then
                open(Attribute);
            end;
        end);
    end;

    KeybindBadge:SetAttribute("Emote", p114);
    local v116;

    if Keybinds.EMOTES[p114] == true then
        v116 = not (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and not UserInputService.GamepadEnabled);
    else
        v116 = false;
    end;

    KeybindBadge.Visible = v116;
end;

local function updateModal() -- Line: 863
    -- upvalues: u1 (ref), UserInputService (copy), u42 (copy)
    u1 = UserInputService.PreferredInput == Enum.PreferredInput.Gamepad;
    local v118 = not u1;
    script.Frame.Button.Modal = v118;

    for _, v in pairs(u42) do
        v.Button.Modal = v118;
    end;
end;

UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(updateModal);

if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
    u1 = true;
else
    u1 = false;
end;

local v119 = not u1;
script.Frame.Button.Modal = v119;

for _, v in pairs(u42) do
    v.Button.Modal = v119;
end;

local function u123() -- Line: 876
    -- upvalues: LocalPlayer (copy)
    if not (LocalPlayer.Character and LocalPlayer.Character.PrimaryPart) then
        return nil;
    end;

    local v120 = {};

    for _, child in pairs(workspace.Live:GetChildren()) do
        if tostring(child) ~= tostring(LocalPlayer) and (child:FindFirstChild("Humanoid") and child:FindFirstChild("HumanoidRootPart")) then
            local Humanoid = child:FindFirstChild("Humanoid");
            local HumanoidRootPart = child:FindFirstChild("HumanoidRootPart");

            if Humanoid.Health <= 0 and ((HumanoidRootPart.Position - LocalPlayer.Character.PrimaryPart.Position).Magnitude <= 10 and (not child:FindFirstChild("KillEmoteFinished") and (child:FindFirstChild("Torso") and (child:FindFirstChild("Torso").Transparency ~= 1 and not (child:GetAttribute("KillEmoteBegan") or (child:GetAttribute("supplexed") or child:GetAttribute("BreakJointed"))))))) then
                local PlayerFromCharacter = game.Players:GetPlayerFromCharacter(child);

                if not PlayerFromCharacter or (PlayerFromCharacter:GetAttribute("DiedTime") or 0) < 2 then
                    table.insert(v120, child);
                end;
            end;
        end;
    end;

    local v121 = 20;
    local v122 = nil;

    for _, v in pairs(v120) do
        local Magnitude = (v:FindFirstChild("HumanoidRootPart").Position - LocalPlayer.Character.PrimaryPart.Position).Magnitude;

        if Magnitude < v121 then
            v122 = v;
            v121 = Magnitude;
        end;
    end;

    if workspace:GetAttribute("RoyaleCustom") then
        return nil;
    end;

    if v122 then
        return v122;
    end;
end;

local function u128(p124, p125, p126, p127) -- Line: 920
    -- upvalues: u42 (copy)
    for _, v in pairs(u42) do
        if v:GetAttribute("Emote") == p124 then
            v.Radial.Visible = p125;

            if p126 then
                v.Radial.Image = p126;
            end;

            if p127 then
                v.Radial.ImageRectOffset = p127;
            end;
        end;
    end;
end;

local function u137(p129, p130, p131) -- Line: 930
    -- upvalues: u42 (copy), u128 (copy), u11 (copy)
    local Radial = p129.Radial;
    local v132 = (p130 or 16) / 160;

    for _, v in pairs(u42) do
        if v:GetAttribute("Emote") == p131 then
            v.Radial.Visible = true;
        end;
    end;

    local v133 = { "rbxassetid://95007903269647", "rbxassetid://71926048514582", "rbxassetid://111515469080408", "rbxassetid://99378878471592", "rbxassetid://124125109911613", "rbxassetid://112905073377905", "rbxassetid://94584979745998", "rbxassetid://123498196278321", "rbxassetid://98495583544127", "rbxassetid://108071026812990" };
    local v134 = {};

    for i, v in pairs(v133) do
        if i > 2 then
            local ImageLabel2 = Instance.new("ImageLabel");
            ImageLabel2.Size = UDim2.new(0.001, 0, 0.001, 0);
            ImageLabel2.ImageTransparency = 0.99;
            ImageLabel2.Image = v;
            ImageLabel2.BackgroundTransparency = 1;
            ImageLabel2.Parent = Radial;
            table.insert(v134, ImageLabel2);
        end;
    end;

    for _, v in pairs(v133) do
        local v135 = v;

        for i = 3, 0, -1 do
            local v136 = i;

            for i2 = 3, 0, -1 do
                u128(p131, true, v135, Vector2.new(i2 * 225, v136 * 225));
                task.wait(v132);
                local _ = i2;
            end;
        end;
    end;

    u11[p131] = nil;

    for _, v in pairs(u42) do
        if v:GetAttribute("Emote") == p131 then
            v.Radial.Visible = false;
        end;
    end;

    for _, v in pairs(v134) do
        v:Destroy();
    end;
end;

local u138 = false;

local function u184(p139, u140) -- Line: 979
    -- upvalues: ImageLabel (copy), u42 (copy), u43 (copy), u41 (copy), u5 (copy), u117 (ref), Table2 (copy), u8 (copy), u15 (copy), u6 (copy), u7 (copy), u3 (copy), u138 (ref), script_ScrollingFrame (copy), LocalPlayer (copy), ActionCheck (copy), Emotes (copy), u123 (copy), u11 (copy), u128 (copy), u137 (copy), UserInputService (copy), GuiService (copy)
    local u141 = script.Frame:Clone();
    local Button = u141.Button;
    local WorldModel = u141.ViewportFrame.WorldModel;
    u141.Parent = ImageLabel;
    u141.Name = u140;
    u141.Position = p139;
    u42[u140] = u141;
    local Preview = WorldModel.Preview;
    local u142 = nil;
    local u143 = nil;
    local u144 = nil;

    u43[u141] = function() -- Line: 994
        -- upvalues: u142 (ref), u144 (ref), Preview (copy), u141 (copy), u143 (ref), ImageLabel (ref), u41 (ref), u5 (ref)
        u142 = Instance.new("Animation");
        u142.AnimationId = u144 or "rbxassetid://13716964686";
        u142.Parent = Preview;
        local Camera = Instance.new("Camera");
        Camera.CFrame = Preview.PrimaryPart.CFrame * CFrame.new(0, 1, -5) * CFrame.Angles(0.3490658503988659, 3.141592653589793, 0);
        Camera.Parent = u141;
        u141.ViewportFrame.CurrentCamera = Camera;
        u143 = Preview.Humanoid.Animator:LoadAnimation(u142);
        u143.Looped = true;

        if ImageLabel.Visible then
            u143:Play();
        end;

        u41[Preview] = u143;
        table.insert(u5, Preview);
    end;

    local function v150() -- Line: 1016
        -- upvalues: u141 (copy), u117 (ref), Table2 (ref), u8 (ref), u15 (ref), u6 (ref), u7 (ref)
        local string_sub_ret = string.sub(u141.EmoteName.Text, 1, 1);
        local string_byte_ret = string.byte(string_sub_ret);
        local string_sub_ret2 = string.sub(u141.EmoteName.Text, 1, 1);
        local v145 = tonumber(string_sub_ret2) and 150 or string_byte_ret;
        local v146 = u141:GetAttribute("Emote") or "Crush";

        for _, child in pairs(u141:GetChildren()) do
            if child:IsA("TextLabel") and tostring(child) == "Clone" then
                child:Destroy();
            end;
        end;

        u141.EmoteName.Visible = true;
        u141.EmoteName.Text = v146;
        u117(u141, v146, true);
        u141.EmoteProperty.Text = u141:GetAttribute("Multi") and "Group" or "2 Player";
        u141.EmoteProperty.Visible = u141:GetAttribute("Dual");
        u141.EmoteProperty.ZIndex = 3;
        u141.LayoutOrder = v145;
        local Fade = u141.Fade;
        local v147 = Table2[tostring(v146)];
        local v148 = false;

        for _, v in pairs(u8) do
            if tostring(u141:GetAttribute("Emote")) == v then
                v148 = true;
            end;
        end;

        if v147 and (v147.KillEmote or v147.MeleeEffects) or v148 then
            for _, v in pairs({ "KillEmote", "MeleeEffect", "AuraEffect" }) do
                u141:SetAttribute(v, false);
            end;

            local v149 = u15;

            if v148 and not (v147 and v147.KillEmote) then
                v149 = u15.AuraEffect;
            elseif v147.KillEmote then
                v149 = u15.KillEmote;
            elseif u15.MeleeEffects then
                v149 = u15.MeleeEffects;
            end;

            local EmoteProperty = u141.EmoteProperty;
            EmoteProperty.Text = v149.Text;
            EmoteProperty.Visible = true;
            EmoteProperty.ZIndex = 30;
            Fade.ImageColor3 = v149.ImageColor3;
            u141:SetAttribute(v149.AttributeName, true);

            for _, v in pairs({ u6, u7 }) do
                if table.find(v, u141) then
                    table.remove(v, table.find(v, u141));
                end;
            end;

            if v149.Table and not table.find(v149.Table, u141) then
                table.insert(v149.Table, u141);
            end;
        else
            Fade.ImageColor3 = Color3.fromRGB(0, 0, 0);

            if table.find(u6, u141) then
                table.remove(u6, table.find(u6, u141));
                u141:SetAttribute("KillEmote", false);
            end;
        end;
    end;

    u141:GetAttributeChangedSignal("Emote"):Connect(v150);
    v150();
    local u151 = 0;

    local function u154() -- Line: 1104
        -- upvalues: u143 (ref), u144 (ref), u141 (copy), u142 (ref), Preview (copy), ImageLabel (ref), u41 (ref)
        if not u143 then
            u144 = u141:GetAttribute("Animation");

            return;
        end;

        local u152 = u143;
        local u153 = u142;
        u143:Stop();
        u142 = Instance.new("Animation");
        u142.AnimationId = u141:GetAttribute("Animation");
        u142.Parent = Preview;
        u143 = Preview.Humanoid.Animator:LoadAnimation(u142);
        u143.Looped = true;

        if ImageLabel.Visible then
            u143:Play();
        end;

        u41[Preview] = u143;
        task.delay(0.5, function() -- Line: 1122
            -- upvalues: u152 (copy), u153 (copy)
            u152:Destroy();
            u153:Destroy();
        end);
    end;

    u141:GetAttributeChangedSignal("Animation"):Connect(function() -- Line: 1127
        -- upvalues: u3 (ref), u143 (ref), u151 (ref), u141 (copy), u154 (copy)
        if not (u3 and u143) then
            u154();

            return;
        end;

        u151 = u151 + 1;
        local u155 = u151;
        task.delay(0.3, function() -- Line: 1131
            -- upvalues: u151 (ref), u155 (copy), u141 (ref), u154 (ref)
            if u151 == u155 and u141.Parent then
                u154();
            end;
        end);
    end);
    local u156 = nil;

    local function u176(p157, p158) -- Line: 1143
        -- upvalues: u141 (copy), ImageLabel (ref), u156 (ref), u138 (ref), script_ScrollingFrame (ref), u140 (copy), u42 (ref), LocalPlayer (ref), ActionCheck (ref), Emotes (ref), u123 (ref), Table2 (ref), u3 (ref), u11 (ref), u128 (ref), u137 (ref)
        if p158 then
            return;
        end;

        local KeybindBadge = u141:FindFirstChild("KeybindBadge");

        if KeybindBadge and (KeybindBadge.Visible and (p157.UserInputType == Enum.UserInputType.MouseButton1 or p157.UserInputType == Enum.UserInputType.Touch)) then
            local AbsolutePosition = KeybindBadge.AbsolutePosition;
            local AbsoluteSize = KeybindBadge.AbsoluteSize;

            if p157.Position.X >= AbsolutePosition.X and (p157.Position.X <= AbsolutePosition.X + AbsoluteSize.X and (p157.Position.Y >= AbsolutePosition.Y and p157.Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y)) then
                return;
            end;
        end;

        if p157.UserInputType == Enum.UserInputType.MouseButton1 or (p157.UserInputType == Enum.UserInputType.Touch or p157.KeyCode == Enum.KeyCode.ButtonA) then
            if not ImageLabel.Visible then
                return;
            end;

            u156 = function() -- Line: 1156
                -- upvalues: u156 (ref)
                u156 = nil;
            end;

            if u138 then
                return;
            end;

            u138 = true;
            task.delay(0.25, function() -- Line: 1163
                -- upvalues: u138 (ref)
                u138 = false;
            end);
            local v159 = tick();

            repeat
                if u156 then
                    task.wait();
                end;
            until not u156 or tick() - v159 > 0.5;

            if tick() - v159 > 0.5 and u156 then
                local v160 = script_ScrollingFrame.Parent == u141;
                script_ScrollingFrame:SetAttribute("Number", u140);
                script_ScrollingFrame.Parent = v160 and script or u141;
                shared.sfx({
                    SoundId = "rbxassetid://5797580410",
                    Volume = 0.75,
                    Parent = workspace
                }):Play();

                for _, v in pairs(u42) do
                    if v ~= u141 then
                        v.Visible = v160 and true or false;
                    end;
                end;

                return;
            end;

            script_ScrollingFrame.Parent = script;

            for _, v in pairs(u42) do
                v.Visible = true;
            end;

            ImageLabel.Visible = false;
            local Character = LocalPlayer.Character;

            if Character then
                if Character:FindFirstChild("NoRotate") then
                    return;
                end;

                if not (Character:FindFirstChild("DoingEmote") or ActionCheck:Check(Character, { "Emote" })) then
                    return;
                end;

                if tick() - (Character:GetAttribute("_JustDashed") or 0) < 0.4 then
                    return;
                end;

                local v161 = u141:GetAttribute("Emote") or "Crush";
                local DoingEmote = Character:FindFirstChild("DoingEmote");
                local v162 = Emotes:IsAura(v161);

                if v162 then
                    local v163 = DoingEmote and DoingEmote:GetAttribute("Name") == v161;
                    v162 = not v163 and table.find(Emotes:ActiveAuras(Character), v161) ~= nil;
                end;

                if u141:GetAttribute("KillEmote") and not v162 then
                    local v164 = u123();
                    local v165, v166;

                    if v164 and v164:FindFirstChild("KillEmoteFinished") then
                        v165 = false;
                        v166 = "THIS PLAYER HAS ALREADY BEEN EMOTED ON!";
                    else
                        v165 = v164 and true or false;
                        v166 = "YOU MUST BE NEXT TO A DEAD PLAYER TO USE THIS EMOTE!";
                    end;

                    if not v165 then
                        shared.repfire({
                            Effect = "Notification",
                            Message = v166
                        });

                        return;
                    end;
                end;

                local u167 = u141:GetAttribute("Emote") or "Crush";
                local Cooldown = Table2[u167].Cooldown;
                local DoingEmote2 = Character:FindFirstChild("DoingEmote");

                if Cooldown and (Emotes:IsAura(u167) and (not DoingEmote2 or DoingEmote2:GetAttribute("Name") ~= u167)) then
                    if table.find(Emotes:ActiveAuras(Character), u167) then
                        Cooldown = nil;
                    end;
                end;

                if Cooldown and u3 then
                    Cooldown = nil;

                    if not _G.gerg then
                        _G.gerg = true;
                        warn("NO EMOTE CD < STUDIO");
                    end;
                end;

                if Cooldown then
                    if u11[u167] then
                        return;
                    end;

                    u128(u167, true, "rbxassetid://95007903269647", Vector2.new(675, 675));
                    u11[u167] = (1 / 0);
                    task.spawn(function() -- Line: 1263
                        -- upvalues: Character (copy), u167 (copy), u42 (ref), u11 (ref), Cooldown (ref), u137 (ref), u141 (ref)
                        local u168 = nil;
                        local v169 = tick();
                        local u170 = nil;
                        u170 = Character.ChildAdded:Connect(function(p171) -- Line: 1266
                            -- upvalues: u167 (ref), u168 (ref), u170 (ref)
                            if p171.Name == "DoingEmote" and p171:GetAttribute("Name") == u167 then
                                u168 = p171;

                                return u170:Disconnect();
                            end;
                        end);

                        repeat
                            task.wait();
                        until u168 or tick() - v169 > 1;

                        u170:Disconnect();

                        if tick() - v169 <= 1 then
                            if u168 and u168:GetAttribute("Name") == u167 then
                                local v172 = tick();

                                repeat
                                    task.wait();
                                until not (u168 and (u168.Parent and (tick() - v172 <= 13 and Character.Parent)));

                                if tick() - v172 > 13 then
                                    local v173 = u167;

                                    for _, v in pairs(u42) do
                                        if v:GetAttribute("Emote") == v173 then
                                            v.Radial.Visible = false;
                                        end;
                                    end;

                                    u11[u167] = nil;

                                    return;
                                end;

                                u11[u167] = tick() + Cooldown;
                                task.spawn(u137, u141, Cooldown, u167);
                            else
                                u11[u167] = nil;
                                local v174 = u167;

                                for _, v in pairs(u42) do
                                    if v:GetAttribute("Emote") == v174 then
                                        v.Radial.Visible = false;
                                    end;
                                end;
                            end;

                            return;
                        end;

                        local v175 = u167;

                        for _, v in pairs(u42) do
                            if v:GetAttribute("Emote") == v175 then
                                v.Radial.Visible = false;
                            end;
                        end;

                        u11[u167] = nil;
                    end);
                end;

                Character:SetAttribute("EmoteStarted", tick());
                Character:SetAttribute("SideDashDisable", tick());
                Character.Communicate:FireServer({
                    Goal = "Emote",
                    Emote = u167
                });
            end;
        end;
    end;

    Button.InputBegan:Connect(function(p177, p178) -- Line: 1312
        -- upvalues: u176 (copy)
        if p177.KeyCode ~= Enum.KeyCode.ButtonA then
            u176(p177, p178);
        end;
    end);
    local u181 = { UserInputService.InputBegan:Connect(function(p179) -- Line: 1316
            -- upvalues: GuiService (ref), Button (copy), u176 (copy)
            if p179.KeyCode == Enum.KeyCode.ButtonA and (not GuiService.MenuIsOpen and GuiService.SelectedObject == Button) then
                u176(p179, false);
            end;
        end), UserInputService.InputEnded:Connect(function(p180) -- Line: 1319
            -- upvalues: u156 (ref)
            if p180.KeyCode == Enum.KeyCode.ButtonA and u156 then
                u156();
            end;
        end) };
    u141.Destroying:Once(function() -- Line: 1323
        -- upvalues: u181 (copy)
        for _, v in ipairs(u181) do
            v:Disconnect();
        end;
    end);
    Button.InputEnded:Connect(function(p182, p183) -- Line: 1325
        -- upvalues: u156 (ref)
        if p183 then
            return;
        end;

        if (p182.UserInputType == Enum.UserInputType.MouseButton1 or p182.UserInputType == Enum.UserInputType.Touch) and u156 then
            u156();
        end;
    end);

    return u141;
end;

tick();
local u185 = -100;
local u186 = {};
local u187 = false;

local function u206() -- Line: 1342
    -- upvalues: u187 (ref), LocalPlayer (copy), script_ScrollingFrame (copy), Table2 (copy), u15 (copy), Color3_fromRGB_ret3 (copy), u117 (ref), u185 (ref), u186 (copy), TweenService (copy), u1 (ref), u42 (copy), u46 (ref), RunService (copy), ImageLabel (copy), script_Parent (copy), canselect (copy), GuiService (copy), focuswheel (copy), u12 (ref)
    u187 = true;
    local v188 = LocalPlayer:GetAttribute("Emotes") or "[]";
    local v189 = game:GetService("HttpService"):JSONDecode(v188);

    for i = 1, math.floor(#v189 / 2) do
        local v190 = #v189 - i + 1;
        local v191 = v189[i];
        v189[i] = v189[v190];
        v189[v190] = v191;
        local _ = i;
    end;

    for _, v in pairs(v189) do
        if not script_ScrollingFrame.ScrollingFrame:FindFirstChild(v .. "em") and Table2[v] then
            local v192 = script.TextButton:Clone();
            v192.Text = v;
            v192.Name = v .. "em";
            local v193 = Table2[tostring(v)];
            local u194 = v;
            local v195 = {};
            local v196 = nil;

            for i, v2 in pairs(u15) do
                table.insert(v195, { i, v2.ImageColor3 });
            end;

            for _, v2 in pairs(v195) do
                if v193 and (v193[v2[1]] and (not v193.KillEmote or v2[1] == "KillEmote")) then
                    v196 = v2[2];
                    v192:SetAttribute("Type", (tostring(v2[1])));
                end;
            end;

            if u194 == "Donation Stand" then
                v196 = Color3.fromRGB(0, 255, 81);
            elseif not v196 and v193 then
                if v193.Limited then
                    v196 = Color3_fromRGB_ret3;
                elseif v193.Dual or v193.Multi then
                    v196 = Color3.fromRGB(158, 255, 174);
                end;
            end;

            if v196 then
                local v197 = script.EmoteGlow:Clone();
                v197.ImageColor3 = v196;
                v197.Parent = v192;
            end;

            local v198 = v192.Name:lower();
            local string_sub_ret = string.sub(v198, 1, 1);
            tonumber(string_sub_ret);
            v192.Parent = script_ScrollingFrame.ScrollingFrame;
            u117(v192, u194);
            local u199;

            if LocalPlayer and (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("NewEmotes")) then
                u199 = script.Glow:Clone();
                u199.Parent = v192;
                v192.LayoutOrder = u185;
                u185 = u185 - 1;
                script_ScrollingFrame.ScrollingFrame.CanvasPosition = Vector2.new(0, 0, 0, 0);
            else
                u199 = nil;
            end;

            u186[v192] = u199 or true;
            v192.MouseEnter:Connect(function() -- Line: 1408
                -- upvalues: script_ScrollingFrame (ref), u194 (copy), Table2 (ref), TweenService (ref)
                (function(p200) -- Line: 1409
                    -- upvalues: script_ScrollingFrame (ref), u194 (ref), Table2 (ref), TweenService (ref)
                    local Parent = script_ScrollingFrame.Parent;

                    if p200 then
                        loadoutupd();
                    else
                        Parent.EmoteName.Text = u194;
                        Parent:SetAttribute("Animation", "rbxassetid://" .. Table2[u194].Animation);
                    end;

                    local Glow = Parent.Glow;
                    local v201 = Random.new():NextNumber(2.5, 3);
                    Glow.ImageTransparency = 0.25;
                    Glow.Size = UDim2.new(v201, 0, v201, 0);
                    TweenService:Create(Glow, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        ImageTransparency = 1
                    }):Play();
                end)();
            end);

            if u1 then
                v192.MouseButton1Click:Connect(function() -- Line: 1438
                    -- upvalues: script_ScrollingFrame (ref), u42 (ref), u199 (ref), LocalPlayer (ref), u194 (copy), u46 (ref), RunService (ref), ImageLabel (ref), script_Parent (ref), canselect (ref), GuiService (ref), focuswheel (ref)
                    script_ScrollingFrame.Parent = script;

                    for _, v2 in pairs(u42) do
                        v2.Visible = true;
                    end;

                    if u199 then
                        u199:Destroy();
                    end;

                    local Character = LocalPlayer.Character;

                    if Character then
                        shared.sfx({
                            SoundId = "rbxassetid://6493287948",
                            Volume = 0.65,
                            Parent = workspace
                        }):Play();
                        local Communicate = Character.Communicate;
                        local v202 = {
                            Goal = "EmoteLoadout",
                            Emote = u194
                        };
                        local v203 = script_ScrollingFrame:GetAttribute("Number") or 1;
                        v202.Loadout = tonumber(v203);
                        Communicate:FireServer(v202);

                        if u46 then
                            local v204 = script_ScrollingFrame:GetAttribute("Number") or 1;
                            local u205 = u42[tonumber(v204)];

                            if u205 then
                                u205 = u205.Button;
                            end;

                            task.defer(function() -- Line: 1461
                                -- upvalues: RunService (ref), u46 (ref), ImageLabel (ref), script_Parent (ref), canselect (ref), GuiService (ref), u205 (copy), focuswheel (ref)
                                RunService.PreRender:Wait();

                                if not (u46 and (ImageLabel.Visible and (script_Parent.Enabled and not canselect(GuiService.SelectedObject)))) then
                                    return;
                                end;

                                if canselect(u205) then
                                    GuiService.SelectedObject = u205;

                                    return;
                                end;

                                focuswheel();
                            end);
                        end;
                    end;
                end);
            end;
        end;
    end;

    if u12 then
        u12();
    end;
end;

game:GetService("UserInputService").InputEnded:Connect(function(p207, p208) -- Line: 1478
    -- upvalues: ImageLabel (copy), script_ScrollingFrame (copy), LocalPlayer (copy), u186 (copy), u42 (copy)
    if p207.UserInputType == Enum.UserInputType.MouseButton1 or p207.UserInputType == Enum.UserInputType.Touch then
        if not ImageLabel.Visible or script_ScrollingFrame.Parent == script then
            return;
        end;

        local Position = p207.Position;
        local GuiObjectsAtPosition = LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(Position.X, Position.Y);

        for _, v in pairs(GuiObjectsAtPosition) do
            if v.Name == "KeybindBadge" or v.Name == "KeybindEditor" then
                return;
            end;
        end;

        for _, v in pairs(GuiObjectsAtPosition) do
            if string.sub(v.Name, #v.Name - 1, #v.Name) == "em" and u186[v] then
                local v209 = u186[v];
                script_ScrollingFrame.Parent = script;
                local v210 = v;

                for _, v2 in pairs(u42) do
                    v2.Visible = true;
                end;

                if v209 and typeof(v209) == "Instance" then
                    v209:Destroy();
                end;

                local Character = LocalPlayer.Character;

                if Character then
                    shared.sfx({
                        SoundId = "rbxassetid://6493287948",
                        Volume = 0.65,
                        Parent = workspace
                    }):Play();
                    local Communicate = Character.Communicate;
                    local v211 = {
                        Goal = "EmoteLoadout",
                        Emote = string.sub(v210.Name, 0, #v210.Name - 2)
                    };
                    local v212 = script_ScrollingFrame:GetAttribute("Number") or 1;
                    v211.Loadout = tonumber(v212);
                    Communicate:FireServer(v211);

                    return;
                end;

                break;
            end;
        end;
    end;
end);
LocalPlayer:GetAttributeChangedSignal("Emotes"):Connect(function() -- Line: 1523
    -- upvalues: u187 (ref), u206 (copy)
    if u187 then
        u206();
    end;
end);
local u213 = 0;

local function _(p214, p215) -- Line: 1530
    local string_lower_ret = string.lower(p214);
    local string_len_ret = string.len(p215);

    return string.sub(string_lower_ret, 1, string_len_ret) == string.lower(p215);
end;

script_ScrollingFrame.Framechh.TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1534
    -- upvalues: u213 (ref), u12 (ref)
    u213 = tick();
    task.delay(0.3, function() -- Line: 1537
        -- upvalues: u213 (ref), u12 (ref)
        if tick() - u213 > 0.3 then
            u12();
        end;
    end);
end);
local ScrollingFrame = script_ScrollingFrame.ScrollingFrame;
ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, ScrollingFrame.UIListLayout.AbsoluteContentSize.Y);
ScrollingFrame.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() -- Line: 1546
    -- upvalues: ScrollingFrame (copy)
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, ScrollingFrame.UIListLayout.AbsoluteContentSize.Y);
end);
local filters = script_ScrollingFrame.filters;
local second = script_ScrollingFrame.Framechh.second;
local ImageLabel2 = second.ImageButton.ImageLabel;
local u216 = false;
local u217 = 0;
script_ScrollingFrame:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 1558
    -- upvalues: u217 (ref)
    u217 = tick();
end);
local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

local function u220(p218) -- Line: 1564
    -- upvalues: Table2 (copy), u13 (ref), u8 (copy)
    local v219 = Table2[p218];

    if u13 == "2 PLAYER" then
        return v219 and (v219.Dual or v219.Multi) and true or false;
    end;

    if u13 == "LIMITED" then
        return v219 and v219.Limited and true or false;
    end;

    if u13 == "KILL" then
        return v219 and v219.KillEmote and true or false;
    end;

    if u13 == "MELEE" then
        return v219 and v219.MeleeEffects and true or false;
    end;

    return u13 ~= "AURA" and true or table.find(u8, p218) ~= nil;
end;

u12 = function() -- Line: 1580
    -- upvalues: script_ScrollingFrame (copy), ScrollingFrame (copy), u220 (copy), u13 (ref), Table (copy), Owned (copy)
    local Text = script_ScrollingFrame.Framechh.TextBox.Text;
    local v221 = 0;

    for _, child in pairs(ScrollingFrame:GetChildren()) do
        if child:IsA("TextButton") then
            local string_sub_ret = string.sub(child.Name, 1, #child.Name - 2);
            local string_lower_ret = string.lower(string_sub_ret);
            local string_len_ret = string.len(Text);
            local v222 = string.sub(string_lower_ret, 1, string_len_ret) == string.lower(Text);
            local v223;

            if v222 then
                v223 = child;
            else
                v223 = child;

                for _, v in pairs(string_sub_ret:split(" ")) do
                    local string_lower_ret2 = string.lower(v);
                    local string_len_ret2 = string.len(Text);

                    if string.sub(string_lower_ret2, 1, string_len_ret2) == string.lower(Text) then
                        v222 = true;
                        break;
                    end;
                end;
            end;

            if v222 then
                v222 = u220(string_sub_ret);
            end;

            v223.Visible = v222;

            if v222 then
                v221 = v221 + 1;
            end;
        end;
    end;

    if u13 ~= "ALL" then
        local v224 = 0;

        for _ in pairs(Table) do
            v224 = v224 + 1;
        end;

        Owned.Text = v221 .. " / " .. v224;
    end;
end;

for _, child in pairs(filters:GetChildren()) do
    if child:IsA("TextButton") then
        local v225 = script.TextButton:Clone();
        v225.Name = child.Name;
        v225.Text = child.Text;
        v225.LayoutOrder = child.LayoutOrder;
        v225.Size = child.Size;
        v225.TextScaled = true;
        v225.UIAspectRatioConstraint:Destroy();
        child:Destroy();
        v225.Parent = filters;
    end;
end;

local function u228(p226) -- Line: 1625
    -- upvalues: u13 (ref), filters (copy), TweenService (copy), TweenInfo_new_ret (copy), u12 (ref), u9 (ref)
    u13 = p226;

    for _, child in pairs(filters:GetChildren()) do
        if child:IsA("TextButton") then
            local v227 = child.Name == p226;
            TweenService:Create(child, TweenInfo_new_ret, {
                BackgroundColor3 = v227 and Color3.new(1, 1, 1) or Color3.new(0, 0, 0),
                BackgroundTransparency = v227 and 0.75 or 0.5,
                TextColor3 = Color3.new(1, 1, 1)
            }):Play();
        end;
    end;

    u12();

    if p226 == "ALL" and u9 then
        u9();
    end;
end;

local function u232(p229) -- Line: 1643
    -- upvalues: u216 (ref), filters (copy), TweenService (copy), TweenInfo_new_ret (copy), ScrollingFrame (copy), ImageLabel2 (copy)
    u216 = p229;

    if p229 then
        filters.Visible = true;
    end;

    local v230 = TweenService:Create(filters, TweenInfo_new_ret, {
        Size = UDim2.new(0.8, 0, p229 and 0.098 or 0, 0)
    });
    v230:Play();
    v230.Completed:Connect(function(p231) -- Line: 1652
        -- upvalues: u216 (ref), filters (ref)
        if p231 == Enum.PlaybackState.Completed and not u216 then
            filters.Visible = false;
        end;
    end);
    TweenService:Create(ScrollingFrame, TweenInfo_new_ret, {
        Position = UDim2.new(0, 0, p229 and 0.11 or 0, 0),
        Size = UDim2.new(1, 0, p229 and 0.89 or 1, 0)
    }):Play();
    TweenService:Create(ImageLabel2, TweenInfo_new_ret, {
        Rotation = p229 and 90 or 0
    }):Play();
end;

second.TextButton.Activated:Connect(function() -- Line: 1666
    -- upvalues: u217 (ref), u232 (copy), u216 (ref)
    if tick() - u217 < 0.6 then
        return;
    end;

    shared.sfx({
        SoundId = "rbxassetid://6895079853",
        Volume = 0.5,
        Parent = workspace
    }):Play();
    u232(not u216);
end);

for _, child in pairs(filters:GetChildren()) do
    if child:IsA("TextButton") then
        child.Activated:Connect(function() -- Line: 1680
            -- upvalues: u13 (ref), child (copy), u228 (copy)
            shared.sfx({
                SoundId = "rbxassetid://6895079853",
                Volume = 0.5,
                Parent = workspace
            }):Play();

            if u13 == child.Name then
                return;
            end;

            u228(child.Name);
        end);
    end;
end;

u228("ALL");
filters.Visible = false;

local function u241() -- Line: 1697
    -- upvalues: LocalPlayer (copy), u42 (copy), Table2 (copy), u3 (copy), u11 (copy)
    local v233 = LocalPlayer:GetAttribute("EmoteLoadout") or "[]";
    local v234 = game:GetService("HttpService"):JSONDecode(v233);

    for _, v in pairs(v234) do
        if v == "Demon Soul" or v == "Immortal Weapon" then
            local u235 = game.ReplicatedStorage.Emotes.VFX.VfxMods:FindFirstChild((string.gsub(v, " ", "")));

            if u235 then
                task.spawn(function() -- Line: 1702
                    -- upvalues: u235 (copy)
                    require(u235).warm();
                end);
            end;
        end;
    end;

    for i, v in pairs(v234) do
        local v236 = tonumber(i);
        local v237 = rawget(u42, v236);

        if v237 then
            local v238 = Table2[v] and (Table2[v].Dual or Table2[v].Multi) and true or false;
            v237:SetAttribute("Multi", Table2[v] and Table2[v].Multi and true or false);
            v237:SetAttribute("Dual", v238);

            if v237:GetAttribute("Emote") ~= v then
                v237.Radial.Visible = not u3 and u11[v] ~= nil;
                v237.Radial.Image = "rbxassetid://95007903269647";
                v237.Radial.ImageRectOffset = Vector2.new(675, 675);
            end;

            v237:SetAttribute("Emote", v);
            v237.EmoteName.Text = v;
            local v239 = Table2[v] and Table2[v].Animation or Table2.Crush.Animation;
            local v240;

            if typeof(v239) == "Instance" then
                v240 = not game:GetService("RunService"):IsStudio() and "rbxassetid://0" or game:GetService("KeyframeSequenceProvider"):RegisterKeyframeSequence(v239);
            else
                v240 = "rbxassetid://" .. v239;
            end;

            v237:SetAttribute("Animation", v240);
        end;
    end;
end;

loadoutupd = u241;
local u242 = {
    UDim2.new(0.5, 0, 0.115, 0),
    UDim2.new(0.095, 0, 0.5, 0),
    UDim2.new(0.5, 0, 0.9, 0),
    UDim2.new(0.903, 0, 0.498, 0)
};
local u243 = {};
local u244 = false;
local u245 = false;
local Gamepass = script.Parent.ImageLabel.Gamepass;
local Frame = Instance.new("Frame");
local ImageButton = ImageLabel.Bulk:FindFirstChild("ImageButton");
Frame.Name = "SlotsHolder";
Frame.BackgroundTransparency = 1;
Frame.LayoutOrder = 100;
Frame.Visible = false;

if ImageButton then
    Frame.Size = ImageButton.Size;
    Gamepass.Size = UDim2.new(ImageButton.Size.X.Scale * ImageLabel.Bulk.Size.X.Scale, 0, ImageButton.Size.Y.Scale * ImageLabel.Bulk.Size.Y.Scale, 0);
    Gamepass.Spin.Size = ImageButton.Spin.Size;
    Gamepass.Spin.Position = ImageButton.Spin.Position;
    local v246 = ImageButton:FindFirstChildOfClass("UIAspectRatioConstraint");

    if v246 and not Gamepass:FindFirstChildOfClass("UIAspectRatioConstraint") then
        v246:Clone().Parent = Gamepass;
    end;
end;

Gamepass.AnchorPoint = Vector2.new(0.5, 0.5);
Frame.Parent = ImageLabel.Bulk;
local u247 = true;

local function u252() -- Line: 1775
    -- upvalues: ImageLabel (copy), Gamepass (copy), Frame (copy), u247 (ref)
    local v248 = 0;

    for _, child in pairs(ImageLabel.Bulk:GetChildren()) do
        if child:IsA("ImageButton") and child.Visible then
            v248 = v248 + 1;
        end;
    end;

    local v249 = Gamepass:GetAttribute("Want") == true;
    local v250;

    if v249 then
        v250 = v248 < 4;
    else
        v250 = v249;
    end;

    Frame.Visible = v250;

    if v249 then
        v249 = ImageLabel.Bulk.Visible;
    end;

    Gamepass.Visible = v249;
    task.defer(function() -- Line: 1785
        -- upvalues: ImageLabel (ref), Frame (ref), u247 (ref), Gamepass (ref)
        local UDim2_new_ret = UDim2.new(ImageLabel.Bulk.Position.X.Scale + 0.35, 0, 0.5, 0);

        if Frame.Visible and ImageLabel.AbsoluteSize.X > 0 then
            local v251 = Frame.AbsolutePosition + Frame.AbsoluteSize / 2 - ImageLabel.AbsolutePosition;
            UDim2_new_ret = UDim2.new(v251.X / ImageLabel.AbsoluteSize.X, 0, v251.Y / ImageLabel.AbsoluteSize.Y, 0);
        end;

        if not u247 and ImageLabel.AbsoluteSize.X > 0 then
            game:GetService("TweenService"):Create(Gamepass, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = UDim2_new_ret
            }):Play();

            return;
        end;

        u247 = false;
        Gamepass.Position = UDim2_new_ret;
    end);
end;

ImageLabel.Bulk.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(u252);
ImageLabel.Bulk:GetPropertyChangedSignal("Visible"):Connect(u252);
ImageLabel:GetPropertyChangedSignal("AbsoluteSize"):Connect(u252);
Gamepass:GetAttributeChangedSignal("Want"):Connect(u252);

local function u258(p253) -- Line: 1806
    -- upvalues: Gamepass (copy), LocalPlayer (copy), u1 (ref), u252 (copy), script_ScrollingFrame (copy), ImageLabel (copy), u244 (ref), u245 (ref), u42 (copy), u5 (copy), u43 (copy), u243 (copy), u242 (copy), u184 (copy)
    local u254 = Gamepass;
    u254.Visible = not LocalPlayer:GetAttribute("ExtraSlots");

    if u1 then
        u254.Visible = false;
        script.Parent.ImageLabel.GamepassTwo.Visible = false;
    elseif not u254.Visible then
        local GamepassTwo = script.Parent.ImageLabel.GamepassTwo;
        GamepassTwo.Visible = not LocalPlayer:GetAttribute("EmoteSearchBar");

        if not GamepassTwo:GetAttribute("coddn") then
            GamepassTwo:SetAttribute("coddn", true);

            local function v255() -- Line: 1819
                -- upvalues: LocalPlayer (ref)
                game:GetService("MarketplaceService"):PromptGamePassPurchase(LocalPlayer, 793925178);
            end;

            GamepassTwo.Spin.MouseButton1Click:Connect(v255);
            GamepassTwo.MouseButton1Click:Connect(v255);
        end;
    end;

    u254:SetAttribute("Want", u254.Visible);
    u252();

    local function v256() -- Line: 1831
        -- upvalues: LocalPlayer (ref)
        LocalPlayer.Character.Communicate:FireServer({
            Goal = "Prompt Emote Purchase"
        });
    end;

    if not u254:GetAttribute("con") then
        u254:SetAttribute("con", true);
        u254.Spin.MouseButton1Click:Connect(v256);
        u254.MouseButton1Click:Connect(v256);
        task.spawn(function() -- Line: 1841
            -- upvalues: u254 (copy)
            local MarketplaceService = game:GetService("MarketplaceService");
            local success, result = pcall(MarketplaceService.GetProductInfo, MarketplaceService, 229966673, Enum.InfoType.GamePass);

            if success and (result and result.PriceInRobux) then
                u254.Spin.Text = string.gsub(u254.Spin.Text, "99 ROBUX", result.PriceInRobux .. " ROBUX");
            end;
        end);
    end;

    script_ScrollingFrame.Gamepass.Visible = false;
    LocalPlayer:GetAttribute("EmoteSearchBar");
    script_ScrollingFrame.Framechh.Visible = true;

    if LocalPlayer:GetAttribute("EmoteSearchBar") then
        ImageLabel.Switch.Visible = true;
        ImageLabel.Switch.Position = UDim2.new(0.5, 0, 0.5, 0);
    end;

    if LocalPlayer:GetAttribute("ExtraSlots") and not u244 then
        u244 = true;

        if p253 then
            script_ScrollingFrame.Parent = script;
            u245 = false;

            for _, v in pairs(u42) do
                v:Destroy();
            end;

            table.clear(u5);
            table.clear(u42);
            table.clear(u43);
            table.clear(u243);
        end;

        script.Frame.Size = UDim2.new(0.285, 0, 0.285, 0);

        for _, v in pairs({
            UDim2.new(0.215, 0, 0.24, 0),
            UDim2.new(0.785, 0, 0.24, 0),
            UDim2.new(0.215, 0, 0.76, 0),
            UDim2.new(0.785, 0, 0.76, 0)
        }) do
            table.insert(u242, v);
        end;

        if p253 then
            for i, v in pairs(u242) do
                u184(v, i);
            end;

            if ImageLabel.Visible then
                for _, v in pairs(u42) do
                    local v257 = u43[v];

                    if v257 then
                        u43[v] = nil;
                        v257();
                    end;
                end;
            end;
        end;
    end;
end;

u258();
UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- Line: 1916
    -- upvalues: u1 (ref), UserInputService (copy), u258 (copy)
    u1 = UserInputService.PreferredInput == Enum.PreferredInput.Gamepad;
    u258();
end);

for i, v in pairs(u242) do
    u184(v, i);
end;

local function u261() -- Line: 1925
    -- upvalues: u245 (ref), u242 (copy), u184 (copy), u243 (copy), u43 (copy)
    u245 = true;

    for i, v in pairs(u242) do
        local v259 = u184(v, #u242 + i);
        v259.Button.Visible = false;
        v259.UIAspectRatioConstraint.AspectRatio = 0.0001;
        v259.Active = false;
        u243[v259] = true;
    end;

    loadoutupd();

    for i, _ in pairs(u243) do
        local v260 = u43[i];

        if v260 then
            u43[i] = nil;
            v260();
        end;
    end;
end;

local u262 = false;
ImageLabel.Switch.Activated:Connect(function() -- Line: 1941
    -- upvalues: u245 (ref), u261 (copy), u42 (copy), u243 (copy), u262 (ref)
    shared.sfx({
        SoundId = "rbxassetid://5797580410",
        Volume = 0.75,
        Parent = workspace
    }):Play();

    if not u245 then
        u261();
    end;

    for _, v in pairs(u42) do
        if (u243[v] and true or false) == not u262 then
            v.Button.Visible = true;
            v.UIAspectRatioConstraint.AspectRatio = 1;
            v.Active = true;
        else
            v.UIAspectRatioConstraint.AspectRatio = 0.0001;
            v.Button.Visible = false;
            v.Active = false;
        end;
    end;

    u262 = not u262;
end);
ImageLabel:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 1966
    -- upvalues: ImageLabel (copy), stopnav (copy), u5 (copy), u41 (copy)
    if ImageLabel.Visible then
        for _, v in pairs(u5) do
            if u41[v] then
                u41[v]:Play(0);
            end;
        end;

        return;
    end;

    stopnav();

    for _, v in pairs(u5) do
        for _, v2 in pairs(v.Humanoid.Animator:GetPlayingAnimationTracks()) do
            v2:Stop();
        end;
    end;
end);
local CollectionService = game:GetService("CollectionService");
ImageLabel.Visible = false;

local function u264(p263) -- Line: 1986
    -- upvalues: u6 (copy)
    for _, v in pairs(u6) do
        if v and v:FindFirstChild("EmoteProperty") then
            v.EmoteProperty.Text = p263;
        end;
    end;
end;

local u265 = nil;
local u266 = nil;
local u267 = nil;
local u268 = nil;

local function timeUntilNextWeek() -- Line: 1995
    -- upvalues: u267 (ref), u268 (ref), u265 (ref), u266 (ref)
    if not u267 then
        return "???";
    end;

    local os_difftime_ret = os.difftime(u268 or u265 + u266 * u267, os.time());
    local math_max_ret = math.max(os_difftime_ret, 0);
    local math_floor_ret = math.floor(math_max_ret / 86400);
    local v269 = math_max_ret % 86400;
    local math_floor_ret2 = math.floor(v269 / 3600);
    local v270 = v269 % 3600;
    local math_floor_ret3 = math.floor(v270 / 60);
    local v271 = {};

    if math_floor_ret > 0 then
        table.insert(v271, math_floor_ret .. "d");
    end;

    if math_floor_ret2 > 0 then
        table.insert(v271, math_floor_ret2 .. "h");
    end;

    if math_floor_ret3 > 0 then
        table.insert(v271, math_floor_ret3 .. "m");
    end;

    local v272 = math.clamp(v270 % 60, 1, 60) .. "s";
    table.insert(v271, v272);

    return table.concat(v271, " ");
end;

function shared.emotegui(p273, p274, p275) -- Line: 2033
    -- upvalues: LocalPlayer (copy), ImageLabel (copy), Info (copy), UserInputService (copy), startnav (copy), u46 (ref), script_ScrollingFrame (copy), u42 (copy), u187 (ref), u206 (copy), u43 (copy), u10 (ref), timeUntilNextWeek (copy), u123 (copy), u264 (copy), CollectionService (copy)
    if LocalPlayer:GetAttribute("MoveEditorEnabled") then
        ImageLabel.Visible = false;

        return;
    end;

    if p274 then
        return ImageLabel.Visible;
    end;

    local v276 = LocalPlayer.Character and (LocalPlayer.Character:GetAttribute("InterventionAiming") or LocalPlayer.Character:GetAttribute("SniperAim"));

    if v276 and (p273 == true or p273 == nil and not ImageLabel.Visible) then
        return;
    end;

    if not ImageLabel.Visible then
        Info.hideGUI(script.Parent);

        if p273 ~= false and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
            startnav();
        end;
    end;

    if p273 == nil then
        ImageLabel.Visible = not ImageLabel.Visible;
    else
        ImageLabel.Visible = p273;
        shared.virtualcursor(ImageLabel.Visible and not u46 and script.Parent);
    end;

    if ImageLabel.Visible then
        if not u187 then
            u206();
        end;

        for _, v in pairs(u42) do
            local v277 = u43[v];

            if v277 then
                u43[v] = nil;
                v277();
            end;
        end;

        if u10 then
            return;
        end;

        u10 = true;
        task.spawn(function() -- Line: 2083
            -- upvalues: ImageLabel (ref), u10 (ref), timeUntilNextWeek (ref), u123 (ref), u264 (ref)
            while ImageLabel.Visible do
                ImageLabel.Limited.Timer.Timer.Text = "Leaving in " .. timeUntilNextWeek();
                local v278 = u123();

                if v278 and not v278:FindFirstChild("KillEmoteFinished") then
                    u264("USE!");
                else
                    u264("Kill Emote");
                end;

                task.wait(0.1);
            end;

            u10 = false;
        end);
    else
        script_ScrollingFrame.Parent = script;

        for _, v in pairs(u42) do
            v.Visible = true;
        end;

        for i = 1, 10 do
            local Preview = ImageLabel:FindFirstChild("Preview");

            if not Preview then
                break;
            end;

            Preview:Destroy();
            local _ = i;
        end;
    end;

    for _, v in pairs(CollectionService:GetTagged("gamewins")) do
        v.Visible = not ImageLabel.Visible;
    end;
end;

pcall(u241);
LocalPlayer:GetAttributeChangedSignal("EmoteLoadout"):Connect(u241);
LocalPlayer:GetAttributeChangedSignal("IdlePreview"):Connect(function() -- Line: 2165
    -- upvalues: u17 (ref), u241 (copy)
    u17 = "";
    u241();
end);
LocalPlayer:GetAttributeChangedSignal("ExtraSlots"):Connect(function() -- Line: 2169
    -- upvalues: u258 (copy), u241 (copy)
    u258(true);
    u241();
end);
LocalPlayer:GetAttributeChangedSignal("EmoteSearchBar"):Connect(function() -- Line: 2173
    -- upvalues: u258 (copy)
    u258(true);
end);
local EmoteProducts = Info.EmoteProducts;

local function chec(p279) -- Line: 2180
    -- upvalues: ScrollingFrame (copy), Table2 (copy), Owned (copy)
    local v280 = {};

    if not (ScrollingFrame and ScrollingFrame.Parent) then
        return;
    end;

    local v281 = 0;

    for _, child in pairs(ScrollingFrame:GetChildren()) do
        if child:IsA("TextButton") then
            v281 = v281 + 1;
            table.insert(v280, child.Text);
        end;
    end;

    local v282 = 0;
    local v283 = 0;

    for i, v in pairs(Table2) do
        v282 = v282 + 1;

        if v.Limited and table.find(v280, i) then
            v283 = v283 + 1;
        end;
    end;

    Owned.Text = ("%s / %s"):format(v281, v282);
end;

local function u293() -- Line: 2224
    -- upvalues: LocalPlayer (copy), Table (copy), Owned (copy), u13 (ref), u12 (ref), u14 (copy), EmoteProducts (copy), ImageLabel (copy), string_format_ret (ref)
    local v284 = LocalPlayer:GetAttribute("LastEmoteSpin") or -100;
    local v285 = (LocalPlayer:GetAttribute("TotalKillsFrb") or 0) - v284;
    local v286 = game:GetService("HttpService"):JSONDecode(LocalPlayer:GetAttribute("Emotes") or "[]");
    local v287 = {};
    local v288 = 0;
    local v289 = true;

    for _, v in pairs(v286) do
        v287[v] = true;
    end;

    for i, _ in pairs(Table) do
        if not v287[i] then
            v288 = v288 + 1;
            v289 = false;
        end;
    end;

    local v290 = 0;
    local v291 = 0;

    for i, _ in pairs(Table) do
        v290 = v290 + 1;

        if v287[i] then
            v291 = v291 + 1;
        end;
    end;

    Owned.Text = ("%s / %s"):format(v291, v290);

    if u13 ~= "ALL" and u12 then
        u12();
    end;

    for i, v in pairs(u14) do
        if v287[i] then
            v.Spin.Text = ("<font size=\"45\">%s</font>\n<font color=\"rgb(158, 255, 174)\" transparency=\"1\"><stroke transparency=\"1\" color=\"#00A2FF\" thickness=\"0\">188 ROBUX</stroke></font>"):format(i);
            v.Spin.Check.Visible = true;
        end;
    end;

    for _, v in pairs(EmoteProducts) do
        if v.button then
            if v289 or v288 < v.count then
                v.button.Visible = false;
            else
                v.button.Visible = true;
            end;
        end;
    end;

    if workspace:FindFirstChild("Duel Choice") or workspace:GetAttribute("RankedOnes") then
        ImageLabel.Spin.Text = "";
        ImageLabel.Spin.Position = UDim2.new(5, 0, 5, 0);

        return;
    end;

    if v289 then
        ImageLabel.Spin.Text = "ALL EMOTES OWNED";

        return;
    end;

    if v285 < 50 then
        ImageLabel.Spin.Text = string.format("NEW EMOTE: <font color=\"rgb(255, 85, 85)\">%s KILLS</font>\n<font size=\"16\">HOLD EMOTE DOWN TO CHANGE</font>", 50 - v285);

        return;
    end;

    if ImageLabel.Spin.Text ~= string_format_ret and LocalPlayer:GetAttribute("HandlerLoaded") then
        if shared.notifyemote then
            shared.notifyemote();
        else
            local u292 = tick();
            task.spawn(function() -- Line: 2296
                -- upvalues: u292 (copy)
                repeat
                    task.wait();
                until tick() - u292 > 5 or shared.notifyemote;

                if shared.notifyemote then
                    shared.notifyemote();
                end;
            end);
        end;
    end;

    ImageLabel.Spin.Text = string_format_ret;
end;

ImageLabel.Spin.MouseButton1Click:Connect(function() -- Line: 2310
    -- upvalues: LocalPlayer (copy), ImageLabel (copy)
    local Character = LocalPlayer.Character;

    if Character then
        if ImageLabel.Spin.Text == "" or ImageLabel.Spin.Text == "ALL EMOTES OWNED" then
            return;
        end;

        if workspace:GetAttribute("RankedOnes") then
            ImageLabel.Spin.Visible = false;
            ImageLabel.Spin.Position = UDim2.new(3, 0, 3, 0);

            return;
        end;

        if ImageLabel.Spin.Text:find("CLAIM NEW EMOTE") then
            shared.sfx({
                SoundId = "rbxassetid://4612384643",
                Volume = 0.6,
                Parent = workspace
            }):Play();
            Character.Communicate:FireServer({
                Goal = "Emote Spin"
            });
        end;
    end;
end);

for _, v in pairs({ "TotalKillsFrb", "LastEmoteSpin", "Emotes", "HandlerLoaded", "CanBuyRandom" }) do
    LocalPlayer:GetAttributeChangedSignal(v):Connect(u293);
end;

u293();
u9 = u293;
local EmoteOrder = require(game.ReplicatedStorage.EmoteOrder);
local HttpService = game:GetService("HttpService");
local FontFace = ImageLabel.Spin.FontFace;

local function u295() -- Line: 2360
    -- upvalues: HttpService (copy), LocalPlayer (copy)
    local JSONDecode = HttpService.JSONDecode;
    local v294 = LocalPlayer:GetAttribute("Emotes") or "[]";
    local success, result = pcall(JSONDecode, HttpService, v294);

    return not (success and (type(result) == "table" and result)) and {} or result;
end;

local function u303(p296, p297, p298, p299, p300, p301, p302) -- Line: 2364
    -- upvalues: FontFace (copy)
    local Instance_new_ret = Instance.new(p297);
    Instance_new_ret.BackgroundTransparency = 1;
    Instance_new_ret.AnchorPoint = Vector2.new(0.5, 0.5);
    Instance_new_ret.Position = p299;
    Instance_new_ret.Size = p300;
    Instance_new_ret.FontFace = FontFace;
    Instance_new_ret.RichText = true;
    Instance_new_ret.TextScaled = true;
    Instance_new_ret.TextColor3 = p301;
    Instance_new_ret.TextStrokeTransparency = 0.5;
    Instance_new_ret.Text = p298;
    Instance_new_ret.ZIndex = 51;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = p302;
    UITextSizeConstraint.Parent = Instance_new_ret;
    Instance_new_ret.Parent = p296;

    return Instance_new_ret;
end;

local u304 = nil;

local function v305() -- Line: 2385
    -- upvalues: u304 (ref)
    if u304 then
        u304:Destroy();
        u304 = nil;
    end;
end;

LocalPlayer:GetAttributeChangedSignal("Emotes"):Connect(v305);

local function u308(u306, p307) -- Line: 2392
    -- upvalues: GuiService (copy), ImageLabel (copy), UserInputService (copy), script_Parent (copy), canselect (copy), u46 (ref), focuswheel (copy)
    u306.SelectionGroup = true;
    u306.SelectionBehaviorUp = Enum.SelectionBehavior.Stop;
    u306.SelectionBehaviorDown = Enum.SelectionBehavior.Stop;
    u306.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop;
    u306.SelectionBehaviorRight = Enum.SelectionBehavior.Stop;
    local SelectedObject = GuiService.SelectedObject;

    if not (SelectedObject and SelectedObject:IsDescendantOf(ImageLabel)) and UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
        return;
    end;

    GuiService.SelectedObject = p307;
    u306.Destroying:Once(function() -- Line: 2403
        -- upvalues: GuiService (ref), u306 (copy), ImageLabel (ref), script_Parent (ref), canselect (ref), SelectedObject (copy), u46 (ref), focuswheel (ref)
        local SelectedObject2 = GuiService.SelectedObject;

        if not (SelectedObject2 and SelectedObject2:IsDescendantOf(u306)) then
            return;
        end;

        task.defer(function() -- Line: 2408
            -- upvalues: ImageLabel (ref), script_Parent (ref), canselect (ref), SelectedObject (ref), GuiService (ref), u46 (ref), focuswheel (ref)
            if not (ImageLabel.Visible and script_Parent.Enabled) then
                return;
            end;

            if canselect(SelectedObject) then
                GuiService.SelectedObject = SelectedObject;

                return;
            end;

            if u46 then
                focuswheel();
            end;
        end);
    end);
end;

LocalPlayer:GetAttributeChangedSignal("CanBuyRandom"):Connect(v305);

local function _(p309) -- Line: 2421
    return string.format("%.3f", 100 / p309):gsub("0+$", ""):gsub("%.$", "");
end;

local u310 = u303(ImageLabel, "TextButton", "VIEW ODDS", UDim2.new(1.32, 0, -0.045, 0), UDim2.new(0.3, 0, 0.06, 0), Color3.new(1, 1, 1), 22);
u310.Name = "EmoteOdds";
u310.RichText = false;
u310.ZIndex = 5;
LocalPlayer:GetAttributeChangedSignal("CanBuyRandom"):Connect(function() -- Line: 2428
    -- upvalues: u310 (copy), LocalPlayer (copy)
    u310.Visible = LocalPlayer:GetAttribute("CanBuyRandom") == true;
end);
u310.Visible = LocalPlayer:GetAttribute("CanBuyRandom") == true;
u310.MouseButton1Click:Connect(function() -- Line: 2433
    -- upvalues: u304 (ref), u295 (copy), Table (copy), ImageLabel (copy), u303 (copy), u308 (copy)
    if u304 then
        u304:Destroy();
        u304 = nil;
    end;

    local v311 = {};

    for _, v in ipairs((u295())) do
        v311[v] = true;
    end;

    local v312 = {};

    for i in pairs(Table) do
        if type(i) == "string" and not v311[i] then
            table.insert(v312, i);
        end;
    end;

    table.sort(v312);
    u304 = Instance.new("Frame");
    u304.Name = "EmoteOddsInfo";
    u304.AnchorPoint = Vector2.new(0.5, 0.5);
    u304.Position = UDim2.new(0.5, 0, 0.5, 0);
    u304.Size = UDim2.new(1, 0, 1, 0);
    u304.BackgroundColor3 = Color3.new(0, 0, 0);
    u304.BackgroundTransparency = 0.12;
    u304.BorderSizePixel = 0;
    u304.Active = true;
    u304.ZIndex = 50;
    u304.Parent = ImageLabel;
    local u313 = u304;
    u303(u304, "TextLabel", "EMOTE ODDS", UDim2.new(0.5, 0, 0.08, 0), UDim2.new(0.86, 0, 0.09, 0), Color3.new(1, 1, 1), 34);
    u303(u304, "TextLabel", #v312 > 0 and ("EACH EMOTE BELOW: " .. string.format("%.3f", 100 / #v312):gsub("0+$", ""):gsub("%.$", "") .. "% (1 IN " .. #v312 .. ")" or "YOU OWN EVERY EMOTE") or "YOU OWN EVERY EMOTE", UDim2.new(0.5, 0, 0.155, 0), UDim2.new(0.86, 0, 0.05, 0), Color3.new(1, 1, 1), 18).RichText = false;
    u303(u304, "TextLabel", "ALL EMOTES YOU DON\'T OWN HAVE EQUAL ODDS. PACKS NEVER REPEAT AN EMOTE.", UDim2.new(0.5, 0, 0.215, 0), UDim2.new(0.9, 0, 0.06, 0), Color3.fromRGB(197, 197, 197), 15).RichText = false;
    local ScrollingFrame2 = Instance.new("ScrollingFrame");
    ScrollingFrame2.AnchorPoint = Vector2.new(0.5, 0.5);
    ScrollingFrame2.Position = UDim2.new(0.5, 0, 0.56, 0);
    ScrollingFrame2.Size = UDim2.new(0.9, 0, 0.56, 0);
    ScrollingFrame2.BackgroundTransparency = 1;
    ScrollingFrame2.BorderSizePixel = 0;
    ScrollingFrame2.ScrollBarThickness = 6;
    ScrollingFrame2.CanvasSize = UDim2.new();
    ScrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame2.ZIndex = 51;
    ScrollingFrame2.Parent = u304;
    local UIGridLayout = Instance.new("UIGridLayout");
    UIGridLayout.CellSize = UDim2.new(0.5, -6, 0, 22);
    UIGridLayout.CellPadding = UDim2.new(0, 6, 0, 2);
    UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIGridLayout.Parent = ScrollingFrame2;

    for i, v in ipairs(v312) do
        local v314 = u303(ScrollingFrame2, "TextButton", string.upper(v), UDim2.new(), UDim2.new(), Color3.new(1, 1, 1), 16);
        v314.RichText = false;
        v314.TextXAlignment = Enum.TextXAlignment.Left;
        v314.LayoutOrder = i;
    end;

    local v315 = u303(u304, "TextButton", "CLOSE", UDim2.new(0.5, 0, 0.9, 0), UDim2.new(0.3, 0, 0.09, 0), Color3.fromRGB(255, 101, 101), 30);
    u308(u304, v315);
    v315.MouseButton1Click:Connect(function() -- Line: 2486
        -- upvalues: u304 (ref), u313 (copy)
        if u304 == u313 and u304 then
            u304:Destroy();
            u304 = nil;
        end;
    end);
end);

local function u330(u316) -- Line: 2493
    -- upvalues: u304 (ref), EmoteOrder (copy), LocalPlayer (copy), Table (copy), u295 (copy), ImageLabel (copy), u303 (copy), Table2 (copy), u3 (copy), UserInputService (copy), u308 (copy)
    if u304 then
        u304:Destroy();
    end;

    local v317 = EmoteOrder.next(LocalPlayer.UserId, Table, u295(), u316.count);

    if #v317 == 0 then
        return;
    end;

    u304 = Instance.new("Frame");
    u304.Name = "NextEmotesPreview";
    u304.AnchorPoint = Vector2.new(0.5, 0.5);
    u304.Position = UDim2.new(0.5, 0, 0.5, 0);
    u304.Size = UDim2.new(1, 0, 1, 0);
    u304.BackgroundColor3 = Color3.new(0, 0, 0);
    u304.BackgroundTransparency = 0.12;
    u304.BorderSizePixel = 0;
    u304.Active = true;
    u304.ZIndex = 50;
    u304.Parent = ImageLabel;
    local u318 = u304;
    u303(u304, "TextLabel", "YOUR NEXT " .. #v317 .. " " .. (#v317 == 1 and "EMOTE" or "EMOTES"), UDim2.new(0.5, 0, 0.08, 0), UDim2.new(0.86, 0, 0.09, 0), Color3.new(1, 1, 1), 34);
    u303(u304, "TextLabel", "YOU GET EXACTLY THESE, IN THIS ORDER", UDim2.new(0.5, 0, 0.155, 0), UDim2.new(0.86, 0, 0.05, 0), Color3.fromRGB(197, 197, 197), 18);
    local ScrollingFrame2 = Instance.new("ScrollingFrame");
    ScrollingFrame2.AnchorPoint = Vector2.new(0.5, 0.5);
    ScrollingFrame2.Position = UDim2.new(0.5, 0, 0.52, 0);
    ScrollingFrame2.Size = UDim2.new(0.9, 0, 0.6, 0);
    ScrollingFrame2.BackgroundTransparency = 1;
    ScrollingFrame2.BorderSizePixel = 0;
    ScrollingFrame2.ScrollBarThickness = 6;
    ScrollingFrame2.CanvasSize = UDim2.new();
    ScrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame2.ZIndex = 51;
    ScrollingFrame2.Parent = u304;
    local UIGridLayout = Instance.new("UIGridLayout");
    UIGridLayout.CellSize = UDim2.new(0.5, -6, 0, 26);
    UIGridLayout.CellPadding = UDim2.new(0, 6, 0, 4);
    UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIGridLayout.Parent = ScrollingFrame2;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "EmoteItemPreview";
    Frame2.AnchorPoint = Vector2.new(1, 0.5);
    Frame2.Position = UDim2.new(-0.03, 0, 0.5, 0);
    Frame2.Size = UDim2.new(0.62, 0, 0.75, 0);
    Frame2.SizeConstraint = Enum.SizeConstraint.RelativeYY;
    Frame2.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame2.BackgroundTransparency = 0.12;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 51;
    Frame2.Visible = false;
    Frame2.Parent = u304;
    local v319 = script.Frame.ViewportFrame:Clone();
    v319.AnchorPoint = Vector2.new(0.5, 0.5);
    v319.Position = UDim2.new(0.5, 0, 0.42, 0);
    v319.Size = UDim2.new(0.84, 0, 0.68, 0);
    v319.ZIndex = 52;
    v319.Parent = Frame2;
    local Preview = v319.WorldModel.Preview;
    local Camera = Instance.new("Camera");
    Camera.CFrame = Preview.PrimaryPart.CFrame * CFrame.new(0, 1, -5) * CFrame.Angles(0.3490658503988659, 3.141592653589793, 0);
    Camera.Parent = v319;
    v319.CurrentCamera = Camera;
    local u320 = u303(Frame2, "TextLabel", "", UDim2.new(0.5, 0, 0.87, 0), UDim2.new(0.9, 0, 0.14, 0), Color3.new(1, 1, 1), 22);
    u320.RichText = false;
    u320.ZIndex = 52;
    local u321 = nil;
    local u322 = nil;

    local function _() -- Line: 2558
        -- upvalues: u322 (ref)
        if u322 then
            u322:Stop(0);
            u322:Destroy();
            u322 = nil;
        end;
    end;

    local function u325(u323) -- Line: 2565
        -- upvalues: u321 (ref), Frame2 (copy), u320 (copy), u322 (ref), Table2 (ref), Preview (copy), u3 (ref)
        if u321 == u323 and Frame2.Visible then
            return;
        end;

        u321 = u323;
        u320.Text = string.upper(u323);
        Frame2.Visible = true;

        if u322 then
            u322:Stop(0);
            u322:Destroy();
            u322 = nil;
        end;

        local u324 = Table2[u323];

        if u324 and u324.Animation then
            local function _() -- Line: 2575
                -- upvalues: u324 (copy), u322 (ref), Preview (ref)
                local Animation = Instance.new("Animation");
                Animation.AnimationId = "rbxassetid://" .. u324.Animation;
                u322 = Preview.Humanoid.Animator:LoadAnimation(Animation);
                u322.Looped = true;
                u322:Play();
            end;

            if u3 then
                task.delay(0.3, function() -- Line: 2583
                    -- upvalues: u321 (ref), u323 (copy), Frame2 (ref), u322 (ref), u324 (copy), Preview (ref)
                    if u321 == u323 and (Frame2.Visible and not u322) then
                        local Animation = Instance.new("Animation");
                        Animation.AnimationId = "rbxassetid://" .. u324.Animation;
                        u322 = Preview.Humanoid.Animator:LoadAnimation(Animation);
                        u322.Looped = true;
                        u322:Play();
                    end;
                end);

                return;
            end;

            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://" .. u324.Animation;
            u322 = Preview.Humanoid.Animator:LoadAnimation(Animation);
            u322.Looped = true;
            u322:Play();
        end;
    end;

    local v326 = nil;

    for i, v in ipairs(v317) do
        local v327 = u303(ScrollingFrame2, "TextButton", string.format("%d. %s", i, string.upper(v)), UDim2.new(), UDim2.new(), Color3.new(1, 1, 1), 20);
        v327.RichText = false;
        v327.TextXAlignment = Enum.TextXAlignment.Left;
        v327.LayoutOrder = i;
        v327.MouseEnter:Connect(function() -- Line: 2598
            -- upvalues: u325 (copy), v (copy)
            u325(v);
        end);
        v327.MouseLeave:Connect(function() -- Line: 2601
            -- upvalues: u321 (ref), v (copy), UserInputService (ref), Frame2 (copy), u322 (ref)
            if u321 == v and UserInputService:GetLastInputType() == Enum.UserInputType.MouseMovement then
                u321 = nil;
                Frame2.Visible = false;

                if u322 then
                    u322:Stop(0);
                    u322:Destroy();
                    u322 = nil;
                end;
            end;
        end);
        v327.Activated:Connect(function() -- Line: 2608
            -- upvalues: u325 (copy), v (copy)
            u325(v);
        end);
        v327.SelectionGained:Connect(function() -- Line: 2611
            -- upvalues: u325 (copy), v (copy)
            u325(v);
        end);
        v326 = v326 or v327;
    end;

    local v328 = u303(u304, "TextButton", "BUY THESE " .. #v317, UDim2.new(0.38, 0, 0.9, 0), UDim2.new(0.44, 0, 0.09, 0), Color3.fromRGB(158, 255, 174), 30);
    local v329 = u303(u304, "TextButton", "CANCEL", UDim2.new(0.75, 0, 0.9, 0), UDim2.new(0.24, 0, 0.09, 0), Color3.fromRGB(255, 101, 101), 30);
    u308(u304, v326 or v329);
    v328.MouseButton1Click:Connect(function() -- Line: 2619
        -- upvalues: LocalPlayer (ref), u316 (copy), u304 (ref), u318 (copy)
        game:GetService("MarketplaceService"):PromptProductPurchase(LocalPlayer, u316.id);

        if u304 == u318 then
            u304:Destroy();
            u304 = nil;
        end;
    end);
    v329.MouseButton1Click:Connect(function() -- Line: 2626
        -- upvalues: u304 (ref), u318 (copy)
        if u304 == u318 then
            u304:Destroy();
            u304 = nil;
        end;
    end);
end;

local Bulk = ImageLabel.Bulk;
local ImageButton2 = Bulk.ImageButton;
ImageButton2.Name = "GP";
ImageButton2.Parent = script;

for _, v in pairs(EmoteProducts) do
    local id = v.id;
    local u331 = ImageButton2:Clone();
    u331.Visible = false;
    u331.Parent = Bulk;
    task.spawn(function() -- Line: 2643
        -- upvalues: id (copy), u331 (copy), v (copy)
        local MarketplaceService = game:GetService("MarketplaceService");
        local success, result = pcall(MarketplaceService.GetProductInfo, MarketplaceService, id, Enum.InfoType.Product);
        u331.Spin.Text = string.format("<font size=\"45\">%s</font>\n<font size=\"35\" color=\"rgb(158, 255, 174)\">%s ROBUX</font>", v.count .. " " .. (v.count > 1 and "EMOTES" or "EMOTE"), success and (result and result.PriceInRobux) or "?");
    end);
    u331.Image = "rbxassetid://" .. 15079675105;
    u331.MouseButton1Click:Connect(function() -- Line: 2650
        -- upvalues: LocalPlayer (copy), u330 (ref), v (copy)
        if LocalPlayer:GetAttribute("CanBuyRandom") then
            game:GetService("MarketplaceService"):PromptProductPurchase(LocalPlayer, v.id);

            return;
        end;

        u330(v);
    end);
    v.button = u331;
end;

u293();

function getRarityColor(p332)
    local math_clamp_ret = math.clamp(p332, 100, 799);
    local v333 = {
        {
            threshold = 250,
            color = Color3.fromRGB(255, 255, 255)
        },
        {
            threshold = 400,
            color = Color3.fromRGB(130, 255, 128)
        },
        {
            threshold = 550,
            color = Color3.fromRGB(92, 135, 255)
        },
        {
            threshold = 700,
            color = Color3.fromRGB(255, 165, 0)
        },
        {
            threshold = 799,
            color = Color3.fromRGB(255, 79, 79)
        }
    };

    for _, v in ipairs(v333) do
        if math_clamp_ret <= v.threshold then
            return v.color;
        end;
    end;

    return v333[#v333].color;
end;

local Limited = ImageLabel.Limited;
local ImageButton3 = Limited.List.ImageButton;
ImageButton3.Parent = script;

local function u336() -- Line: 2689
    -- upvalues: LocalPlayer (copy), Limited (copy)
    local v334 = game:GetService("HttpService"):JSONDecode(LocalPlayer:GetAttribute("LimitedPreview") or "[]");

    for _, child in pairs(Limited.List:GetChildren()) do
        local Attribute = child:GetAttribute("ID");

        if child:IsA("ImageButton") and Attribute then
            local v335 = tostring(Attribute);
            local New = child:FindFirstChild("New");

            if New then
                New.Visible = not v334[v335];
            end;
        end;
    end;
end;

local function v348() -- Line: 2704
    -- upvalues: Limited (copy), u14 (copy), LocalPlayer (copy), ImageButton3 (copy), Table2 (copy), u15 (copy), ImageLabel (copy), GuiService (copy), u46 (ref), script_Parent (copy), canselect (copy), focuswheel (copy), u265 (ref), u266 (ref), u267 (ref), u268 (ref), u336 (copy), u293 (copy)
    local Attribute = workspace:GetAttribute("Limited");

    if not Attribute then
        return;
    end;

    local v337 = game:GetService("HttpService"):JSONDecode(Attribute);

    for _, child in pairs(Limited.List:GetChildren()) do
        if child:IsA("ImageButton") then
            child:Destroy();
        end;
    end;

    table.clear(u14);
    local v338 = game:GetService("HttpService"):JSONDecode(LocalPlayer:GetAttribute("Emotes") or "[]");
    local v339 = 0;

    for _, v in pairs(v337.items) do
        v339 = v339 + 1;
        local u340 = table.find(v338, v.Name) ~= nil;
        local u341 = ImageButton3:Clone();
        u341:SetAttribute("ID", v.ID);
        u341.Spin.Text = ("<font size=\"45\">%s</font>\n<font color=\"rgb(158, 255, 174)\">%s ROBUX</font>"):format(v.Name, v.Price);

        if u340 then
            u341.Spin.Text = ("<font size=\"40\">%s</font>\n<font color=\"rgb(120, 255, 150)\">OWNED</font>"):format(v.Name);
            local Check = u341.Spin:FindFirstChild("Check");

            if Check then
                Check.Visible = true;
            end;
        end;

        u341.Image = "rbxassetid://" .. v.Image;
        local u342 = Table2[tostring(v.Name)];
        local u343 = v;
        local v344 = {};
        local v345 = nil;

        for i, v2 in pairs(u15) do
            table.insert(v344, { i, v2.ImageColor3 });
        end;

        for _, v2 in pairs(v344) do
            if u342 and (u342[v2[1]] and (not u342.KillEmote or v2[1] == "KillEmote")) then
                v345 = v2[2];
            end;
        end;

        if v345 then
            u341.Glow.ImageColor3 = v345;
        end;

        u341.Parent = Limited.List;
        u341.Visible = true;

        if u342 and u342.Preview then
            u341.Preview.Visible = true;
            u341.Preview.Activated:Connect(function() -- Line: 2751
                -- upvalues: ImageLabel (ref), u341 (copy), u342 (copy), GuiService (ref), u46 (ref), script_Parent (ref), canselect (ref), focuswheel (ref), LocalPlayer (ref), u343 (copy)
                if ImageLabel:FindFirstChild("Preview") then
                    return;
                end;

                shared.sfx({
                    SoundId = "rbxassetid://10066921516",
                    Volume = 0.25,
                    Parent = workspace
                }):Play();
                local u346 = script.Preview:Clone();
                u346.Loading.LocalScript.Enabled = true;
                u346.Origin.Value = u341.Preview;
                u346:SetAttribute("ID", u342.Preview);
                u346.Parent = ImageLabel;
                local SelectedObject = GuiService.SelectedObject;

                if SelectedObject and (SelectedObject:IsDescendantOf(ImageLabel) and u346:IsA("GuiObject")) then
                    local Frame2 = Instance.new("Frame");
                    Frame2.BackgroundTransparency = 1;
                    u346.SelectionImageObject = Frame2;
                    u346.Selectable = true;
                    u346.NextSelectionUp = u346;
                    u346.NextSelectionDown = u346;
                    u346.NextSelectionLeft = u346;
                    u346.NextSelectionRight = u346;
                    GuiService.SelectedObject = u346;
                    u346.Destroying:Once(function() -- Line: 2772
                        -- upvalues: GuiService (ref), u346 (copy), u46 (ref), ImageLabel (ref), script_Parent (ref), canselect (ref), SelectedObject (copy), focuswheel (ref)
                        task.defer(function() -- Line: 2773
                            -- upvalues: GuiService (ref), u346 (ref), u46 (ref), ImageLabel (ref), script_Parent (ref), canselect (ref), SelectedObject (ref), focuswheel (ref)
                            local SelectedObject2 = GuiService.SelectedObject;

                            if SelectedObject2 and SelectedObject2 ~= u346 then
                                return;
                            end;

                            if not (u46 and (ImageLabel.Visible and script_Parent.Enabled)) then
                                return;
                            end;

                            if canselect(SelectedObject) then
                                GuiService.SelectedObject = SelectedObject;

                                return;
                            end;

                            focuswheel();
                        end);
                    end);
                end;

                if u342.Preview == 132667596929569 or (u342.Preview == 80527003220550 or (u342.Preview == 97332443582360 or (u342.Preview == 72385565295818 or (u342.Preview == 97599293604082 or (u342.Preview == 82535683894728 or (u342.Preview == 76084431152851 or u342.Preview == 126033249793452)))))) then
                    u346.VideoFrame.Volume = 100;
                end;

                LocalPlayer.Character.Communicate:FireServer({
                    Goal = "Limited Preview",
                    Limited = u343.ID
                });
            end);
        else
            u341.Preview.Visible = false;
        end;

        u341.Activated:Connect(function() -- Line: 2819
            -- upvalues: u340 (copy), LocalPlayer (ref), u343 (copy)
            if u340 then
                return;
            end;

            LocalPlayer.Character.Communicate:FireServer({
                Goal = "Prompt Limited Purchase",
                Limited = u343.Number
            });
        end);
        u14[u343.Name] = u341;
    end;

    local v347 = ({ 0.317, 0.151, -0.01 })[v339] or -0.01;
    local Timer = ImageLabel.Limited.Timer;
    Timer.Position = UDim2.new(Timer.Position.X.Scale, Timer.Position.X.Offset, v347, Timer.Position.Y.Offset);
    u265 = v337.info.startOfYear;
    u266 = v337.info.currentWeek;
    u267 = v337.info.secondsInWeek;
    u268 = v337.info.waveend;
    u336();
    u293();
end;

workspace:GetAttributeChangedSignal("Limited"):Connect(v348);
pcall(v348);
LocalPlayer:GetAttributeChangedSignal("LimitedPreview"):Connect(u336);