-- LocalScript: LocalScript
-- Path: Players/Justice_Coder/PlayerGui/Bar/MagicHealth/Health/Bar/LocalScript

-- Decompiled with Potassium's decompiler.

task.wait();
local script_Parent = script.Parent;
local LocalPlayer = game.Players.LocalPlayer;
local Parent = script.Parent.Parent.Parent;
local Character = LocalPlayer.Character;
local _ = Character.PrimaryPart;
local UserInputService = game:GetService("UserInputService");
local u1 = false;
Parent.Visible = true;
shared.barMain = Parent;
local u2 = nil;
local u3 = nil;
local u4 = nil;

local function u16() -- Line: 14
    -- upvalues: Character (copy), u2 (ref), u3 (ref), u4 (ref), Parent (copy)
    if Character:GetAttribute("Character") ~= "Batter" then
        return;
    end;

    local TweenService = game:GetService("TweenService");

    if not u2 then
        u2 = Instance.new("Frame");
        u2.Name = "Rage";
        u2.BackgroundTransparency = 1;
        u2.AnchorPoint = Vector2.new(0.5, 0.5);
        u2.Position = UDim2.new(0.5, 0, 0, -7.5);
        u2.Size = UDim2.new(1, 0, 0, 7);
        local u5 = {};

        local function _(p6, p7, p8, p9, p10, p11) -- Line: 27
            -- upvalues: u2 (ref), u5 (copy)
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = p6;
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Image = p7;
            ImageLabel.ImageColor3 = p8;
            ImageLabel.ImageTransparency = 1;
            ImageLabel.ScaleType = Enum.ScaleType.Stretch;
            ImageLabel.Size = p11;
            ImageLabel.ZIndex = p10;
            ImageLabel.Parent = u2;
            u5[ImageLabel] = p9;

            return ImageLabel;
        end;

        local Color3_fromRGB_ret = Color3.fromRGB(20, 20, 20);
        local UDim2_fromScale_ret = UDim2.fromScale(1, 1);
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Track";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = "rbxassetid://7884720727";
        ImageLabel.ImageColor3 = Color3_fromRGB_ret;
        ImageLabel.ImageTransparency = 1;
        ImageLabel.ScaleType = Enum.ScaleType.Stretch;
        ImageLabel.Size = UDim2_fromScale_ret;
        ImageLabel.ZIndex = 1;
        ImageLabel.Parent = u2;
        u5[ImageLabel] = 0.45;
        local Frame = Instance.new("Frame");
        Frame.Name = "FillClip";
        Frame.BackgroundTransparency = 1;
        Frame.ClipsDescendants = true;
        Frame.Size = UDim2.fromScale(0, 1);
        Frame.ZIndex = 2;
        Frame.Parent = u2;
        local Color3_fromRGB_ret2 = Color3.fromRGB(255, 87, 87);
        local UDim2_fromScale_ret2 = UDim2.fromScale(1, 1);
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "Fill";
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.Image = "rbxassetid://7884720727";
        ImageLabel2.ImageColor3 = Color3_fromRGB_ret2;
        ImageLabel2.ImageTransparency = 1;
        ImageLabel2.ScaleType = Enum.ScaleType.Stretch;
        ImageLabel2.Size = UDim2_fromScale_ret2;
        ImageLabel2.ZIndex = 2;
        ImageLabel2.Parent = u2;
        u5[ImageLabel2] = 0;
        ImageLabel2.Parent = Frame;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = -90;
        UIGradient.Color = ColorSequence.new(Color3.fromRGB(200, 200, 200), Color3.new(1, 1, 1));
        UIGradient.Parent = ImageLabel2;
        u3 = Instance.new("NumberValue");
        u3.Name = "Amount";
        u3.Changed:Connect(function(p12) -- Line: 57
            -- upvalues: Frame (copy), ImageLabel2 (copy)
            Frame.Size = UDim2.fromScale(p12, 1);
            ImageLabel2.Size = UDim2.fromScale(1 / math.max(p12, 0.001), 1);
        end);
        u3.Parent = u2;
        local Color3_new_ret = Color3.new(0, 0, 0);
        local UDim2_fromScale_ret3 = UDim2.fromScale(1, 1);
        local ImageLabel3 = Instance.new("ImageLabel");
        ImageLabel3.Name = "Glow";
        ImageLabel3.BackgroundTransparency = 1;
        ImageLabel3.Image = "rbxassetid://7885533165";
        ImageLabel3.ImageColor3 = Color3_new_ret;
        ImageLabel3.ImageTransparency = 1;
        ImageLabel3.ScaleType = Enum.ScaleType.Stretch;
        ImageLabel3.Size = UDim2_fromScale_ret3;
        ImageLabel3.ZIndex = 3;
        ImageLabel3.Parent = u2;
        u5[ImageLabel3] = 0.5;
        u4 = Instance.new("NumberValue");
        u4.Name = "Fade";
        u4.Changed:Connect(function(p13) -- Line: 65
            -- upvalues: u5 (copy)
            for i, v in pairs(u5) do
                i.ImageTransparency = 1 - (1 - v) * p13;
            end;
        end);
        u4.Parent = u2;
        u2.Parent = Parent;
    end;

    TweenService:Create(u4, TweenInfo.new(0.15), {
        Value = 1
    }):Play();
    local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local v14 = {};
    local v15 = Character:GetAttribute("Rage") or 0;
    v14.Value = math.clamp(v15, 0, 100) / 100;
    TweenService:Create(u3, TweenInfo_new_ret, v14):Play();
end;

Character:GetAttributeChangedSignal("Rage"):Connect(u16);
task.spawn(function() -- Line: 77
    -- upvalues: Character (copy), u16 (copy), Parent (copy)
    local os_clock_ret = os.clock();

    while not Character:GetAttribute("Character") and os.clock() - os_clock_ret < 10 do
        task.wait();
    end;

    if Character:GetAttribute("Character") ~= "Batter" then
        return;
    end;

    u16();
    local cdholder = Parent:WaitForChild("cdholder", 5);

    if cdholder then
        cdholder.Position = cdholder.Position - UDim2.fromOffset(0, 12);
    end;
end);
local v17 = Parent:FindFirstChildOfClass("UIScale");

if v17 then
    v17:Destroy();
end;

local u18 = Parent.Parent and Parent.Parent:FindFirstChildOfClass("UIScale");

if UserInputService.TouchEnabled and Parent.Parent then
    Parent.Parent.ScreenInsets = Enum.ScreenInsets.None;
end;

task.spawn(function() -- Line: 105
    -- upvalues: UserInputService (copy), Character (copy)
    if UserInputService.TouchEnabled then
        local Attribute = Character:GetAttribute("Character");

        if not Attribute then
            repeat
                task.wait();
            until Character:GetAttribute("Character");

            Attribute = Character:GetAttribute("Character");
        end;

        if Attribute == "Batter" or (Attribute == "Zombie" or (Attribute == "KJ" or Attribute == "Hunter")) then
            return;
        end;

        for _, v in pairs({ script.Parent.Parent.Parent.cdholder }) do
            v.Position = v.Position + UDim2.new(0, 0, -0.65, 0);
        end;
    end;
end);

if UserInputService.TouchEnabled and not shared.barPos then
    task.spawn(function() -- Line: 128
        -- upvalues: LocalPlayer (copy), u18 (copy), Parent (copy)
        LocalPlayer:WaitForChild("LoadedData", 10);

        if shared.barPos then
            return;
        end;

        local v19 = tick();

        repeat
            task.wait();
        until LocalPlayer:GetAttribute("BarLayout") or tick() - v19 >= 5;

        wait(0.5);
        local Attribute = LocalPlayer:GetAttribute("BarLayout");

        if Attribute and (Attribute ~= "{}" and Attribute ~= "") then
            local success, result = pcall(function() -- Line: 143
                -- upvalues: Attribute (copy)
                return game:GetService("HttpService"):JSONDecode(Attribute);
            end);

            if success and (typeof(result) == "table" and result.Position) then
                shared.barPos = UDim2.new(result.Position[1], result.Position[2], result.Position[3], result.Position[4]);

                if result.Scale and result.Scale ~= 1 then
                    shared.barScale = result.Scale;
                end;

                if u18 and shared.barScale then
                    u18.Scale = shared.barScale;
                end;

                Parent:TweenPosition(shared.barPos, Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.5, true);
            end;
        end;
    end);
end;

if LocalPlayer:GetAttribute("BarLayout") and UserInputService.TouchEnabled then
    if u18 and shared.barScale then
        u18.Scale = shared.barScale;
    end;

    if shared.barPos then
        Parent.Position = shared.barPos;
    end;
end;

local u20 = false;

local function isBaldOrKJ() -- Line: 173
    -- upvalues: Character (copy)
    return Character:GetAttribute("Character") == "Bald" and true or Character:GetAttribute("Character") == "KJ";
end;

local function isCustomAwakenBypass() -- Line: 177
    -- upvalues: Character (copy)
    return Character:GetAttribute("CustomAwakenBarBypass") == true;
end;

local function shouldHardHideUltBar() -- Line: 181
    -- upvalues: Character (copy)
    local v21 = Character:GetAttribute("Ulted") and (Character:GetAttribute("Character") == "Bald" and true or Character:GetAttribute("Character") == "KJ");

    if v21 then
        local v22 = Character:GetAttribute("CustomAwakenBarBypass") == true;
        v21 = not v22;
    end;

    return v21;
end;

local function _() -- Line: 185
    -- upvalues: UserInputService (copy)
    if shared.barPos then
        return shared.barPos;
    end;

    return UDim2.new(0.5, 0, 1, -(UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and 150 or 90));
end;

local function _() -- Line: 192
    -- upvalues: UserInputService (copy)
    local v23;

    if shared.barPos then
        v23 = shared.barPos;
    else
        v23 = UDim2.new(0.5, 0, 1, -(UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and 150 or 90));
    end;

    return UDim2.new(v23.X.Scale, v23.X.Offset, v23.Y.Scale, v23.Y.Offset + 250);
end;

local u24 = nil;

local function u30() -- Line: 198
    -- upvalues: Parent (copy), Character (copy), u1 (ref), u24 (ref), UserInputService (copy)
    if shared.draggingBar then
        return;
    end;

    Parent:FindFirstChild("TextLabel");
    local v25, v26;

    if Character:FindFirstChild("UFW") or (workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable or (u1 or Character:FindFirstChild("HideUlt"))) then
        if not u24 then
            v25 = Parent;

            if shared.barPos then
                v26 = shared.barPos;
            else
                v26 = UDim2.new(0.5, 0, 1, -(UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and 150 or 90));
            end;

            v25:TweenPosition(UDim2.new(v26.X.Scale, v26.X.Offset, v26.Y.Scale, v26.Y.Offset + 250), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 1, true);
            u24 = true;
        end;
    else
        local v27 = Character:GetAttribute("Ulted") and (Character:GetAttribute("Character") == "Bald" and true or Character:GetAttribute("Character") == "KJ");

        if v27 then
            local v28 = Character:GetAttribute("CustomAwakenBarBypass") == true;
            v27 = not v28;
        end;

        if v27 then
            if not u24 then
                v25 = Parent;

                if shared.barPos then
                    v26 = shared.barPos;
                else
                    v26 = UDim2.new(0.5, 0, 1, -(UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and 150 or 90));
                end;

                v25:TweenPosition(UDim2.new(v26.X.Scale, v26.X.Offset, v26.Y.Scale, v26.Y.Offset + 250), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 1, true);
                u24 = true;
            end;
        elseif u24 then
            local v29;

            if shared.barPos then
                v29 = shared.barPos;
            else
                v29 = UDim2.new(0.5, 0, 1, -(UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and 150 or 90));
            end;

            Parent:TweenPosition(v29, Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 1, true);
            u24 = false;
        end;
    end;
end;

local function u33() -- Line: 220
    -- upvalues: UserInputService (copy), LocalPlayer (copy)
    local Ult = script.Parent.Parent.Parent.Ult;
    local TextLabel = Ult.TextLabel;

    if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad or not UserInputService.GamepadEnabled then
        Ult.Text = "[G]";
        TextLabel.Text = "[G]";

        return;
    end;

    local v31 = Enum.KeyCode[LocalPlayer:GetAttribute("S_ControllerAwakening") or "DPadUp"];
    local v32 = UserInputService:GetStringForKeyCode(v31):gsub("Button", ""):gsub("DPad", "DPad ");
    Ult.Text = LocalPlayer:GetAttribute("S_ControllerHints") == false and "" or ("[" .. v32:upper() .. "]" or "");
    TextLabel.Text = Ult.Text;
    Ult.ImageLabel.Image = UserInputService:GetImageForKeyCode(v31);
end;

Parent.ImageButton.MouseButton1Click:Connect(function() -- Line: 236
    -- upvalues: Character (copy)
    if shared.draggingButtons or (shared.draggingBar or shared.draggingHotbar) then
        return;
    end;

    local v34 = Character:FindFirstChild("Communicate") or Character:WaitForChild("Communicate", 5);

    if v34 then
        v34:FireServer({
            Goal = "KeyPress",
            Tick = 1,
            Key = Enum.KeyCode.G,
            MoveDirection = Character.Humanoid.MoveDirection
        });
    end;
end);

local function updinput() -- Line: 249
    -- upvalues: u33 (copy), Parent (copy), UserInputService (copy), LocalPlayer (copy)
    u33();
    local Ult = Parent.Ult;
    local ImageLabel = Ult.ImageLabel;
    local v35;

    if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
        v35 = UserInputService.GamepadEnabled and Ult.Visible and LocalPlayer:GetAttribute("S_ControllerHints") ~= false;
    else
        v35 = false;
    end;

    ImageLabel.Visible = v35;
end;

Parent.Ult:GetPropertyChangedSignal("Visible"):Connect(updinput);
UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(updinput);
UserInputService.GamepadConnected:Connect(updinput);
UserInputService.GamepadDisconnected:Connect(updinput);
LocalPlayer:GetAttributeChangedSignal("S_ControllerHints"):Connect(updinput);
LocalPlayer:GetAttributeChangedSignal("S_ControllerAwakening"):Connect(updinput);
u33();
local Ult = Parent.Ult;
local ImageLabel = Ult.ImageLabel;
local v36;

if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
    v36 = UserInputService.GamepadEnabled and Ult.Visible and LocalPlayer:GetAttribute("S_ControllerHints") ~= false;
else
    v36 = false;
end;

ImageLabel.Visible = v36;
local u37 = nil;

local function u38() -- Line: 263
    -- upvalues: script_Parent (copy), u37 (ref), LocalPlayer (copy), u33 (copy)
    script_Parent:TweenSize(UDim2.new((u37 or LocalPlayer:GetAttribute("Ultimate")) / 100, 0, 0, 25), nil, nil, 0.4, true);
    u33();

    if LocalPlayer:GetAttribute("Ultimate") >= 100 then
        script.Parent.Parent.Parent.Ult.Visible = true;

        return;
    end;

    script.Parent.Parent.Parent.Ult.Visible = false;
end;

local function runUltPopFlow() -- Line: 274
    -- upvalues: u20 (ref), Character (copy), u1 (ref), u37 (ref), u38 (copy), u30 (copy), LocalPlayer (copy)
    if u20 then
        return;
    end;

    if not Character:GetAttribute("Ulted") then
        return;
    end;

    if (Character:GetAttribute("Character") == "Bald" or Character:GetAttribute("Character") == "KJ") and Character:GetAttribute("CustomAwakenBarBypass") ~= true then
        return;
    end;

    if not Character:GetAttribute("UltimateTime") then
        return;
    end;

    u20 = true;
    local u39 = tick();
    local u40 = Character:GetAttribute("Character") == "Zombie" and 40 or 10;
    local u41 = false;
    u1 = true;
    u37 = 100;
    u38();
    u30();
    local u42 = nil;
    u42 = LocalPlayer.Backpack.ChildAdded:Connect(function(p43) -- Line: 300
        -- upvalues: u39 (copy), u40 (copy), u42 (ref), LocalPlayer (ref), u41 (ref)
        if u40 < tick() - u39 then
            return u42:Disconnect();
        end;

        if p43:IsA("Tool") and game:GetService("CollectionService"):HasTag(p43, "Ultimate" .. LocalPlayer.Name) then
            u41 = true;

            return u42:Disconnect();
        end;
    end);

    repeat
        task.wait();
    until u41 or (u40 < tick() - u39 or Character:FindFirstChild("BeganUltRn"));

    u1 = nil;
    u30();

    if u42 then
        u42:Disconnect();
    end;

    if u40 < tick() - u39 then
        u37 = nil;
        u20 = false;

        return u38();
    end;

    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = 1;
    NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 324
        -- upvalues: u37 (ref), NumberValue (ref), u38 (ref)
        u37 = NumberValue.Value * 100;
        u38();
    end);
    local PrimaryPart = Character.PrimaryPart;
    local u44 = nil;
    u44 = PrimaryPart:GetAttributeChangedSignal("fill"):Connect(function() -- Line: 332
        -- upvalues: Character (ref), NumberValue (ref), PrimaryPart (copy), u37 (ref), u44 (ref), u20 (ref), u38 (ref)
        if Character:GetAttribute("CanCosmic") and not Character:FindFirstChild("CosmicTriggered") then
            NumberValue.Value = 1;

            return;
        end;

        local Attribute = PrimaryPart:GetAttribute("fill");

        if not Attribute or Attribute <= 0 then
            u37 = nil;

            if NumberValue then
                NumberValue:Destroy();
                NumberValue = nil;
            end;

            if u44 then
                u44:Disconnect();
                u44 = nil;
            end;

            u20 = false;

            return u38();
        end;

        NumberValue.Value = Attribute;
    end);
end;

Character:GetAttributeChangedSignal("Ulted"):Connect(function() -- Line: 356
    -- upvalues: Character (copy), u20 (ref), u30 (copy), runUltPopFlow (copy)
    if Character:GetAttribute("Ulted") then
        runUltPopFlow();

        return;
    end;

    u20 = false;
    u30();
end);
Character:GetAttributeChangedSignal("CustomAwakenBarBypass"):Connect(function() -- Line: 366
    -- upvalues: u30 (copy), Character (copy), runUltPopFlow (copy)
    u30();

    if Character:GetAttribute("Ulted") and Character:GetAttribute("CustomAwakenBarBypass") == true then
        runUltPopFlow();
    end;
end);
LocalPlayer:GetAttributeChangedSignal("Ultimate"):Connect(u38);

if (LocalPlayer:GetAttribute("Ultimate") or 0) >= 100 then
    u33();
    script.Parent.Parent.Parent.Ult.Visible = true;
end;

workspace.CurrentCamera:GetPropertyChangedSignal("CameraType"):Connect(u30);
Character:GetAttributeChangedSignal("Ulted"):Connect(u30);
Character:GetAttributeChangedSignal("CustomAwakenBarBypass"):Connect(u30);
Character.ChildAdded:Connect(u30);
Character.ChildRemoved:Connect(u30);
script_Parent.Size = UDim2.new((LocalPlayer:GetAttribute("Ultimate") or 0) / 100, 0, 0, 25);
local u45 = {
    [0] = "rbxassetid://82962465996640",
    [1] = "rbxassetid://87983253118081",
    [2] = "rbxassetid://118327710715695",
    [3] = "rbxassetid://83005204809758",
    [4] = "rbxassetid://100217661407423",
    [5] = "rbxassetid://88641627138967",
    [6] = "rbxassetid://110295082123006",
    [7] = "rbxassetid://137025830018693",
    [8] = "rbxassetid://134392286633664",
    [9] = "rbxassetid://106359497596564",
    [10] = "rbxassetid://91638120002030",
    [11] = "rbxassetid://136913580584425",
    [12] = "rbxassetid://130271725722855",
    [13] = "rbxassetid://70865803781085",
    [14] = "rbxassetid://132112097379667",
    [15] = "rbxassetid://89608652687630",
    [16] = "rbxassetid://85670335141883",
    [17] = "rbxassetid://133442223330338",
    [18] = "rbxassetid://124105736954049",
    [19] = "rbxassetid://120156088230665",
    [20] = "rbxassetid://106682796416638",
    [21] = "rbxassetid://104725110845302",
    [22] = "rbxassetid://109993900980939",
    [23] = "rbxassetid://86631021907598",
    [24] = "rbxassetid://74899341433835",
    [25] = "rbxassetid://138091963759115",
    [26] = "rbxassetid://122698048236109",
    [27] = "rbxassetid://110848443262647",
    [28] = "rbxassetid://93673138614952",
    [29] = "rbxassetid://99428018627004",
    [30] = "rbxassetid://75522165745711",
    [31] = "rbxassetid://129314544801969",
    [32] = "rbxassetid://138607537325006",
    [33] = "rbxassetid://80382739395565",
    [34] = "rbxassetid://85222793140131",
    [35] = "rbxassetid://129898051831293",
    [36] = "rbxassetid://82407966748966",
    [37] = "rbxassetid://108590445661978",
    [38] = "rbxassetid://89715914640527",
    [39] = "rbxassetid://82138831175526",
    [40] = "rbxassetid://81424349898795",
    [41] = "rbxassetid://104876280545390",
    [42] = "rbxassetid://76511487774990",
    [43] = "rbxassetid://82504839734172",
    [44] = "rbxassetid://109393450976155",
    [45] = "rbxassetid://90570341749739",
    [46] = "rbxassetid://134673489611532",
    [47] = "rbxassetid://129706753595226",
    [48] = "rbxassetid://109199983100050",
    [49] = "rbxassetid://122243724753359",
    [50] = "rbxassetid://88409441827707",
    [51] = "rbxassetid://135561070195806",
    [52] = "rbxassetid://138697977094069",
    [53] = "rbxassetid://121287121840059",
    [54] = "rbxassetid://73206247593191",
    [55] = "rbxassetid://89602596637131",
    [56] = "rbxassetid://70858693806198",
    [57] = "rbxassetid://116801337020632",
    [58] = "rbxassetid://71566130476762",
    [59] = "rbxassetid://132031878546241",
    [60] = "rbxassetid://107594536991914",
    [61] = "rbxassetid://84843418488639",
    [62] = "rbxassetid://101562648716944",
    [63] = "rbxassetid://124865406512265",
    [64] = "rbxassetid://100568466535672",
    [65] = "rbxassetid://120501098567550",
    [66] = "rbxassetid://109990814409229",
    [67] = "rbxassetid://82391233844083",
    [68] = "rbxassetid://107466338628922",
    [69] = "rbxassetid://73591054122949",
    [70] = "rbxassetid://81863088331490",
    [71] = "rbxassetid://95953467976410",
    [72] = "rbxassetid://99918823833061",
    [73] = "rbxassetid://101619232710719",
    [74] = "rbxassetid://110179893753920",
    [75] = "rbxassetid://76313417345310",
    [76] = "rbxassetid://95882483224967",
    [77] = "rbxassetid://118519514721679",
    [78] = "rbxassetid://76044993019461",
    [79] = "rbxassetid://79755988827638",
    [80] = "rbxassetid://90256670799256",
    [81] = "rbxassetid://84535120874433",
    [82] = "rbxassetid://82677169603780",
    [83] = "rbxassetid://96551438330305",
    [84] = "rbxassetid://130889422436840",
    [85] = "rbxassetid://81977842240827",
    [86] = "rbxassetid://128378588913438",
    [87] = "rbxassetid://125620095924248",
    [88] = "rbxassetid://75112916891781",
    [89] = "rbxassetid://139190736242961",
    [90] = "rbxassetid://126224024814041",
    [91] = "rbxassetid://131700075770399",
    [92] = "rbxassetid://109472972295650",
    [93] = "rbxassetid://114380945877348",
    [94] = "rbxassetid://81096060190246",
    [95] = "rbxassetid://88685561059859",
    [96] = "rbxassetid://96707128495207",
    [97] = "rbxassetid://131155209100892",
    [98] = "rbxassetid://138046436271033",
    [99] = "rbxassetid://72170736460695",
    [100] = "rbxassetid://128852460536951",
    [101] = "rbxassetid://74490544790864",
    [102] = "rbxassetid://104144776025147",
    [103] = "rbxassetid://107525872628611",
    [104] = "rbxassetid://130045447468838",
    [105] = "rbxassetid://131050281657098",
    [106] = "rbxassetid://78226410556910",
    [107] = "rbxassetid://129714710030601",
    [108] = "rbxassetid://99960222384255",
    [109] = "rbxassetid://123405845991413",
    [110] = "rbxassetid://132322766282397",
    [111] = "rbxassetid://121707923012784",
    [112] = "rbxassetid://117534542541325",
    [113] = "rbxassetid://139433756169613",
    [114] = "rbxassetid://87762222466961",
    [115] = "rbxassetid://102335733018590",
    [116] = "rbxassetid://125553732696566",
    [117] = "rbxassetid://139340098080824",
    [118] = "rbxassetid://126680076602012",
    [119] = "rbxassetid://109920412394070",
    [120] = "rbxassetid://118385218380772",
    [121] = "rbxassetid://108367275962679",
    [122] = "rbxassetid://87682738621136",
    [123] = "rbxassetid://98566557991115",
    [124] = "rbxassetid://72019834327939",
    [125] = "rbxassetid://134012835610840",
    [126] = "rbxassetid://82046616632489",
    [127] = "rbxassetid://118501686390863",
    [128] = "rbxassetid://78280412939374",
    [129] = "rbxassetid://125665746556767",
    [130] = "rbxassetid://84994011117393",
    [131] = "rbxassetid://116446951057621",
    [132] = "rbxassetid://106565063040361",
    [133] = "rbxassetid://134661667647340",
    [134] = "rbxassetid://74149522283600",
    [135] = "rbxassetid://129899866302697"
};
local u46 = 0;
local Bar = script.Parent.Bar;
Bar.ImageColor3 = Color3.fromRGB(255, 87, 87);
Bar.Image = "rbxassetid://7884720727";
local Frame = Instance.new("Frame");
Frame.Name = "CosmicFrames";
Frame.BackgroundTransparency = 1;
Frame.BorderSizePixel = 0;
Frame.Size = UDim2.fromScale(1, 1);
Frame.ZIndex = Bar.ZIndex;
Frame.Visible = false;
Frame.Parent = Bar;
local u47 = {};
local u48 = nil;

local function u49() -- Line: 546
    -- upvalues: u48 (ref), u45 (copy), Bar (copy), Frame (copy), u47 (copy)
    if u48 then
        return;
    end;

    u48 = true;

    for i = 0, 135 do
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "F" .. i;
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.BorderSizePixel = 0;
        ImageLabel2.Size = UDim2.fromScale(1, 1);
        ImageLabel2.ImageColor3 = Color3.fromRGB(255, 255, 255);
        ImageLabel2.Image = u45[i];
        ImageLabel2.ScaleType = Bar.ScaleType;
        ImageLabel2.Visible = false;
        ImageLabel2.Parent = Frame;
        u47[i] = ImageLabel2;
        local _ = i;
    end;

    if not shared.cosmicPreloaded then
        shared.cosmicPreloaded = true;
        task.spawn(function() -- Line: 564
            -- upvalues: Frame (ref)
            pcall(function() -- Line: 565
                -- upvalues: Frame (ref)
                game:GetService("ContentProvider"):PreloadAsync(Frame:GetChildren());
            end);
        end);
    end;
end;

local u50 = -1;

local function showCosmicFrame(p51) -- Line: 573
    -- upvalues: u50 (ref), u47 (copy)
    if u50 == p51 then
        return;
    end;

    local v52 = u47[u50];

    if v52 then
        v52.Visible = false;
    end;

    local v53 = u47[p51];

    if v53 then
        v53.Visible = true;
    end;

    u50 = p51;
end;

local Info = require(game.ReplicatedStorage.Info);

local function u75() -- Line: 584
    -- upvalues: u49 (copy), u37 (ref), u38 (copy), Character (copy), u45 (copy), Bar (copy), Frame (copy), u50 (ref), u47 (copy), Info (copy), u46 (ref)
    u49();
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = 1;
    u37 = 100;
    u38();
    local u54 = NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 590
        -- upvalues: u37 (ref), NumberValue (copy), u38 (ref)
        u37 = NumberValue.Value * 100;
        u38();
    end);
    local u55 = false;
    local u56 = false;
    local u57 = nil;
    local u58 = nil;
    local u59 = nil;
    local u60 = nil;
    local u61 = nil;
    local u62 = nil;

    local function u63() -- Line: 601
        -- upvalues: u55 (ref), u57 (ref), u54 (copy), NumberValue (copy), u59 (ref), u60 (ref), u61 (ref), u62 (ref), u37 (ref), u38 (ref)
        if u55 then
            return;
        end;

        u55 = true;

        if u57 then
            u57:Pause();
            u57:Destroy();
        end;

        u54:Disconnect();
        NumberValue:Destroy();

        if u59 then
            u59:Disconnect();
        end;

        if u60 then
            u60:Disconnect();
        end;

        if u61 then
            u61:Disconnect();
        end;

        if u62 then
            u62:Disconnect();
        end;

        u37 = nil;
        u38();
    end;

    task.delay(5, function() -- Line: 622
        -- upvalues: u56 (ref), u55 (ref), u57 (ref), NumberValue (copy)
        if u56 or u55 then
            return;
        end;

        u57 = game:GetService("TweenService"):Create(NumberValue, TweenInfo.new(4.845, Enum.EasingStyle.Linear), {
            Value = 0
        });
        u57:Play();
    end);
    task.delay(10, function() -- Line: 628
        -- upvalues: u56 (ref), u55 (ref), u63 (copy)
        if u56 or u55 then
            return;
        end;

        u63();
    end);
    Character:SetAttribute("UltimateName", "COSMIC FORM");
    local u64 = #u45;
    Bar.ImageTransparency = 1;
    Frame.Visible = true;

    local function u68() -- Line: 639
        -- upvalues: u58 (ref), Character (ref), Frame (ref), u50 (ref), u47 (ref), Bar (ref), Info (ref), u38 (ref), u46 (ref), u64 (copy)
        u58 = shared.loop(function() -- Line: 640
            -- upvalues: Character (ref), Frame (ref), u50 (ref), u47 (ref), Bar (ref), Info (ref), u38 (ref), u58 (ref), u46 (ref), u64 (ref)
            if not (Character:GetAttribute("CanCosmic") or Character:FindFirstChild("CosmicTriggered")) then
                Frame.Visible = false;

                if u50 >= 0 and u47[u50] then
                    u47[u50].Visible = false;
                end;

                u50 = -1;
                game:GetService("TweenService"):Create(Bar, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                    ImageTransparency = 0
                }):Play();
                Character:SetAttribute("UltimateName", Info.Skillsets[Character:GetAttribute("Character")].UltimateName);
                u38();

                return u58();
            end;

            u46 = (u46 + 1) % (u64 + 1);
            local v65 = u46;

            if u50 == v65 then
                return;
            end;

            local v66 = u47[u50];

            if v66 then
                v66.Visible = false;
            end;

            local v67 = u47[v65];

            if v67 then
                v67.Visible = true;
            end;

            u50 = v65;
        end, n);
    end;

    u68();

    local function u73(u69) -- Line: 662
        -- upvalues: u56 (ref), u55 (ref), u57 (ref), u58 (ref), NumberValue (copy), u37 (ref), u38 (ref), u68 (ref), Character (ref), u63 (copy), u59 (ref), u61 (ref), u62 (ref)
        if u56 or u55 then
            return;
        end;

        u56 = true;

        if u57 then
            u57:Pause();
            u57:Destroy();
            u57 = nil;
        end;

        if u58 then
            u58();
            u58 = nil;
        end;

        NumberValue.Value = 1;
        u37 = 100;
        u38();

        local function u72() -- Line: 679
            -- upvalues: u55 (ref), u58 (ref), u68 (ref), Character (ref), u63 (ref), NumberValue (ref), u59 (ref)
            if u55 then
                return;
            end;

            if not u58 then
                u68();
            end;

            local PrimaryPart = Character.PrimaryPart;

            if not PrimaryPart then
                return u63();
            end;

            local u70 = false;

            local function v71() -- Line: 687
                -- upvalues: u55 (ref), PrimaryPart (copy), u70 (ref), u63 (ref), NumberValue (ref)
                if u55 then
                    return;
                end;

                local Attribute = PrimaryPart:GetAttribute("fill");

                if Attribute == nil then
                    if u70 then
                        return u63();
                    end;

                    return;
                end;

                if Attribute <= 0 then
                    return u63();
                end;

                u70 = true;
                NumberValue.Value = Attribute;
            end;

            u59 = PrimaryPart:GetAttributeChangedSignal("fill"):Connect(v71);
            v71();
        end;

        if u69:GetAttribute("Ready") then
            u72();
        else
            u61 = u69:GetAttributeChangedSignal("Ready"):Connect(function() -- Line: 706
                -- upvalues: u69 (copy), u72 (ref)
                if u69:GetAttribute("Ready") then
                    u72();
                end;
            end);
        end;

        u62 = u69.AncestryChanged:Connect(function() -- Line: 711
            -- upvalues: u69 (copy), u63 (ref)
            if not u69.Parent then
                u63();
            end;
        end);
    end;

    local CosmicTriggered = Character:FindFirstChild("CosmicTriggered");

    if CosmicTriggered and CosmicTriggered:IsA("Accessory") then
        u73(CosmicTriggered);
    else
        u60 = Character.ChildAdded:Connect(function(p74) -- Line: 720
            -- upvalues: u73 (ref)
            if p74.Name == "CosmicTriggered" and p74:IsA("Accessory") then
                u73(p74);
            end;
        end);
    end;
end;

if Character:GetAttribute("CanCosmic") == true then
    u75();
end;

Character:GetAttributeChangedSignal("CanCosmic"):Connect(function() -- Line: 732
    -- upvalues: Character (copy), u75 (copy)
    if Character:GetAttribute("CanCosmic") then
        u75();
    end;
end);

if LocalPlayer:GetAttribute("Loadedcosmic") then
    u49();
end;

local TweenService = game:GetService("TweenService");
local cdholder = Parent:WaitForChild("cdholder");
local template = cdholder:WaitForChild("template");
template.Parent = nil;
local Size = template.Size;
local Size2 = template.template.Size;
local UDim2_new_ret = UDim2.new(0, 0, 0, 0);
local TweenInfo_new_ret = TweenInfo.new(0.125, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.10416666666666667, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local Linear = Enum.EasingStyle.Linear;
local u76 = {};
local u77 = true;
local u78 = 0;
local u79 = {};

local function _() -- Line: 778
    return false;
end;

local function _(p80) -- Line: 782
    -- upvalues: u79 (copy)
    local v81 = u79[p80];

    return not v81 and 0 or v81.length - (tick() - v81.at);
end;

local function _(p82, p83) -- Line: 788
    -- upvalues: u76 (copy)
    for i, v in pairs(u76) do
        if i ~= p83 and v.on == p82 then
            return i;
        end;
    end;
end;

local function u89(p84, p85) -- Line: 796
    -- upvalues: u76 (copy), TweenService (copy), TweenInfo_new_ret (copy), cdholder (copy), Size (copy)
    local v86 = u76[p84];

    if not (v86 and v86.gui) then
        return;
    end;

    local v87 = v86.on and u76[v86.on];

    if not (v87 and v87.gui) then
        if v86.gui.Parent ~= cdholder then
            v86.gui.Parent = cdholder;
            v86.gui.Size = Size;
            v86.gui.AnchorPoint = Vector2.new(0, 0);
            v86.gui.Position = UDim2.new(0, 0, 0, 0);
        end;

        return;
    end;

    local v88 = not v87.dead and UDim2.new(0.5, 0, 0, -4) or UDim2.new(0.5, 0, 1, 0);
    v86.gui.Size = UDim2.new(1, 0, 1, 0);

    if v86.gui.Parent ~= v87.gui then
        v86.gui.Parent = v87.gui;
        v86.gui.AnchorPoint = Vector2.new(0.5, 1);

        if not p85 then
            v86.gui.Position = v88;

            return;
        end;

        local AbsolutePosition = v86.gui.AbsolutePosition;
        local AbsolutePosition2 = v87.gui.AbsolutePosition;
        v86.gui.Position = UDim2.new(0, AbsolutePosition.X - AbsolutePosition2.X + v86.gui.AbsoluteSize.X / 2, 0, AbsolutePosition.Y - AbsolutePosition2.Y + v86.gui.AbsoluteSize.Y);
    end;

    v86.gui.AnchorPoint = Vector2.new(0.5, 1);

    if p85 then
        TweenService:Create(v86.gui, TweenInfo_new_ret, {
            Position = v88
        }):Play();

        return;
    end;

    v86.gui.Position = v88;
end;

local function u99(p90) -- Line: 836
    -- upvalues: u76 (copy), u79 (copy)
    local v91 = u76[p90];

    if not v91 then
        return;
    end;

    if true then
        v91.on = nil;

        return;
    end;

    if v91.on and u76[v91.on] then
        return;
    end;

    local v92 = 0;

    for i, v in pairs(u76) do
        if i ~= p90 and not v.on then
            v92 = v92 + 1;
        end;
    end;

    if v92 < 2 then
        v91.on = nil;

        return;
    end;

    local v93 = nil;

    for i, v in pairs(u76) do
        if i ~= p90 and not v.on then
            local v94 = i;
            local v95 = nil;

            for i2, v2 in pairs(u76) do
                if i2 ~= p90 and v2.on == v94 then
                    v95 = i2;
                    break;
                end;
            end;

            if not v95 then
                if v93 then
                    local v96 = u79[v94];
                    local v97 = not v96 and 0 or v96.length - (tick() - v96.at);
                    local v98 = u79[v93];

                    if (not v98 and 0 or v98.length - (tick() - v98.at)) < v97 then
                        v93 = v94;
                    end;
                else
                    v93 = v94;
                end;
            end;
        end;
    end;

    v91.on = v93;
end;

local function _(p100) -- Line: 873
    -- upvalues: u76 (copy), u89 (copy)
    for i in pairs(u76) do
        u89(i, i ~= p100);
    end;
end;

local function u104(u101, p102) -- Line: 879
    -- upvalues: u76 (copy), TweenService (copy), TweenInfo_new_ret (copy), UDim2_new_ret (copy), TweenInfo_new_ret3 (copy), u89 (copy)
    local u103 = u76[u101];

    if not u103 then
        return;
    end;

    u103.gen = u103.gen + 1;
    local gui = u103.gui;

    if not (gui and gui.Parent) then
        u76[u101] = nil;

        return;
    end;

    if p102 then
        u76[u101] = nil;
        gui:Destroy();

        return;
    end;

    u103.dead = true;
    local gen = u103.gen;
    TweenService:Create(u103.inner, TweenInfo_new_ret, {
        Size = UDim2_new_ret
    }):Play();
    TweenService:Create(u103.icon, TweenInfo_new_ret, {
        ImageTransparency = 1
    }):Play();
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Flash";
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromScale(0.5, 0.5);
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame2.BackgroundTransparency = 0.7;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = u103.inner.ZIndex + 2;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = Frame2;
    Frame2.Parent = gui;
    TweenService:Create(Frame2, TweenInfo_new_ret3, {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1.3, 1.3)
    }):Play();
    game:GetService("Debris"):AddItem(Frame2, TweenInfo_new_ret3.Time);
    task.delay(TweenInfo_new_ret3.Time, function() -- Line: 918
        -- upvalues: u76 (ref), u101 (copy), u103 (copy), gen (copy), gui (copy)
        if u76[u101] == u103 and u103.gen == gen then
            u76[u101] = nil;
            gui:Destroy();
        end;
    end);

    for i in pairs(u76) do
        u89(i, i ~= nil);
    end;
end;

local function u116(u105, p106, p107, p108) -- Line: 928
    -- upvalues: u77 (ref), u76 (copy), u78 (ref), template (copy), Size (copy), UDim2_new_ret (copy), cdholder (copy), TweenService (copy), TweenInfo_new_ret2 (copy), Size2 (copy), Linear (copy), u104 (copy), u99 (copy), UserInputService (copy), u89 (copy)
    if not u77 then
        return;
    end;

    local v109 = false;

    for _, v in pairs(u76) do
        if not v.dead then
            v109 = true;
            break;
        end;
    end;

    if not v109 then
        for i, v in pairs(u76) do
            if v.gui then
                v.gui:Destroy();
            end;

            u76[i] = nil;
        end;

        u78 = 0;
    end;

    local u110 = u76[u105];

    if not u110 then
        local v111 = template:Clone();
        v111.Name = u105;
        local template2 = v111.template;
        template2.AnchorPoint = Vector2.new(0.5, 0.5);
        template2.Position = UDim2.new(0.5, 0, 0.5, 0);
        template2.Overlay.ScaleType = Enum.ScaleType.Fit;
        template2.Overlay.ImageTransparency = 1;
        template2.BackgroundTransparency = 0.35;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(1, 0);
        UICorner.Parent = template2;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Color = Color3.new(0, 0, 0);
        UIStroke.Thickness = 1.5;
        UIStroke.Transparency = 0.15;
        UIStroke.Parent = template2;
        local u112 = {};

        for i, v in ipairs({ 0, 0.5 }) do
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "Sweep";
            Frame2.BackgroundTransparency = 1;
            Frame2.ClipsDescendants = true;
            Frame2.Position = UDim2.new(v, 0, 0, 0);
            Frame2.Size = UDim2.new(0.5, 0, 1, 0);
            Frame2.ZIndex = template2.ZIndex + 1;
            Frame2.Parent = template2;
            local Frame3 = Instance.new("Frame");
            Frame3.BackgroundColor3 = Color3.fromRGB(255, 78, 78);
            Frame3.BackgroundTransparency = 0.45;
            Frame3.BorderSizePixel = 0;
            Frame3.Position = UDim2.new(-v * 2, 0, 0, 0);
            Frame3.Size = UDim2.new(2, 0, 1, 0);
            Frame3.ZIndex = Frame2.ZIndex;
            Frame3.Parent = Frame2;
            UICorner:Clone().Parent = Frame3;
            local UIGradient = Instance.new("UIGradient");
            UIGradient.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.5, 0),
                NumberSequenceKeypoint.new(0.501, 1),
                NumberSequenceKeypoint.new(1, 1)
            });
            UIGradient.Parent = Frame3;
            u112[i] = UIGradient;
        end;

        local NumberValue = Instance.new("NumberValue");
        NumberValue.Name = "Progress";
        NumberValue.Parent = template2;
        NumberValue.Changed:Connect(function(p113) -- Line: 1011
            -- upvalues: u112 (copy)
            local v114 = 360 * (1 - p113);
            u112[1].Rotation = v114 <= 180 and 0 or v114 + 180;
            u112[2].Rotation = v114 <= 180 and v114 + 180 or 0;
        end);
        u112[1].Rotation = 0;
        u112[2].Rotation = 180;
        v111.Size = Size;
        template2.Size = UDim2_new_ret;
        v111.Visible = true;
        v111.Parent = cdholder;
        u78 = u78 - 1;
        v111.LayoutOrder = u78;
        u110 = {
            gen = 0,
            gui = v111,
            inner = template2,
            progress = NumberValue,
            icon = template2.Overlay
        };
        u76[u105] = u110;
    end;

    u110.dead = nil;
    u110.gen = u110.gen + 1;
    local gen = u110.gen;
    local progress = u110.progress;
    u110.icon.Image = p107;

    if p107 == "rbxassetid://87178905810098" or p107 == "rbxassetid://125582764649064" then
        u110.icon.Size = UDim2.new(0.8, 0, 0.8, 0);

        if p107 == "rbxassetid://125582764649064" then
            u110.icon.Size = UDim2.new(1, 0, 1, 0);
        end;
    end;

    TweenService:Create(u110.inner, TweenInfo_new_ret2, {
        Size = Size2
    }):Play();
    TweenService:Create(u110.icon, TweenInfo_new_ret2, {
        ImageTransparency = 0
    }):Play();
    progress.Value = p108 or 1;
    TweenService:Create(progress, TweenInfo.new(p106, Linear), {
        Value = 0
    }):Play();
    task.delay(p106, function() -- Line: 1052
        -- upvalues: u76 (ref), u105 (copy), u110 (ref), gen (copy), u104 (ref)
        local v115 = u76[u105];

        if v115 == u110 and v115.gen == gen then
            u104(u105);
        end;
    end);
    u99(u105);

    if UserInputService.TouchEnabled then
        return;
    end;

    for i in pairs(u76) do
        u89(i, i ~= u105);
    end;
end;

for _, v in pairs({ {
        name = "JustLeftDashed",
        slot = "side",
        icon = "rbxassetid://74122482952379",
        cd = "CustomSideDashCooldown",
        def = 2
    }, {
        name = "JustRightDashed",
        slot = "side",
        icon = "rbxassetid://119019688468035",
        cd = "CustomSideDashCooldown",
        def = 2
    }, {
        name = "JustForwardDashed",
        slot = "forward",
        icon = "rbxassetid://108442507536948",
        cd = "CustomForwardDashCooldown",
        def = 5
    }, {
        name = "JustBackDashed",
        slot = "forward",
        icon = "rbxassetid://93960280784897",
        cd = "CustomForwardDashCooldown",
        def = 5
    }, {
        name = "JustEvasived",
        slot = "evasive",
        icon = "rbxassetid://87178905810098",
        def = 30.05
    } }) do
    Character:GetAttributeChangedSignal(v.name):Connect(function() -- Line: 1068
        -- upvalues: v (copy), Character (copy), u79 (copy), u104 (copy), u116 (copy)
        if v.name:find("Dashed") and Character:GetAttribute(v.name) == 0 then
            u79[v.slot] = nil;
            u104(v.slot);

            return;
        end;

        local def = v.def;
        local v117;

        if v.cd then
            v117 = Character:GetAttribute(v.cd);

            if type(v117) ~= "number" then
                v117 = def;
            end;
        else
            v117 = def;
        end;

        if Character:GetAttribute("Character") == "Tech" and Character:FindFirstChild("Mech") then
            return;
        end;

        local v118 = v.slot == "side" and (Character:GetAttribute("AfterimageDash") or 0) > 0 and 0 or v117;
        u79[v.slot] = {
            at = tick(),
            length = v118,
            icon = v.icon
        };
        u116(v.slot, v118, v.icon);

        if v.name == "JustEvasived" then
            local Attribute = Character:GetAttribute("CustomForwardDashCooldown");
            local v119 = type(Attribute) ~= "number" and 5 or Attribute;
            u79.back = {
                icon = "rbxassetid://93960280784897",
                at = tick(),
                length = v119
            };
            u79.forward = {
                icon = "rbxassetid://108442507536948",
                at = tick(),
                length = v119
            };
            u116("back", v119, "rbxassetid://93960280784897");
            u116("forward", v119, "rbxassetid://108442507536948");
        end;
    end);
end;

local function u122(p120) -- Line: 1111
    -- upvalues: u77 (ref), u76 (copy), TweenService (copy), TweenInfo_new_ret (copy), UDim2_new_ret (copy), u78 (ref), u79 (copy), u116 (copy)
    u77 = not p120;

    if not p120 then
        for i, v in pairs(u79) do
            local v121 = v.length - (tick() - v.at);

            if v121 > 0 then
                u116(i, v121, v.icon, v121 / v.length);
            end;
        end;

        return;
    end;

    for i, v in pairs(u76) do
        v.gen = v.gen + 1;

        if v.gui then
            local gui = v.gui;
            TweenService:Create(v.inner, TweenInfo_new_ret, {
                Size = UDim2_new_ret
            }):Play();
            TweenService:Create(v.icon, TweenInfo_new_ret, {
                ImageTransparency = 1
            }):Play();
            task.delay(0.125, function() -- Line: 1122
                -- upvalues: gui (copy)
                if gui then
                    gui:Destroy();
                end;
            end);
        end;

        u76[i] = nil;
    end;

    u78 = 0;
end;

LocalPlayer:GetAttributeChangedSignal("S_CDINDICATOR"):Connect(function() -- Line: 1143
    -- upvalues: u122 (copy), LocalPlayer (copy)
    u122(LocalPlayer:GetAttribute("S_CDINDICATOR") == true);
end);
u122(LocalPlayer:GetAttribute("S_CDINDICATOR") == true);