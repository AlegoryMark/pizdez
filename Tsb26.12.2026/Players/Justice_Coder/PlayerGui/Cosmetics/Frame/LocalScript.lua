-- LocalScript: LocalScript
-- Path: Players/Justice_Coder/PlayerGui/Cosmetics/Frame/LocalScript

-- Decompiled with Potassium's decompiler.

local LocalPlayer = game.Players.LocalPlayer;
local Info = require(game.ReplicatedStorage.Info);
local AccessoriesSF = script.Parent.AccessoriesSF;
local script_Parent = script.Parent;
local AurasSF = script.Parent.AurasSF;
local Frame = AccessoriesSF.Frame;
local Frame2 = script_Parent.TitlesSF.Frame;
Frame2.Parent = script;
Frame.Parent = script;
LocalPlayer:WaitForChild("LoadedData");
wait();
LocalPlayer:WaitForChild("GamepassesLoaded", 5);

if not LocalPlayer:GetAttribute("AllowedTitles") then
    local v1 = tick();

    repeat
        task.wait();
    until tick() - v1 > 5 or LocalPlayer:GetAttribute("AllowedTitles");
end;

local CosmeticProducts = Info.CosmeticProducts;

function shared.cosgui() -- Line: 22
    -- upvalues: script_Parent (copy), Info (copy)
    local Parent = script_Parent.Parent;

    if not Parent.Enabled then
        Info.hideGUI(script.Parent, true);
        shared.virtualcursor(script.Parent.Parent);
    end;

    Parent.Enabled = not Parent.Enabled;
end;

local table_clone_ret = table.clone(Info.Cosmetics);

for i, v in pairs(table_clone_ret) do
    if v[1] == "Special Stuff" and not Info.Special[LocalPlayer.UserId] then
        table.remove(table_clone_ret, i);
        break;
    end;
end;

local CosmeticEdit = require(game.ReplicatedStorage.Resources:WaitForChild("CosmeticEdit"));

local function characterKills(u2) -- Line: 47
    -- upvalues: LocalPlayer (copy)
    if game:GetService("RunService"):IsStudio() then
        return (1 / 0);
    end;

    local u3 = 0;
    pcall(function() -- Line: 52
        -- upvalues: LocalPlayer (ref), u2 (copy), u3 (ref)
        local v4 = game:GetService("HttpService"):JSONDecode(LocalPlayer:GetAttribute("CharacterStats") or "{}")[u2];

        if v4 then
            v4 = v4.Kills;
        end;

        u3 = tonumber(v4) or 0;
    end);

    return u3;
end;

local function _(p5) -- Line: 137
    return p5[3] and (p5[3] ~= "" and p5[3] or "rbxassetid://16523852699") or "rbxassetid://16523852699";
end;

local u6 = {};
local u7 = nil;

local function u28(p8, p9, p10) -- Line: 58
    -- upvalues: LocalPlayer (copy)
    local v11 = "<font color=\"rgb(%s, %s, %s)\">%s</font>";
    local v12 = 255;
    local v13 = 101;
    local v14 = 101;
    local v15 = false;
    local v16;

    if p9[2] == 10000000000 then
        v16 = "<font color=\"rgb(255, 216, 19)\">ONLY YOURS</font>";
    elseif p9[2] == 100000000000 then
        v16 = "<font color=\"rgb(156, 182, 255)\">THE HUNT</font>";
    elseif p9[2] > 1000000 and not p9.Exclusive then
        v16 = "<font color=\"rgb(255, 216, 19)\">VIP ONLY</font>";
    elseif p9[2] == 1000000 then
        v16 = "<font color=\"rgb(169, 255, 176)\">GROUP ONLY</font>";
    else
        local v17 = LocalPlayer:GetAttribute("CosmeticGamepass") and p9[5];

        if not p10 then
            local v18 = LocalPlayer:GetAttribute("Cosmetics") or "[]";
            p10 = game:GetService("HttpService"):JSONDecode(v18);
        end;

        local v19 = rawget(p10, p9[1]);

        if p9.CharacterKills then
            v17 = false;
            v19 = true;
            local Character = p9.Character;
            local v20;

            if game:GetService("RunService"):IsStudio() then
                v20 = (1 / 0);
            else
                local u21 = 0;
                pcall(function() -- Line: 52
                    -- upvalues: LocalPlayer (ref), Character (copy), u21 (ref)
                    local v22 = game:GetService("HttpService"):JSONDecode(LocalPlayer:GetAttribute("CharacterStats") or "{}")[Character];

                    if v22 then
                        v22 = v22.Kills;
                    end;

                    u21 = tonumber(v22) or 0;
                end);
                v20 = u21;
            end;

            if p9.CharacterKills > v20 then
                v19 = rawget(p10, p9[1]) == true;
            end;
        end;

        if not p9.CharacterKills and (LocalPlayer:GetAttribute("TotalKillsFrb") or 0) >= p9[2] or (v17 or v19) then
            game:GetService("TweenService"):Create(p8.ImageLabel, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ImageColor3 = Color3.new(1, 1, 1)
            }):Play();
            v12 = 143;
            v13 = 204;
            v14 = 140;
        elseif not v17 then
            p8.ImageLabel.ImageColor3 = Color3.new(0, 0, 0);
            v15 = true;
        end;

        if p9.Exclusive then
            v12 = 255;
            v13 = 216;
            v14 = 19;
        end;

        v16 = string.format(v11, v12, v13, v14, "%s");
    end;

    if not v15 then
        local Character = LocalPlayer.Character;

        if Character and Character:GetAttribute("WC_" .. string.gsub(p9[1], " ", "")) then
            game:GetService("TweenService"):Create(p8.ImageLabel, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                ImageColor3 = Color3.new(1, 1, 1)
            }):Play();
        else
            game:GetService("TweenService"):Create(p8.ImageLabel, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                ImageColor3 = Color3.new(0.35, 0.35, 0.35)
            }):Play();
        end;
    end;

    if p9[3] then
        p8.ImageLabel.Image = p9[3];
    else
        p8.ImageLabel.Image = "rbxassetid://16523852699";
    end;

    if p9[2] <= 0 then
        p8.Info.Info.Text = string.format(v16, "FREE");
    else
        p8.Info.Info.Text = string.format(v16, p9.Exclusive and "EXCLUSIVE" or (p9.CharacterKills and "YOU EARNED THIS." or p9[2] .. " KILLS"));
    end;

    local EditBadge = p8:FindFirstChild("EditBadge", true);

    if EditBadge then
        EditBadge.Visible = not v15;
    end;

    if p9.Character then
        local v23;

        if LocalPlayer:GetAttribute("Character") == p9.Character then
            v23 = true;
            local Character = p9.Character;
            local v24;

            if game:GetService("RunService"):IsStudio() then
                v24 = (1 / 0);
            else
                local u25 = 0;
                pcall(function() -- Line: 52
                    -- upvalues: LocalPlayer (ref), Character (copy), u25 (ref)
                    local v26 = game:GetService("HttpService"):JSONDecode(LocalPlayer:GetAttribute("CharacterStats") or "{}")[Character];

                    if v26 then
                        v26 = v26.Kills;
                    end;

                    u25 = tonumber(v26) or 0;
                end);
                v24 = u25;
            end;

            if (p9.CharacterKills or 0) > v24 then
                if type(p10) == "table" then
                    v23 = rawget(p10, p9[1]) == true;
                else
                    v23 = false;
                end;
            end;
        else
            v23 = false;
        end;

        p8.Visible = v23;
    end;

    if p9.Exclusive then
        local v27;

        if type(p10) == "table" then
            v27 = rawget(p10, p9[1]) == true;
        else
            v27 = false;
        end;

        p8.Visible = v27;
    end;
end;

for _, v in pairs(table_clone_ret) do
    local u29 = Frame:Clone();
    table.insert(u6, { u29, v });

    if v.Edit or CosmeticEdit.awakenAccessory(v) then
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "EditBadge";
        Frame3.BackgroundColor3 = Color3.new(0, 0, 0);
        Frame3.BackgroundTransparency = 0.35;
        Frame3.BorderSizePixel = 0;
        Frame3.Position = UDim2.new(0, 3, 0, 3);
        Frame3.Size = UDim2.new(0.24, 0, 0.24, 0);
        Frame3.SizeConstraint = Enum.SizeConstraint.RelativeXX;
        Frame3.ZIndex = 6;
        Frame3.Visible = false;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(1, 0);
        UICorner.Parent = Frame3;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = "rbxassetid://101708694952341";
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
        ImageLabel.Size = UDim2.new(0.62, 0, 0.62, 0);
        ImageLabel.ZIndex = 7;
        ImageLabel.Parent = Frame3;
        Frame3.Parent = u29:FindFirstChild("ImageLabel") or u29;
    end;

    u28(u29, v);
    u29.Info.Text = string.format("<font size=\"30\">%s</font>", v.Display or v[1]);

    if v.Character then
        u29.LayoutOrder = -1;
    end;

    u29.ImageButton.MouseButton1Click:Connect(function() -- Line: 174
        -- upvalues: u29 (copy), u7 (ref), v (copy), LocalPlayer (copy)
        if u29:GetAttribute("EditHeld") then
            u29:SetAttribute("EditHeld", nil);

            return;
        end;

        local EditBadge = u29:FindFirstChild("EditBadge", true);
        local Attribute = u29:GetAttribute("EditPress");

        if EditBadge and (EditBadge.Visible and (u7 and typeof(Attribute) == "Vector2")) then
            local AbsolutePosition = EditBadge.AbsolutePosition;
            local AbsoluteSize = EditBadge.AbsoluteSize;

            if Attribute.X >= AbsolutePosition.X - 4 and (Attribute.X <= AbsolutePosition.X + AbsoluteSize.X + 4 and (Attribute.Y >= AbsolutePosition.Y - 4 and Attribute.Y <= AbsolutePosition.Y + AbsoluteSize.Y + 4)) then
                u7(v);

                return;
            end;
        end;

        local Character = LocalPlayer.Character;
        local v30 = Character and Character:FindFirstChild("Communicate");

        if v30 then
            shared.sfx({
                SoundId = "rbxassetid://6895079853",
                Volume = 0.5,
                Parent = workspace
            }):Play();
            v30:FireServer({
                Goal = "Wear Cosmetic",
                cosmetic = v[1]
            });
        end;
    end);

    if v.Edit or CosmeticEdit.awakenAccessory(v) then
        u29.ImageButton.InputBegan:Connect(function(p31) -- Line: 207
            -- upvalues: u29 (copy)
            if p31.UserInputType == Enum.UserInputType.MouseButton1 or p31.UserInputType == Enum.UserInputType.Touch then
                u29:SetAttribute("EditPress", Vector2.new(p31.Position.X, p31.Position.Y));
            end;
        end);
        local u32 = 0;
        u29.ImageButton.MouseButton1Down:Connect(function() -- Line: 213
            -- upvalues: u29 (copy), u32 (ref), u7 (ref), v (copy)
            u29:SetAttribute("EditHeld", nil);
            u32 = u32 + 1;
            local u33 = u32;
            local Parent = u29.Parent;
            local u34 = Parent and Parent:IsA("ScrollingFrame") and Parent.CanvasPosition;
            task.delay(0.45, function() -- Line: 219
                -- upvalues: u29 (ref), u34 (copy), Parent (copy), u32 (ref), u33 (copy), u7 (ref), v (ref)
                local EditBadge = u29:FindFirstChild("EditBadge", true);

                if u32 == u33 and (not (u34 and (Parent.CanvasPosition - u34).Magnitude > 4) and (EditBadge and (EditBadge.Visible and u7))) then
                    u29:SetAttribute("EditHeld", true);
                    u7(v);
                end;
            end);
        end);
        u29.ImageButton.InputChanged:Connect(function(p35) -- Line: 228
            -- upvalues: u29 (copy), u32 (ref)
            local Attribute = u29:GetAttribute("EditPress");

            if p35.UserInputType == Enum.UserInputType.Touch and (typeof(Attribute) == "Vector2" and (Vector2.new(p35.Position.X, p35.Position.Y) - Attribute).Magnitude > 12) then
                u32 = u32 + 1;
            end;
        end);
        u29.ImageButton.MouseButton1Up:Connect(function() -- Line: 234
            -- upvalues: u32 (ref)
            u32 = u32 + 1;
        end);
        u29.ImageButton.MouseLeave:Connect(function() -- Line: 237
            -- upvalues: u32 (ref)
            u32 = u32 + 1;
        end);
    end;

    local v36;

    if v[4] == "cosmetic" then
        v36 = AccessoriesSF or AurasSF;
    else
        v36 = AurasSF;
    end;

    u29.Parent = v36;
end;

local UserInputService = game:GetService("UserInputService");
local Parent = script_Parent.Parent;
local Font_new_ret = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold);
local Color3_fromRGB_ret = Color3.fromRGB(160, 160, 160);
local Color3_new_ret = Color3.new(0, 0, 0);
local Color3_new_ret2 = Color3.new(1, 1, 1);
local u37 = nil;
local u38 = nil;
local u39 = nil;
local u40 = nil;
local u41 = nil;
local u42 = nil;
local u43 = nil;
local u44 = nil;
local u45 = nil;
local u46 = {};
local u47 = {};
local u48 = {};
local u49 = {};
local u50 = {};
local u51 = nil;
local u52 = nil;
local u53 = nil;
local u54 = nil;
local u55 = nil;
local u56 = false;
local u57 = false;
local Color3_new_ret3 = Color3.new(1, 1, 1);
local u58 = 1;
local u59 = 0;
local GuiService = game:GetService("GuiService");
local u60 = nil;
local u61 = {};
local u62 = false;
local u63 = false;
local Vector2_zero = Vector2.zero;
local Vector2_zero2 = Vector2.zero;
local ContextActionService = game:GetService("ContextActionService");
local u64 = nil;
local u65 = nil;
local u66 = nil;
local u67 = nil;
local u68 = {};

local function sound(p69) -- Line: 268
    shared.sfx({
        Volume = 0.5,
        SoundId = p69,
        Parent = workspace
    }):Play();
end;

local function click() -- Line: 276
    -- upvalues: u59 (ref)
    u59 = os.clock();
    shared.sfx({
        SoundId = "rbxassetid://6895079853",
        Volume = 0.5,
        Parent = workspace
    }):Play();
end;

local function blip() -- Line: 281
    -- upvalues: u59 (ref)
    if os.clock() - u59 >= 0.06 then
        u59 = os.clock();
        shared.sfx({
            SoundId = "rbxassetid://7198717057",
            Volume = 0.5,
            Parent = workspace
        }):Play();
    end;
end;

local function pressed(p70) -- Line: 288
    return p70.UserInputType == Enum.UserInputType.MouseButton1 and true or p70.UserInputType == Enum.UserInputType.Touch;
end;

local function point(p71) -- Line: 292
    return Vector2.new(p71.Position.X, p71.Position.Y);
end;

local function touching() -- Line: 296
    -- upvalues: UserInputService (copy)
    return UserInputService.PreferredInput == Enum.PreferredInput.Touch;
end;

local function gamepad() -- Line: 300
    -- upvalues: UserInputService (copy)
    return UserInputService.PreferredInput == Enum.PreferredInput.Gamepad;
end;

local function block(p72, p73, p74, p75, p76) -- Line: 304
    local Frame3 = Instance.new("Frame");
    Frame3.BorderSizePixel = 0;
    Frame3.BackgroundColor3 = p75;
    Frame3.BackgroundTransparency = p76;
    Frame3.Size = p73;
    Frame3.Position = p74;
    Frame3.Parent = p72;

    return Frame3;
end;

local function text(p77, p78, p79, p80) -- Line: 315
    -- upvalues: Font_new_ret (copy), Color3_new_ret2 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextColor3 = Color3_new_ret2;
    TextLabel.TextStrokeTransparency = 0;
    TextLabel.TextSize = p80;
    TextLabel.Text = p78;
    TextLabel.Size = p79;
    TextLabel.Parent = p77;

    return TextLabel;
end;

local function bar(p81, p82, p83, p84) -- Line: 328
    -- upvalues: Font_new_ret (copy), Color3_new_ret2 (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.BackgroundColor3 = Color3.new(0, 0, 0);
    TextButton.BackgroundTransparency = 0.35;
    TextButton.BorderSizePixel = 0;
    TextButton.FontFace = Font_new_ret;
    TextButton.TextColor3 = Color3_new_ret2;
    TextButton.TextStrokeTransparency = 0;
    TextButton.TextSize = 15;
    TextButton.Text = p82;
    TextButton.Size = p83;
    TextButton.Position = p84;
    TextButton.Parent = p81;

    return TextButton;
end;

local function worn() -- Line: 344
    -- upvalues: LocalPlayer (copy), u51 (ref)
    local Character = LocalPlayer.Character;
    local v85 = {};

    if u51 and Character then
        for _, child in ipairs(Character:GetChildren()) do
            if child.Name == u51[1] and (child:IsA("Model") or child:IsA("BasePart") and child:GetAttribute("Cosmetic")) then
                table.insert(v85, child);
            end;
        end;
    end;

    return v85;
end;

local function preview() -- Line: 357
    -- upvalues: LocalPlayer (copy), u51 (ref), CosmeticEdit (copy), u52 (ref), worn (copy)
    local v86 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild(u51.Edit.Limb or "Head");
    local v87 = CosmeticEdit.clamp(u51, u52.move, u52.turn, u52.color, u52.options, u52.paint);

    for _, v in ipairs((worn())) do
        CosmeticEdit.apply(v, v86, u51, v87);
    end;
end;

local function commit() -- Line: 365
    -- upvalues: LocalPlayer (copy), u51 (ref), u52 (ref)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("Communicate");
    end;

    if Character and u51 then
        Character:FireServer({
            Goal = "Cosmetic Edit",
            cosmetic = u51[1],
            Move = u52.move,
            Turn = u52.turn,
            Color = u52.color,
            Options = u52.options,
            Paint = u52.paint
        });
    end;
end;

local function component(p88, p89) -- Line: 381
    return p89 == 1 and p88.X or (p89 == 2 and p88.Y or p88.Z);
end;

local function withComponent(p90, p91, p92) -- Line: 385
    return Vector3.new(p91 == 1 and p92 and p92 or p90.X, p91 == 2 and p92 and p92 or p90.Y, p91 == 3 and p92 and p92 or p90.Z);
end;

local function refresh(p93) -- Line: 389
    -- upvalues: u52 (ref)
    local min = p93.min;
    local axis = p93.axis;
    local v94 = axis == 1 and min.X or (axis == 2 and min.Y or min.Z);
    local max = p93.max;
    local axis2 = p93.axis;
    local v95 = (axis2 == 1 and max.X or (axis2 == 2 and max.Y or max.Z)) - v94;
    local v96 = u52[p93.key];
    local axis3 = p93.axis;
    local v97 = axis3 == 1 and v96.X or (axis3 == 2 and v96.Y or v96.Z);
    local v98 = v95 > 0 and (math.clamp((v97 - v94) / v95, 0, 1) or 0.5) or 0.5;
    local v99 = v95 > 0 and math.clamp(-v94 / v95, 0, 1) or 0.5;
    p93.knob.Position = UDim2.new(v98, 0, 0.5, 0);
    p93.mark.Position = UDim2.new(v99, -1, 0.5, -6);
    p93.fill.Position = UDim2.new(math.min(v98, v99), 0, 0, 0);
    p93.fill.Size = UDim2.new(math.abs(v98 - v99), 0, 1, 0);

    if p93.key == "move" then
        p93.value.Text = string.format("%+.2f", v97);

        return;
    end;

    p93.value.Text = string.format("%+d°", (math.floor(v97 + 0.5)));
end;

local function slider(p100, u101, u102) -- Line: 406
    -- upvalues: Font_new_ret (copy), Color3_new_ret2 (copy), u52 (ref), refresh (copy), preview (copy), u59 (ref), u51 (ref), u53 (ref), u56 (ref), u57 (ref), u55 (ref), u48 (copy)
    local Frame3 = Instance.new("Frame");
    Frame3.BackgroundTransparency = 1;
    Frame3.Size = UDim2.new(1, 0, 0, 32);
    Frame3.Position = UDim2.new(0, 0, 0, (u102 - 1) * 32);
    Frame3.Parent = p100;
    local v103 = ({ "X", "Y", "Z" })[u102];
    local UDim2_new_ret = UDim2.new(0, 14, 1, 0);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextColor3 = Color3_new_ret2;
    TextLabel.TextStrokeTransparency = 0;
    TextLabel.TextSize = 16;
    TextLabel.Text = v103;
    TextLabel.Size = UDim2_new_ret;
    TextLabel.Parent = Frame3;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    local TextButton = Instance.new("TextButton");
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.Text = "";
    TextButton.Position = UDim2.new(0, 14, 0, 0);
    TextButton.Size = UDim2.new(1, -66, 1, 0);
    TextButton.Parent = Frame3;
    local UDim2_new_ret2 = UDim2.new(1, -16, 0, 4);
    local UDim2_new_ret3 = UDim2.new(0, 8, 0.5, -2);
    local Frame4 = Instance.new("Frame");
    Frame4.BorderSizePixel = 0;
    Frame4.BackgroundColor3 = Color3_new_ret2;
    Frame4.BackgroundTransparency = 0.8;
    Frame4.Size = UDim2_new_ret2;
    Frame4.Position = UDim2_new_ret3;
    Frame4.Parent = TextButton;
    local UDim2_new_ret4 = UDim2.new(0, 2, 0, 12);
    local UDim2_new_ret5 = UDim2.new(0.5, -1, 0.5, -6);
    local Frame5 = Instance.new("Frame");
    Frame5.BorderSizePixel = 0;
    Frame5.BackgroundColor3 = Color3_new_ret2;
    Frame5.BackgroundTransparency = 0.4;
    Frame5.Size = UDim2_new_ret4;
    Frame5.Position = UDim2_new_ret5;
    Frame5.Parent = Frame4;
    local UDim2_new_ret6 = UDim2.new(0, 0, 1, 0);
    local UDim2_new_ret7 = UDim2.new(0.5, 0, 0, 0);
    local Frame6 = Instance.new("Frame");
    Frame6.BorderSizePixel = 0;
    Frame6.BackgroundColor3 = Color3_new_ret2;
    Frame6.BackgroundTransparency = 0;
    Frame6.Size = UDim2_new_ret6;
    Frame6.Position = UDim2_new_ret7;
    Frame6.Parent = Frame4;
    local UDim2_new_ret8 = UDim2.new(0, 6, 0, 18);
    local UDim2_new_ret9 = UDim2.new(0.5, 0, 0.5, 0);
    local Frame7 = Instance.new("Frame");
    Frame7.BorderSizePixel = 0;
    Frame7.BackgroundColor3 = Color3_new_ret2;
    Frame7.BackgroundTransparency = 0;
    Frame7.Size = UDim2_new_ret8;
    Frame7.Position = UDim2_new_ret9;
    Frame7.Parent = Frame4;
    Frame7.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame7.ZIndex = 2;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3.new(0, 0, 0);
    UIStroke.Thickness = 1;
    UIStroke.Parent = Frame7;
    local UDim2_new_ret10 = UDim2.new(0, 48, 1, 0);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = Font_new_ret;
    TextLabel2.TextColor3 = Color3_new_ret2;
    TextLabel2.TextStrokeTransparency = 0;
    TextLabel2.TextSize = 15;
    TextLabel2.Text = "";
    TextLabel2.Size = UDim2_new_ret10;
    TextLabel2.Parent = Frame3;
    TextLabel2.AnchorPoint = Vector2.new(1, 0);
    TextLabel2.Position = UDim2.new(1, 0, 0, 0);
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
    local u104 = {
        min = Vector3.new(0, 0, 0),
        max = Vector3.new(0, 0, 0),
        key = u101,
        axis = u102,
        frame = Frame3,
        hit = TextButton,
        knob = Frame7,
        mark = Frame5,
        fill = Frame6,
        value = TextLabel2
    };

    function u104.set(p105) -- Line: 436
        -- upvalues: u104 (copy), u102 (copy), Frame4 (copy), u52 (ref), u101 (copy), refresh (ref), preview (ref), u59 (ref)
        local min = u104.min;
        local v106 = u102;
        local v107 = v106 == 1 and min.X or (v106 == 2 and min.Y or min.Z);
        local max = u104.max;
        local v108 = u102;
        local v109 = v108 == 1 and max.X or (v108 == 2 and max.Y or max.Z);
        local v110 = (p105 - Frame4.AbsolutePosition.X) / math.max(Frame4.AbsoluteSize.X, 1);
        local v111 = v107 + math.clamp(v110, 0, 1) * (v109 - v107);
        local v112 = math.abs(v111) < (v109 - v107) * 0.025 and 0 or v111;
        local v113 = u52[u101];
        local v114 = u102;

        if v112 ~= (v114 == 1 and v113.X or (v114 == 2 and v113.Y or v113.Z)) then
            local v115 = u52[u101];
            local v116 = u102;
            u52[u101] = Vector3.new(v116 == 1 and v112 and v112 or v115.X, v116 == 2 and v112 and v112 or v115.Y, v116 == 3 and v112 and v112 or v115.Z);
            refresh(u104);
            preview();

            if os.clock() - u59 >= 0.06 then
                u59 = os.clock();
                shared.sfx({
                    SoundId = "rbxassetid://7198717057",
                    Volume = 0.5,
                    Parent = workspace
                }):Play();
            end;
        end;
    end;

    function u104.nudge(p117) -- Line: 450
        -- upvalues: u104 (copy), u102 (copy), u52 (ref), u101 (copy), refresh (ref), preview (ref), u59 (ref)
        local min = u104.min;
        local v118 = u102;
        local v119 = v118 == 1 and min.X or (v118 == 2 and min.Y or min.Z);
        local max = u104.max;
        local v120 = u102;
        local v121 = v120 == 1 and max.X or (v120 == 2 and max.Y or max.Z);
        local v122 = u52[u101];
        local v123 = u102;
        local math_clamp_ret = math.clamp((v123 == 1 and v122.X or (v123 == 2 and v122.Y or v122.Z)) + p117 * (v121 - v119), v119, v121);
        local v124 = u52[u101];
        local v125 = u102;

        if math_clamp_ret == (v125 == 1 and v124.X or (v125 == 2 and v124.Y or v124.Z)) then
            return false;
        end;

        local v126 = u52[u101];
        local v127 = u102;
        u52[u101] = Vector3.new(v127 == 1 and math_clamp_ret and math_clamp_ret or v126.X, v127 == 2 and math_clamp_ret and math_clamp_ret or v126.Y, v127 == 3 and math_clamp_ret and math_clamp_ret or v126.Z);
        refresh(u104);
        preview();

        if os.clock() - u59 >= 0.06 then
            u59 = os.clock();
            shared.sfx({
                SoundId = "rbxassetid://7198717057",
                Volume = 0.5,
                Parent = workspace
            }):Play();
        end;

        return true;
    end;

    TextButton.NextSelectionLeft = TextButton;
    TextButton.NextSelectionRight = TextButton;
    TextButton.InputBegan:Connect(function(p128) -- Line: 464
        -- upvalues: u51 (ref), u53 (ref), u56 (ref), u57 (ref), u59 (ref), u55 (ref), u104 (copy)
        if u51 and ((p128.UserInputType == Enum.UserInputType.MouseButton1 or p128.UserInputType == Enum.UserInputType.Touch) and not (u53 or (u56 or u57))) then
            u59 = os.clock();
            shared.sfx({
                SoundId = "rbxassetid://6895079853",
                Volume = 0.5,
                Parent = workspace
            }):Play();
            u55 = p128;
            u53 = u104;
            u104.set(p128.Position.X);
        end;
    end);
    table.insert(u48, u104);
end;

local function showColor(p129) -- Line: 475
    -- upvalues: u42 (ref), Color3_new_ret3 (ref), u58 (ref), u41 (ref), u43 (ref), Color3_new_ret2 (copy)
    local TextButton = u42:FindFirstChild("TextButton");

    if not p129 then
        Color3_new_ret3 = Color3.new(1, 1, 1);
        u58 = 1;
        u41.Cursor.Position = UDim2.new(0.5, 0, 0.5, 0);

        if TextButton then
            TextButton.Position = UDim2.new(0, 0, 0, 0);
        end;

        u43.BackgroundColor3 = Color3_new_ret2;

        return;
    end;

    local math_max_ret = math.max(p129.R, p129.G, p129.B);
    local v130 = math_max_ret > 0 and Color3.new(p129.R / math_max_ret, p129.G / math_max_ret, p129.B / math_max_ret) or Color3.new(1, 1, 1);
    local v131, v132 = v130:ToHSV();
    local v133 = 3.141592653589793 - v131 * 3.141592653589793 * 2;
    Color3_new_ret3 = v130;
    u58 = math_max_ret;
    u41.Cursor.Position = UDim2.new(0.5 + math.cos(v133) * v132 * 0.5, 0, 0.5 + math.sin(v133) * v132 * 0.5, 0);

    if TextButton then
        TextButton.Position = UDim2.new(0, 0, 1 - math_max_ret, 0);
    end;

    u43.BackgroundColor3 = p129;
end;

local function slotDef(p134) -- Line: 498
    -- upvalues: u51 (ref)
    for _, v in ipairs(u51.Edit.Paint or {}) do
        if v[1] == p134 then
            return v;
        end;
    end;

    return nil;
end;

local function slotLocked(p135) -- Line: 507
    -- upvalues: slotDef (copy), u52 (ref)
    local v136 = slotDef(p135);
    local v137;

    if v136 == nil or v136.Follow == nil then
        v137 = false;
    else
        v137 = u52.options["Split:" .. p135] ~= true;
    end;

    return v137;
end;

local function slotColor(p138) -- Line: 512
    -- upvalues: slotDef (copy), Color3_new_ret2 (copy), u52 (ref)
    local v139 = slotDef(p138);

    if not v139 then
        return Color3_new_ret2;
    end;

    local v140 = slotDef(p138);
    local v141;

    if v140 == nil or v140.Follow == nil then
        v141 = false;
    else
        v141 = u52.options["Split:" .. p138] ~= true;
    end;

    if v141 and slotDef(v139.Follow) then
        return u52.paint[v139.Follow] or slotDef(v139.Follow)[3];
    end;

    return u52.paint[p138] or v139[3];
end;

local function refreshSlots() -- Line: 523
    -- upvalues: u50 (copy), u52 (ref), slotDef (copy), slotColor (copy), Color3_new_ret2 (copy), Color3_fromRGB_ret (copy)
    for _, v in ipairs(u50) do
        local v142 = v.slot == u52.slot;
        local slot = v.slot;
        local v143 = slotDef(slot);
        local v144;

        if v143 == nil or v143.Follow == nil then
            v144 = false;
        else
            v144 = u52.options["Split:" .. slot] ~= true;
        end;

        v.swatch.BackgroundColor3 = slotColor(v.slot);
        v.swatch.BackgroundTransparency = v144 and 0.6 or 0;
        v.name.TextColor3 = v142 and Color3_new_ret2 or Color3_fromRGB_ret;
        v.name.TextTransparency = v144 and 0.55 or 0;
        v.edge.Thickness = v142 and 2 or 1;
        v.edge.Transparency = (v142 and 0 or 0.5) + (v144 and 0.3 or 0);
    end;
end;

local function keepSlotOpen() -- Line: 536
    -- upvalues: u52 (ref), slotDef (copy), u51 (ref), showColor (copy), slotColor (copy), refreshSlots (copy)
    if u52.slot then
        local slot = u52.slot;
        local v145 = slotDef(slot);
        local v146;

        if v145 == nil or v145.Follow == nil then
            v146 = false;
        else
            v146 = u52.options["Split:" .. slot] ~= true;
        end;

        if v146 then
            for _, v in ipairs(u51.Edit.Paint or {}) do
                local v147 = v[1];
                local v148 = slotDef(v147);
                local v149;

                if v148 == nil or v148.Follow == nil then
                    v149 = false;
                else
                    v149 = u52.options["Split:" .. v147] ~= true;
                end;

                if not v149 then
                    u52.slot = v[1];
                    break;
                end;
            end;

            showColor((slotColor(u52.slot)));
        end;
    end;

    refreshSlots();
end;

local function painted() -- Line: 549
    -- upvalues: worn (copy), CosmeticEdit (copy)
    for _, v in ipairs((worn())) do
        if #CosmeticEdit.templates(v) > 0 then
            for _, descendant in ipairs(v:GetDescendants()) do
                if descendant:IsA("SurfaceAppearance") and descendant:GetAttribute("EditPaint") then
                    return true;
                end;
            end;

            return false;
        end;
    end;

    return true;
end;

local function pickColor() -- Line: 563
    -- upvalues: Color3_new_ret3 (ref), u58 (ref), u52 (ref), refreshSlots (copy), u43 (ref), u60 (ref), preview (copy), u59 (ref)
    local Color3_new_ret4 = Color3.new(Color3_new_ret3.R * u58, Color3_new_ret3.G * u58, Color3_new_ret3.B * u58);

    if u52.slot then
        u52.paint[u52.slot] = Color3_new_ret4;
        refreshSlots();
    else
        u52.color = Color3_new_ret4;
    end;

    u43.BackgroundColor3 = Color3_new_ret4;
    u60.BackgroundColor3 = Color3_new_ret4;
    preview();

    if os.clock() - u59 >= 0.06 then
        u59 = os.clock();
        shared.sfx({
            SoundId = "rbxassetid://7198717057",
            Volume = 0.5,
            Parent = workspace
        }):Play();
    end;
end;

local function slotRow(u150, p151, p152, p153) -- Line: 577
    -- upvalues: u47 (copy), Color3_new_ret2 (copy), Font_new_ret (copy), u50 (copy), u51 (ref), u52 (ref), slotDef (copy), u59 (ref), refreshSlots (copy), showColor (copy), slotColor (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.Text = "";
    TextButton.Size = UDim2.new(0, 68, 0, 26);
    TextButton.Position = UDim2.new(0, 162, 0, (96 - p152 * 30) / 2 + (p151 - 1) * 30);
    TextButton.Parent = u47.color;
    local UDim2_new_ret = UDim2.new(0, 14, 0, 14);
    local UDim2_new_ret2 = UDim2.new(0, 0, 0.5, -7);
    local Frame3 = Instance.new("Frame");
    Frame3.BorderSizePixel = 0;
    Frame3.BackgroundColor3 = Color3_new_ret2;
    Frame3.BackgroundTransparency = 0;
    Frame3.Size = UDim2_new_ret;
    Frame3.Position = UDim2_new_ret2;
    Frame3.Parent = TextButton;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_new_ret2;
    UIStroke.Parent = Frame3;
    local string_upper_ret = string.upper(p153 or u150);
    local UDim2_new_ret3 = UDim2.new(1, -20, 1, 0);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextColor3 = Color3_new_ret2;
    TextLabel.TextStrokeTransparency = 0;
    TextLabel.TextSize = 15;
    TextLabel.Text = string_upper_ret;
    TextLabel.Size = UDim2_new_ret3;
    TextLabel.Parent = TextButton;
    TextLabel.Position = UDim2.new(0, 20, 0, 0);
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextScaled = true;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = 15;
    UITextSizeConstraint.Parent = TextLabel;
    table.insert(u50, {
        slot = u150,
        button = TextButton,
        swatch = Frame3,
        edge = UIStroke,
        name = TextLabel
    });
    TextButton.MouseButton1Click:Connect(function() -- Line: 597
        -- upvalues: u51 (ref), u52 (ref), u150 (copy), slotDef (ref), u59 (ref), refreshSlots (ref), showColor (ref), slotColor (ref)
        if u51 and u52.slot ~= u150 then
            local v154 = u150;
            local v155 = slotDef(v154);
            local v156;

            if v155 == nil or v155.Follow == nil then
                v156 = false;
            else
                v156 = u52.options["Split:" .. v154] ~= true;
            end;

            if not v156 then
                u59 = os.clock();
                shared.sfx({
                    SoundId = "rbxassetid://6895079853",
                    Volume = 0.5,
                    Parent = workspace
                }):Play();
                u52.slot = u150;
                refreshSlots();
                showColor((slotColor(u150)));
            end;
        end;
    end);
end;

local function pickWheel(p157) -- Line: 608
    -- upvalues: u41 (ref), Color3_new_ret3 (ref), pickColor (copy)
    local AbsoluteSize = u41.AbsoluteSize;
    local math_max_ret = math.max(AbsoluteSize.X / 2, 1);
    local v158 = p157 - (u41.AbsolutePosition + AbsoluteSize / 2);

    if math_max_ret < v158.Magnitude then
        v158 = v158.Unit * math_max_ret;
    end;

    u41.Cursor.Position = UDim2.new(0.5 + v158.X / math.max(AbsoluteSize.X, 1), 0, 0.5 + v158.Y / math.max(AbsoluteSize.Y, 1), 0);
    local v159 = (3.141592653589793 - math.atan2(v158.Y, v158.X)) / 6.283185307179586;
    Color3_new_ret3 = Color3.fromHSV(math.clamp(v159, 0, 1), math.clamp(v158.Magnitude / math_max_ret, 0, 1), 1);
    pickColor();
end;

local function pickValue(p160) -- Line: 621
    -- upvalues: u42 (ref), u58 (ref), pickColor (copy)
    local v161 = (p160.Y - u42.AbsolutePosition.Y) / math.max(u42.AbsoluteSize.Y, 1);
    local math_clamp_ret = math.clamp(v161, 0, 1);
    local TextButton = u42:FindFirstChild("TextButton");

    if TextButton then
        TextButton.Position = UDim2.new(0, 0, math_clamp_ret, 0);
    end;

    u58 = 1 - math_clamp_ret;
    pickColor();
end;

local function setPage(p162) -- Line: 631
    -- upvalues: u54 (ref), u47 (copy), u46 (copy), Color3_new_ret2 (copy), Color3_new_ret (copy)
    u54 = p162;

    for i, v in pairs(u47) do
        v.Visible = i == p162;
    end;

    for i, v in pairs(u46) do
        local v163 = i == p162;
        v.BackgroundColor3 = v163 and Color3_new_ret2 or Color3_new_ret;
        v.BackgroundTransparency = v163 and 0.05 or 0.35;
        v.TextColor3 = v163 and Color3_new_ret or Color3_new_ret2;
        v.TextStrokeTransparency = v163 and 1 or 0;
    end;
end;

local function optionLocked(p164) -- Line: 645
    -- upvalues: u52 (ref)
    local v165;

    if p164 == "Mirror" then
        v165 = u52.options.Pair == true;
    else
        v165 = false;
    end;

    return v165;
end;

local function refreshOptions() -- Line: 649
    -- upvalues: u49 (copy), u52 (ref), u51 (ref), CosmeticEdit (copy), LocalPlayer (copy)
    for _, v in ipairs(u49) do
        local v166;

        if v.kind == "Mirror" then
            v166 = u52.options.Pair == true;
        else
            v166 = false;
        end;

        local v167 = u52.options[v.kind] == true;

        if v.kind == "AwakenOnly" then
            if u51 == nil then
                v167 = false;
            else
                v167 = CosmeticEdit.awakenOnly(LocalPlayer:GetAttribute("AwakenCosmetics"), u51, LocalPlayer:GetAttribute("Character"));
            end;
        end;

        v.box.BackgroundTransparency = v167 == v.invert and 1 or 0;
        v.name.TextTransparency = v166 and 0.55 or 0;
        v.name.TextStrokeTransparency = v166 and 0.6 or 0;
        v.edge.Transparency = v166 and 0.6 or 0;
    end;
end;

LocalPlayer:GetAttributeChangedSignal("AwakenCosmetics"):Connect(function() -- Line: 662
    -- upvalues: u51 (ref), refreshOptions (copy)
    if u51 then
        refreshOptions();
    end;
end);

local function optionRow(p168, p169) -- Line: 668
    -- upvalues: u45 (ref), Color3_new_ret2 (copy), Font_new_ret (copy), u51 (ref), u52 (ref), u59 (ref), LocalPlayer (copy), refreshOptions (copy), u47 (copy), keepSlotOpen (copy), preview (copy), commit (copy), u49 (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.Text = "";
    TextButton.Size = UDim2.new(1, 0, 0, 26);
    TextButton.Position = UDim2.new(0, 0, 0, 6 + (p169 - 1) * 26);
    TextButton.Parent = u45;
    local UDim2_new_ret = UDim2.new(0, 14, 0, 14);
    local UDim2_new_ret2 = UDim2.new(0, 10, 0.5, -7);
    local Frame3 = Instance.new("Frame");
    Frame3.BorderSizePixel = 0;
    Frame3.BackgroundColor3 = Color3_new_ret2;
    Frame3.BackgroundTransparency = 1;
    Frame3.Size = UDim2_new_ret;
    Frame3.Position = UDim2_new_ret2;
    Frame3.Parent = TextButton;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_new_ret2;
    UIStroke.Thickness = 1;
    UIStroke.Parent = Frame3;
    local string_upper_ret = string.upper(p168[1]);
    local UDim2_new_ret3 = UDim2.new(1, -38, 1, 0);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextColor3 = Color3_new_ret2;
    TextLabel.TextStrokeTransparency = 0;
    TextLabel.TextSize = 15;
    TextLabel.Text = string_upper_ret;
    TextLabel.Size = UDim2_new_ret3;
    TextLabel.Parent = TextButton;
    TextLabel.Position = UDim2.new(0, 32, 0, 0);
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    local u170 = {
        kind = p168[2],
        invert = p168.Invert == true,
        button = TextButton,
        box = Frame3,
        edge = UIStroke,
        name = TextLabel
    };
    TextButton.MouseButton1Click:Connect(function() -- Line: 686
        -- upvalues: u51 (ref), u170 (copy), u52 (ref), u59 (ref), LocalPlayer (ref), refreshOptions (ref), u47 (ref), keepSlotOpen (ref), preview (ref), commit (ref)
        if u51 then
            local v171;

            if u170.kind == "Mirror" then
                v171 = u52.options.Pair == true;
            else
                v171 = false;
            end;

            if not v171 then
                u59 = os.clock();
                shared.sfx({
                    SoundId = "rbxassetid://6895079853",
                    Volume = 0.5,
                    Parent = workspace
                }):Play();

                if u170.kind == "AwakenOnly" then
                    local Character = LocalPlayer.Character;

                    if Character then
                        Character = Character:FindFirstChild("Communicate");
                    end;

                    if Character then
                        Character:FireServer({
                            Goal = "Awaken Cosmetic",
                            cosmetic = u51[1]
                        });
                    end;

                    return;
                end;

                u52.options[u170.kind] = not u52.options[u170.kind] or nil;
                refreshOptions();

                if u47.color then
                    keepSlotOpen();
                end;

                preview();
                commit();
            end;
        end;
    end);
    table.insert(u49, u170);
end;

local function layoutTabs(p172) -- Line: 710
    -- upvalues: u68 (ref), UserInputService (copy), u46 (copy), u66 (ref), u67 (ref)
    u68 = p172;
    local v173 = #p172;
    local v174 = UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and v173 > 1 and 24 or 0;
    local v175 = (250 - v174 * 2 - (v173 - 1) * 4) / v173;

    for _, v in pairs(u46) do
        v.Visible = false;
    end;

    for i, v in ipairs(p172) do
        local v176 = u46[v];
        v176.Visible = true;
        v176.Size = UDim2.new(0, v175, 0, 20);
        v176.Position = UDim2.new(0, v174 + (i - 1) * (v175 + 4), 0, 0);
    end;

    u66.Visible = v174 > 0;
    u67.Visible = v174 > 0;

    if v174 > 0 then
        u66.Image = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonL1);
        u67.Image = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonR1);
    end;
end;

local function firstControl() -- Line: 732
    -- upvalues: u48 (copy), u54 (ref), u41 (ref), u46 (copy)
    for _, v in ipairs(u48) do
        if v.key == u54 and v.frame.Visible then
            return v.hit;
        end;
    end;

    return u54 == "color" and u41 or u46[u54];
end;

local function refreshHint() -- Line: 741
    -- upvalues: u64 (ref), GuiService (copy), u51 (ref), UserInputService (copy), u62 (ref), u41 (ref), u42 (ref), u48 (copy), Font_new_ret (copy), Color3_new_ret2 (copy)
    if not u64 then
        return;
    end;

    for _, child in ipairs(u64:GetChildren()) do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;

    local v177 = nil;
    local SelectedObject = GuiService.SelectedObject;

    if u51 and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
        if u62 then
            v177 = {
                { Enum.KeyCode.Thumbstick1, "COLOR", "L STICK" },
                { Enum.KeyCode.Thumbstick2, "BRIGHTNESS", "R STICK" },
                { Enum.KeyCode.ButtonA, "DONE", "A" }
            };
        else
            if SelectedObject and (SelectedObject == u41 or SelectedObject == u42) then
                v177 = {
                    { Enum.KeyCode.ButtonA, "EDIT COLOR", "A" }
                };
            else
                for _, v in ipairs(u48) do
                    if v.hit == SelectedObject then
                        v177 = {
                            { Enum.KeyCode.Thumbstick1, "SLIDE", "L STICK" },
                            { Enum.KeyCode.DPadRight, "STEP", "D-PAD" }
                        };
                    end;
                end;
            end;

            v177 = v177 or {};
            table.insert(v177, { Enum.KeyCode.Thumbstick2, "ROTATE", "R STICK" });
        end;
    end;

    u64.Visible = v177 ~= nil;

    for i, v in ipairs(v177 or {}) do
        local Frame3 = Instance.new("Frame");
        Frame3.BackgroundTransparency = 1;
        Frame3.AutomaticSize = Enum.AutomaticSize.X;
        Frame3.Size = UDim2.new(0, 0, 1, 0);
        Frame3.LayoutOrder = i;
        local ImageForKeyCode = UserInputService:GetImageForKeyCode(v[1]);
        local v178;

        if ImageForKeyCode and ImageForKeyCode ~= "" then
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Image = ImageForKeyCode;
            ImageLabel.Size = UDim2.new(0, 18, 0, 18);
            ImageLabel.Position = UDim2.new(0, 0, 0.5, -9);
            ImageLabel.Parent = Frame3;
            v178 = 22;
        else
            v178 = 0;
        end;

        local v179 = v178 > 0 and v[2] or v[3] .. "  " .. v[2];
        local UDim2_new_ret = UDim2.new(0, 0, 1, 0);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = Font_new_ret;
        TextLabel.TextColor3 = Color3_new_ret2;
        TextLabel.TextStrokeTransparency = 0;
        TextLabel.TextSize = 14;
        TextLabel.Text = v179;
        TextLabel.Size = UDim2_new_ret;
        TextLabel.Parent = Frame3;
        TextLabel.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel.Position = UDim2.new(0, v178, 0, 0);
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        Frame3.Parent = u64;
    end;
end;

local function setPick(p180) -- Line: 795
    -- upvalues: u62 (ref), GuiService (copy), u41 (ref), u42 (ref), u65 (ref), ContextActionService (copy), commit (copy), refreshHint (copy)
    if u62 == p180 then
        return;
    end;

    u62 = p180;
    GuiService.GuiNavigationEnabled = not p180;
    local SelectedObject = GuiService.SelectedObject;

    for _, v in ipairs({ u41, u42 }) do
        v:SetAttribute("SelectionActive", p180 and v == SelectedObject and true or nil);
    end;

    u41.Cursor.Size = p180 and UDim2.new(0, 12, 0, 12) or UDim2.new(0, 7, 0, 7);
    u65.Scale = 1.08;
    game:GetService("TweenService"):Create(u65, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
    shared.sfx({
        SoundId = "rbxassetid://15675032796",
        Volume = 0.5,
        Parent = workspace
    }):Play();

    if p180 then
        ContextActionService:BindActionAtPriority("CosmeticColorPick", function() -- Line: 810
            return Enum.ContextActionResult.Sink;
        end, false, Enum.ContextActionPriority.High.Value + 50, Enum.KeyCode.Thumbstick1, Enum.KeyCode.Thumbstick2, Enum.KeyCode.ButtonA);
    else
        ContextActionService:UnbindAction("CosmeticColorPick");
        commit();
    end;

    refreshHint();
end;

local function u181() -- Line: 820
    -- upvalues: u48 (copy), u54 (ref), u41 (ref), u46 (copy)
    for _, v in ipairs(u48) do
        if v.key == u54 and v.frame.Visible then
            return v.hit;
        end;
    end;

    return u54 == "color" and u41 or u46[u54];
end;

local function u185() -- Line: 829
    -- upvalues: u64 (ref), GuiService (copy), u51 (ref), UserInputService (copy), u62 (ref), u41 (ref), u42 (ref), u48 (copy), Font_new_ret (copy), Color3_new_ret2 (copy)
    if not u64 then
        return;
    end;

    for _, child in ipairs(u64:GetChildren()) do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;

    local v182 = nil;
    local SelectedObject = GuiService.SelectedObject;

    if u51 and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
        if u62 then
            v182 = {
                { Enum.KeyCode.Thumbstick1, "COLOR", "L STICK" },
                { Enum.KeyCode.Thumbstick2, "BRIGHTNESS", "R STICK" },
                { Enum.KeyCode.ButtonA, "DONE", "A" }
            };
        else
            if SelectedObject and (SelectedObject == u41 or SelectedObject == u42) then
                v182 = {
                    { Enum.KeyCode.ButtonA, "EDIT COLOR", "A" }
                };
            else
                for _, v in ipairs(u48) do
                    if v.hit == SelectedObject then
                        v182 = {
                            { Enum.KeyCode.Thumbstick1, "SLIDE", "L STICK" },
                            { Enum.KeyCode.DPadRight, "STEP", "D-PAD" }
                        };
                    end;
                end;
            end;

            v182 = v182 or {};
            table.insert(v182, { Enum.KeyCode.Thumbstick2, "ROTATE", "R STICK" });
        end;
    end;

    u64.Visible = v182 ~= nil;

    for i, v in ipairs(v182 or {}) do
        local Frame3 = Instance.new("Frame");
        Frame3.BackgroundTransparency = 1;
        Frame3.AutomaticSize = Enum.AutomaticSize.X;
        Frame3.Size = UDim2.new(0, 0, 1, 0);
        Frame3.LayoutOrder = i;
        local ImageForKeyCode = UserInputService:GetImageForKeyCode(v[1]);
        local v183;

        if ImageForKeyCode and ImageForKeyCode ~= "" then
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Image = ImageForKeyCode;
            ImageLabel.Size = UDim2.new(0, 18, 0, 18);
            ImageLabel.Position = UDim2.new(0, 0, 0.5, -9);
            ImageLabel.Parent = Frame3;
            v183 = 22;
        else
            v183 = 0;
        end;

        local v184 = v183 > 0 and v[2] or v[3] .. "  " .. v[2];
        local UDim2_new_ret = UDim2.new(0, 0, 1, 0);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = Font_new_ret;
        TextLabel.TextColor3 = Color3_new_ret2;
        TextLabel.TextStrokeTransparency = 0;
        TextLabel.TextSize = 14;
        TextLabel.Text = v184;
        TextLabel.Size = UDim2_new_ret;
        TextLabel.Parent = Frame3;
        TextLabel.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel.Position = UDim2.new(0, v183, 0, 0);
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        Frame3.Parent = u64;
    end;
end;

local function u187(p186) -- Line: 883
    -- upvalues: u62 (ref), GuiService (copy), u41 (ref), u42 (ref), u65 (ref), ContextActionService (copy), commit (copy), u185 (copy)
    if u62 == p186 then
        return;
    end;

    u62 = p186;
    GuiService.GuiNavigationEnabled = not p186;
    local SelectedObject = GuiService.SelectedObject;

    for _, v in ipairs({ u41, u42 }) do
        v:SetAttribute("SelectionActive", p186 and v == SelectedObject and true or nil);
    end;

    u41.Cursor.Size = p186 and UDim2.new(0, 12, 0, 12) or UDim2.new(0, 7, 0, 7);
    u65.Scale = 1.08;
    game:GetService("TweenService"):Create(u65, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
    shared.sfx({
        SoundId = "rbxassetid://15675032796",
        Volume = 0.5,
        Parent = workspace
    }):Play();

    if p186 then
        ContextActionService:BindActionAtPriority("CosmeticColorPick", function() -- Line: 898
            return Enum.ContextActionResult.Sink;
        end, false, Enum.ContextActionPriority.High.Value + 50, Enum.KeyCode.Thumbstick1, Enum.KeyCode.Thumbstick2, Enum.KeyCode.ButtonA);
    else
        ContextActionService:UnbindAction("CosmeticColorPick");
        commit();
    end;

    u185();
end;

local function close() -- Line: 908
    -- upvalues: u51 (ref), u187 (copy), u63 (ref), commit (copy), LocalPlayer (copy), u53 (ref), u56 (ref), u57 (ref), u55 (ref), u60 (ref), u37 (ref), script_Parent (copy), u61 (copy), u185 (copy), UserInputService (copy), u6 (copy), GuiService (copy)
    if not u51 then
        return;
    end;

    local v188 = u51;
    u187(false);

    if u63 then
        u63 = false;
        commit();
    end;

    u51 = nil;
    LocalPlayer:SetAttribute("CosmeticEditing", nil);
    u53 = nil;
    u56 = false;
    u57 = false;
    u55 = nil;
    u60.Visible = false;
    u37.Visible = false;
    script_Parent.Visible = true;

    for _, v in ipairs(u61) do
        if v.Parent then
            v.Enabled = true;
        end;
    end;

    table.clear(u61);
    u185();

    if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
        for _, v in ipairs(u6) do
            if v[2] == v188 then
                GuiService.SelectedObject = v[1]:FindFirstChild("ImageButton");
            end;
        end;
    end;
end;

local function build() -- Line: 940
    -- upvalues: u37 (ref), Parent (copy), u38 (ref), u60 (ref), Color3_new_ret2 (copy), Font_new_ret (copy), u51 (ref), u54 (ref), setPage (copy), u46 (copy), u66 (ref), u67 (ref), u39 (ref), u40 (ref), u47 (copy), slider (copy), LocalPlayer (copy), u41 (ref), u65 (ref), u42 (ref), u43 (ref), u53 (ref), u56 (ref), u57 (ref), u59 (ref), u55 (ref), pickWheel (copy), point (copy), u52 (ref), painted (copy), commit (copy), pickValue (copy), u44 (ref), u45 (ref), refreshSlots (copy), showColor (copy), slotColor (copy), Color3_new_ret3 (ref), u58 (ref), u48 (copy), refresh (copy), preview (copy), close (copy), u64 (ref)
    if u37 then
        return;
    end;

    u37 = Instance.new("TextButton");
    u37.Name = "CosmeticEditor";
    u37.AutoButtonColor = false;
    u37.Text = "";
    u37.BackgroundTransparency = 1;
    u37.AnchorPoint = Vector2.new(0, 0.5);
    u37.Size = UDim2.new(0, 250, 0, 196);
    u37.Visible = false;
    u37.Selectable = false;
    u37.Parent = Parent;
    u38 = Instance.new("UIScale");
    u38.Parent = u37;
    local UDim2_new_ret = UDim2.new(0, 52, 0, 52);
    local UDim2_new_ret2 = UDim2.new(0, -62, 0, 86);
    local Frame3 = Instance.new("Frame");
    Frame3.BorderSizePixel = 0;
    Frame3.BackgroundColor3 = Color3_new_ret2;
    Frame3.BackgroundTransparency = 0;
    Frame3.Size = UDim2_new_ret;
    Frame3.Position = UDim2_new_ret2;
    Frame3.Parent = u37;
    u60 = Frame3;
    u60.Visible = false;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_new_ret2;
    UIStroke.Thickness = 2;
    UIStroke.Parent = u60;

    for _, v in ipairs({ "move", "turn", "color" }) do
        local v189 = ({
            move = "MOVE",
            turn = "ROTATE",
            color = "COLOR"
        })[v];
        local UDim2_new_ret3 = UDim2.new(0, 80, 0, 20);
        local UDim2_new_ret4 = UDim2.new();
        local TextButton = Instance.new("TextButton");
        TextButton.BackgroundColor3 = Color3.new(0, 0, 0);
        TextButton.BackgroundTransparency = 0.35;
        TextButton.BorderSizePixel = 0;
        TextButton.FontFace = Font_new_ret;
        TextButton.TextColor3 = Color3_new_ret2;
        TextButton.TextStrokeTransparency = 0;
        TextButton.TextSize = 15;
        TextButton.Text = v189;
        TextButton.Size = UDim2_new_ret3;
        TextButton.Position = UDim2_new_ret4;
        TextButton.Parent = u37;
        TextButton.MouseButton1Click:Connect(function() -- Line: 965
            -- upvalues: u51 (ref), u54 (ref), v (copy), setPage (ref)
            if u51 and u54 ~= v then
                shared.sfx({
                    SoundId = "rbxassetid://15675032796",
                    Volume = 0.5,
                    Parent = workspace
                }):Play();
                setPage(v);
            end;
        end);
        u46[v] = TextButton;
    end;

    u66 = Instance.new("ImageLabel");
    u66.BackgroundTransparency = 1;
    u66.Size = UDim2.new(0, 20, 0, 20);
    u66.Visible = false;
    u66.Parent = u37;
    u67 = u66:Clone();
    u67.Position = UDim2.new(0, 230, 0, 0);
    u67.Parent = u37;
    local UDim2_new_ret3 = UDim2.new(1, 0, 0, 146);
    local UDim2_new_ret4 = UDim2.new(0, 0, 0, 24);
    local Color3_new_ret4 = Color3.new(0, 0, 0);
    local Frame4 = Instance.new("Frame");
    Frame4.BorderSizePixel = 0;
    Frame4.BackgroundColor3 = Color3_new_ret4;
    Frame4.BackgroundTransparency = 0.35;
    Frame4.Size = UDim2_new_ret3;
    Frame4.Position = UDim2_new_ret4;
    Frame4.Parent = u37;
    u39 = Instance.new("ImageLabel");
    u39.BackgroundTransparency = 1;
    u39.Size = UDim2.new(0, 24, 0, 24);
    u39.Position = UDim2.new(0, 10, 0, 8);
    u39.ScaleType = Enum.ScaleType.Fit;
    u39.Parent = Frame4;
    local UDim2_new_ret5 = UDim2.new(1, -50, 0, 24);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextColor3 = Color3_new_ret2;
    TextLabel.TextStrokeTransparency = 0;
    TextLabel.TextSize = 18;
    TextLabel.Text = "";
    TextLabel.Size = UDim2_new_ret5;
    TextLabel.Parent = Frame4;
    u40 = TextLabel;
    u40.Position = UDim2.new(0, 40, 0, 8);
    u40.TextXAlignment = Enum.TextXAlignment.Left;
    u40.TextTruncate = Enum.TextTruncate.AtEnd;
    local UDim2_new_ret6 = UDim2.new(1, -20, 0, 96);
    local UDim2_new_ret7 = UDim2.new(0, 10, 0, 40);
    local Frame5 = Instance.new("Frame");
    Frame5.BorderSizePixel = 0;
    Frame5.BackgroundColor3 = Color3_new_ret2;
    Frame5.BackgroundTransparency = 1;
    Frame5.Size = UDim2_new_ret6;
    Frame5.Position = UDim2_new_ret7;
    Frame5.Parent = Frame4;

    for _, v in ipairs({ "move", "turn" }) do
        local UDim2_new_ret8 = UDim2.new(1, 0, 1, 0);
        local UDim2_new_ret9 = UDim2.new();
        local Frame6 = Instance.new("Frame");
        Frame6.BorderSizePixel = 0;
        Frame6.BackgroundColor3 = Color3_new_ret2;
        Frame6.BackgroundTransparency = 1;
        Frame6.Size = UDim2_new_ret8;
        Frame6.Position = UDim2_new_ret9;
        Frame6.Parent = Frame5;
        Frame6.Visible = false;
        u47[v] = Frame6;
        slider(Frame6, v, 1);
        slider(Frame6, v, 2);
        slider(Frame6, v, 3);
    end;

    local v190 = game.StarterGui:FindFirstChild("Emotes") and game.StarterGui.Emotes:FindFirstChild("ColorFrame", true);

    if not v190 and LocalPlayer.PlayerGui:FindFirstChild("Emotes") then
        v190 = LocalPlayer.PlayerGui.Emotes:FindFirstChild("ColorFrame", true);
    end;

    if v190 and (v190:FindFirstChild("Wheel") and v190:FindFirstChild("Slider")) then
        local UDim2_new_ret8 = UDim2.new(1, 0, 1, 0);
        local UDim2_new_ret9 = UDim2.new();
        local Frame6 = Instance.new("Frame");
        Frame6.BorderSizePixel = 0;
        Frame6.BackgroundColor3 = Color3_new_ret2;
        Frame6.BackgroundTransparency = 1;
        Frame6.Size = UDim2_new_ret8;
        Frame6.Position = UDim2_new_ret9;
        Frame6.Parent = Frame5;
        Frame6.Visible = false;
        u47.color = Frame6;
        u41 = v190.Wheel:Clone();
        u41.AnchorPoint = Vector2.new(0, 0);
        u41.Position = UDim2.new(0, 26, 0, 0);
        u41.Size = UDim2.new(0, 96, 0, 96);
        u41.Cursor.AnchorPoint = Vector2.new(0.5, 0.5);
        u41.Cursor.Size = UDim2.new(0, 7, 0, 7);

        if not u41:FindFirstChildOfClass("UICorner") then
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(1, 0);
            UICorner.Parent = u41;
        end;

        u65 = Instance.new("UIScale");
        u65.Parent = u41;
        u41.Parent = Frame6;
        u42 = v190.Slider:Clone();
        u42.AnchorPoint = Vector2.new(0, 0);
        u42.Position = UDim2.new(0, 136, 0, 0);
        u42.Size = UDim2.new(0, 12, 0, 96);
        u42.Parent = Frame6;
        local UDim2_new_ret10 = UDim2.new(0, 36, 0, 36);
        local UDim2_new_ret11 = UDim2.new(0, 168, 0, 30);
        local Frame7 = Instance.new("Frame");
        Frame7.BorderSizePixel = 0;
        Frame7.BackgroundColor3 = Color3_new_ret2;
        Frame7.BackgroundTransparency = 0;
        Frame7.Size = UDim2_new_ret10;
        Frame7.Position = UDim2_new_ret11;
        Frame7.Parent = Frame6;
        u43 = Frame7;
        local UIStroke2 = Instance.new("UIStroke");
        UIStroke2.Color = Color3_new_ret2;
        UIStroke2.Transparency = 0.5;
        UIStroke2.Thickness = 1;
        UIStroke2.Parent = u43;
        u41.InputBegan:Connect(function(p191) -- Line: 1037
            -- upvalues: u51 (ref), u53 (ref), u56 (ref), u57 (ref), u59 (ref), u55 (ref), u60 (ref), pickWheel (ref), point (ref), u52 (ref), painted (ref), commit (ref)
            if u51 and ((p191.UserInputType == Enum.UserInputType.MouseButton1 or p191.UserInputType == Enum.UserInputType.Touch) and not (u53 or (u56 or u57))) then
                u59 = os.clock();
                shared.sfx({
                    SoundId = "rbxassetid://6895079853",
                    Volume = 0.5,
                    Parent = workspace
                }):Play();
                u55 = p191;
                u56 = true;
                u60.Visible = p191.UserInputType == Enum.UserInputType.Touch;
                pickWheel(point(p191));

                if u52.slot and not painted() then
                    commit();
                end;
            end;
        end);
        u42.InputBegan:Connect(function(p192) -- Line: 1049
            -- upvalues: u51 (ref), u53 (ref), u56 (ref), u57 (ref), u59 (ref), u55 (ref), u60 (ref), pickValue (ref), point (ref), u52 (ref), painted (ref), commit (ref)
            if u51 and ((p192.UserInputType == Enum.UserInputType.MouseButton1 or p192.UserInputType == Enum.UserInputType.Touch) and not (u53 or (u56 or u57))) then
                u59 = os.clock();
                shared.sfx({
                    SoundId = "rbxassetid://6895079853",
                    Volume = 0.5,
                    Parent = workspace
                }):Play();
                u55 = p192;
                u57 = true;
                u60.Visible = p192.UserInputType == Enum.UserInputType.Touch;
                pickValue(point(p192));

                if u52.slot and not painted() then
                    commit();
                end;
            end;
        end);
    else
        u46.color:Destroy();
        u46.color = nil;
    end;

    u44 = Instance.new("TextButton");
    u44.AutoButtonColor = false;
    u44.Text = "";
    u44.BackgroundTransparency = 1;
    u44.Position = UDim2.new(0, 250, 0, 0);
    u44.Size = UDim2.new(0, 124, 0, 170);
    u44.Visible = false;
    u44.Selectable = false;
    u44.Parent = u37;
    local UDim2_new_ret8 = UDim2.new(0, 120, 0, 20);
    local UDim2_new_ret9 = UDim2.new(0, 4, 0, 0);
    local TextButton = Instance.new("TextButton");
    TextButton.BackgroundColor3 = Color3.new(0, 0, 0);
    TextButton.BackgroundTransparency = 0.35;
    TextButton.BorderSizePixel = 0;
    TextButton.FontFace = Font_new_ret;
    TextButton.TextColor3 = Color3_new_ret2;
    TextButton.TextStrokeTransparency = 0;
    TextButton.TextSize = 15;
    TextButton.Text = "OPTIONS";
    TextButton.Size = UDim2_new_ret8;
    TextButton.Position = UDim2_new_ret9;
    TextButton.Parent = u44;
    TextButton.AutoButtonColor = false;
    TextButton.Selectable = false;
    local UDim2_new_ret10 = UDim2.new(0, 120, 0, 146);
    local UDim2_new_ret11 = UDim2.new(0, 4, 0, 24);
    local Color3_new_ret5 = Color3.new(0, 0, 0);
    local Frame6 = Instance.new("Frame");
    Frame6.BorderSizePixel = 0;
    Frame6.BackgroundColor3 = Color3_new_ret5;
    Frame6.BackgroundTransparency = 0.35;
    Frame6.Size = UDim2_new_ret10;
    Frame6.Position = UDim2_new_ret11;
    Frame6.Parent = u44;
    u45 = Frame6;
    local UDim2_new_ret12 = UDim2.new(0, 123, 0, 22);
    local UDim2_new_ret13 = UDim2.new(0, 0, 0, 174);
    local TextButton2 = Instance.new("TextButton");
    TextButton2.BackgroundColor3 = Color3.new(0, 0, 0);
    TextButton2.BackgroundTransparency = 0.35;
    TextButton2.BorderSizePixel = 0;
    TextButton2.FontFace = Font_new_ret;
    TextButton2.TextColor3 = Color3_new_ret2;
    TextButton2.TextStrokeTransparency = 0;
    TextButton2.TextSize = 15;
    TextButton2.Text = "RESET";
    TextButton2.Size = UDim2_new_ret12;
    TextButton2.Position = UDim2_new_ret13;
    TextButton2.Parent = u37;
    local UDim2_new_ret14 = UDim2.new(0, 123, 0, 22);
    local UDim2_new_ret15 = UDim2.new(0, 127, 0, 174);
    local TextButton3 = Instance.new("TextButton");
    TextButton3.BackgroundColor3 = Color3.new(0, 0, 0);
    TextButton3.BackgroundTransparency = 0.35;
    TextButton3.BorderSizePixel = 0;
    TextButton3.FontFace = Font_new_ret;
    TextButton3.TextColor3 = Color3_new_ret2;
    TextButton3.TextStrokeTransparency = 0;
    TextButton3.TextSize = 15;
    TextButton3.Text = "DONE";
    TextButton3.Size = UDim2_new_ret14;
    TextButton3.Position = UDim2_new_ret15;
    TextButton3.Parent = u37;
    TextButton2.MouseButton1Click:Connect(function() -- Line: 1082
        -- upvalues: u51 (ref), u59 (ref), u54 (ref), u52 (ref), refreshSlots (ref), showColor (ref), slotColor (ref), u42 (ref), Color3_new_ret3 (ref), u58 (ref), u41 (ref), u43 (ref), Color3_new_ret2 (ref), u48 (ref), refresh (ref), preview (ref), commit (ref)
        if not u51 then
            return;
        end;

        u59 = os.clock();
        shared.sfx({
            SoundId = "rbxassetid://6895079853",
            Volume = 0.5,
            Parent = workspace
        }):Play();

        if u54 == "color" and u52.slot then
            u52.paint[u52.slot] = nil;
            refreshSlots();
            showColor((slotColor(u52.slot)));
        elseif u54 == "color" then
            u52.color = nil;
            local TextButton4 = u42:FindFirstChild("TextButton");
            Color3_new_ret3 = Color3.new(1, 1, 1);
            u58 = 1;
            u41.Cursor.Position = UDim2.new(0.5, 0, 0.5, 0);

            if TextButton4 then
                TextButton4.Position = UDim2.new(0, 0, 0, 0);
            end;

            u43.BackgroundColor3 = Color3_new_ret2;
        else
            u52[u54] = Vector3.new(0, 0, 0);

            for _, v in ipairs(u48) do
                if v.key == u54 then
                    refresh(v);
                end;
            end;
        end;

        preview();
        commit();
    end);
    TextButton3.MouseButton1Click:Connect(function() -- Line: 1105
        -- upvalues: u59 (ref), close (ref)
        u59 = os.clock();
        shared.sfx({
            SoundId = "rbxassetid://6895079853",
            Volume = 0.5,
            Parent = workspace
        }):Play();
        close();
    end);
    u64 = Instance.new("Frame");
    u64.BackgroundColor3 = Color3.new(0, 0, 0);
    u64.BackgroundTransparency = 0.35;
    u64.BorderSizePixel = 0;
    u64.Position = UDim2.new(0, 0, 0, 200);
    u64.Size = UDim2.new(0, 250, 0, 24);
    u64.Visible = false;
    u64.Parent = u37;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.Padding = UDim.new(0, 12);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = u64;
end;

UserInputService.InputChanged:Connect(function(p193) -- Line: 1126
    -- upvalues: u51 (ref), u53 (ref), u56 (ref), u57 (ref), u55 (ref), pickWheel (copy), pickValue (copy)
    if not (u51 and (u53 or (u56 or u57))) then
        return;
    end;

    if p193.UserInputType == Enum.UserInputType.Touch then
        if p193 ~= u55 then
            return;
        end;
    elseif p193.UserInputType ~= Enum.UserInputType.MouseMovement then
        return;
    end;

    local Vector2_new_ret = Vector2.new(p193.Position.X, p193.Position.Y);

    if u53 then
        u53.set(Vector2_new_ret.X);

        return;
    end;

    if u56 then
        pickWheel(Vector2_new_ret);

        return;
    end;

    pickValue(Vector2_new_ret);
end);
UserInputService.InputEnded:Connect(function(p194) -- Line: 1147
    -- upvalues: u55 (ref), u51 (ref), u53 (ref), u56 (ref), u57 (ref), u60 (ref), u59 (ref), commit (copy)
    if not ((p194.UserInputType == Enum.UserInputType.MouseButton1 or p194.UserInputType == Enum.UserInputType.Touch) and (p194.UserInputType ~= Enum.UserInputType.Touch or p194 == u55)) then
        return;
    end;

    if u51 and (u53 or (u56 or u57)) then
        u53 = nil;
        u56 = false;
        u57 = false;
        u55 = nil;
        u60.Visible = false;
        u59 = os.clock();
        shared.sfx({
            SoundId = "rbxassetid://6895079853",
            Volume = 0.5,
            Parent = workspace
        }):Play();
        commit();
    end;
end);
UserInputService.InputBegan:Connect(function(p195) -- Line: 1159
    -- upvalues: u51 (ref), UserInputService (copy), GuiService (copy), u62 (ref), u41 (ref), u42 (ref), u187 (copy), u48 (copy), commit (copy), u68 (ref), u54 (ref), setPage (copy), u181 (copy)
    if not u51 or UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
        return;
    end;

    local SelectedObject = GuiService.SelectedObject;

    if p195.KeyCode == Enum.KeyCode.ButtonA and (u62 or SelectedObject and (SelectedObject == u41 or SelectedObject == u42)) then
        u187(not u62);

        return;
    end;

    if p195.KeyCode == Enum.KeyCode.DPadLeft or p195.KeyCode == Enum.KeyCode.DPadRight then
        for _, v in ipairs(u48) do
            if v.hit == SelectedObject and v.nudge(p195.KeyCode == Enum.KeyCode.DPadRight and 0.05 or -0.05) then
                commit();
            end;
        end;

        return;
    end;

    if not (p195.KeyCode ~= Enum.KeyCode.ButtonL1 and p195.KeyCode ~= Enum.KeyCode.ButtonR1 or (u62 or #u68 <= 1)) then
        local v196 = ((table.find(u68, u54) or 1) + (p195.KeyCode == Enum.KeyCode.ButtonR1 and 1 or -1) - 1) % #u68 + 1;
        shared.sfx({
            SoundId = "rbxassetid://15675032796",
            Volume = 0.5,
            Parent = workspace
        }):Play();
        setPage(u68[v196]);
        GuiService.SelectedObject = u181();
    end;
end);
UserInputService.InputChanged:Connect(function(p197) -- Line: 1181
    -- upvalues: Vector2_zero (ref), Vector2_zero2 (ref)
    if p197.KeyCode == Enum.KeyCode.Thumbstick1 then
        Vector2_zero = Vector2.new(p197.Position.X, p197.Position.Y);

        return;
    end;

    if p197.KeyCode == Enum.KeyCode.Thumbstick2 then
        Vector2_zero2 = Vector2.new(p197.Position.X, p197.Position.Y);
    end;
end);
game:GetService("RunService").RenderStepped:Connect(function(p198) -- Line: 1189
    -- upvalues: u51 (ref), UserInputService (copy), u62 (ref), Vector2_zero (ref), u41 (ref), pickWheel (copy), Vector2_zero2 (ref), u58 (ref), pickValue (copy), u42 (ref), LocalPlayer (copy), GuiService (copy), u48 (copy), u63 (ref), commit (copy)
    if not u51 or UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
        return;
    end;

    if u62 then
        if Vector2_zero.Magnitude > 0.15 then
            local AbsoluteSize = u41.AbsoluteSize;
            local Position = u41.Cursor.Position;
            local v199 = Vector2.new(Position.X.Scale - 0.5, Position.Y.Scale - 0.5) * 2 + Vector2.new(Vector2_zero.X, -Vector2_zero.Y) * p198 * 1.2;

            if v199.Magnitude > 1 then
                v199 = v199.Unit;
            end;

            pickWheel(u41.AbsolutePosition + AbsoluteSize / 2 + v199 * math.max(AbsoluteSize.X / 2, 1));
        end;

        if math.abs(Vector2_zero2.Y) > 0.15 then
            local math_clamp_ret = math.clamp(1 - u58 - Vector2_zero2.Y * p198 * 0.8, 0, 1);
            pickValue(Vector2.new(0, u42.AbsolutePosition.Y + math_clamp_ret * u42.AbsoluteSize.Y));
        end;

        return;
    end;

    if math.abs(Vector2_zero2.X) > 0.2 then
        local v200 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");

        if v200 then
            v200.CFrame = v200.CFrame * CFrame.Angles(0, -Vector2_zero2.X * p198 * 3, 0);
        end;
    end;

    local SelectedObject = GuiService.SelectedObject;

    if math.abs(Vector2_zero.X) > 0.3 then
        for _, v in ipairs(u48) do
            if v.hit == SelectedObject and v.nudge(Vector2_zero.X * p198 * 0.6) then
                u63 = true;
            end;
        end;

        return;
    end;

    if u63 then
        u63 = false;
        commit();
    end;
end);
GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(u185);
Parent:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 1230
    -- upvalues: Parent (copy), close (copy)
    if not Parent.Enabled then
        close();
    end;
end);
LocalPlayer.CharacterRemoving:Connect(close);

local function _(p201) -- Line: 1238
    -- upvalues: u51 (ref), CosmeticEdit (copy), build (copy), LocalPlayer (copy), worn (copy), u52 (ref), u50 (copy), u47 (copy), slotRow (copy), u43 (ref), refreshSlots (copy), u49 (copy), optionRow (copy), u44 (ref), refreshOptions (copy), u40 (ref), u39 (ref), u48 (copy), refresh (copy), showColor (copy), slotColor (copy), layoutTabs (copy), setPage (copy), UserInputService (copy), u38 (ref), u37 (ref), script_Parent (copy), Parent (copy), u61 (copy), GuiService (copy), u181 (copy), u185 (copy), u59 (ref)
    if u51 or not (p201.Edit or CosmeticEdit.awakenAccessory(p201)) then
        return;
    end;

    if not p201.Edit then
        p201 = setmetatable({
            Edit = {}
        }, {
            __index = p201
        });
    end;

    build();
    u51 = p201;
    LocalPlayer:SetAttribute("CosmeticEditing", true);
    local v202 = {};

    for _, v in ipairs((worn())) do
        for _, v2 in ipairs(CosmeticEdit.templates(v)) do
            table.insert(v202, v2);
        end;
    end;

    if #v202 > 0 then
        local ContentProvider = game:GetService("ContentProvider");
        task.spawn(pcall, ContentProvider.PreloadAsync, ContentProvider, v202);
    end;

    local v203, v204, v205, v206, v207 = CosmeticEdit.values(CosmeticEdit.read(LocalPlayer:GetAttribute("CosmeticEdits"), p201[1]));
    local v208 = p201.Edit.Paint or {};
    local v209 = {
        move = v203,
        turn = v204,
        color = p201.Edit.Color and v205 and v205 or nil,
        options = v206,
        paint = v207
    };
    local v210;

    if v208[1] then
        v210 = v208[1][1] or nil;
    else
        v210 = nil;
    end;

    v209.slot = v210;
    u52 = v209;

    for _, v in ipairs(u50) do
        v.button:Destroy();
    end;

    table.clear(u50);

    if u47.color then
        if #v208 > 1 then
            for i, v in ipairs(v208) do
                slotRow(v[1], i, #v208, v.Label);
            end;
        end;

        u43.Visible = #v208 < 2;
        refreshSlots();
    end;

    for _, v in ipairs(u49) do
        v.button:Destroy();
    end;

    table.clear(u49);

    for i, v in ipairs(p201.Edit.Options or {}) do
        optionRow(v, i);
    end;

    if CosmeticEdit.awakenAccessory(p201) then
        optionRow({ "Awk Only", "AwakenOnly" }, #u49 + 1);
    end;

    u44.Visible = #u49 > 0;
    refreshOptions();
    u40.Text = string.upper(p201.Display or p201[1]);
    u39.Image = p201[3] or "";
    local v211, v212, v213, v214 = CosmeticEdit.limits(p201);
    local v215 = {
        move = 0,
        turn = 0
    };

    for _, v in ipairs(u48) do
        if v.key == "move" then
            v.min = v211;
            v.max = v212;
        else
            v.min = v213;
            v.max = v214;
        end;

        local max = v.max;
        local axis = v.axis;
        local min = v.min;
        local axis2 = v.axis;
        v.frame.Visible = (axis2 == 1 and min.X or (axis2 == 2 and min.Y or min.Z)) < (axis == 1 and max.X or (axis == 2 and max.Y or max.Z));

        if v.frame.Visible then
            local key = v.key;
            v215[key] = v215[key] + 1;
            v.frame.Position = UDim2.new(0, 0, 0, (v215[v.key] - 1) * 32);
        end;

        refresh(v);
    end;

    for _, v in ipairs(u48) do
        if v.frame.Visible then
            local frame = v.frame;
            frame.Position = frame.Position + UDim2.new(0, 0, 0, (96 - v215[v.key] * 32) / 2);
        end;
    end;

    local v216 = {};

    if v215.move > 0 then
        table.insert(v216, "move");
    end;

    if v215.turn > 0 then
        table.insert(v216, "turn");
    end;

    if (p201.Edit.Color or #v208 > 0) and u47.color then
        table.insert(v216, "color");
        showColor(u52.slot and slotColor(u52.slot) or u52.color);
    end;

    layoutTabs(v216);
    setPage(v216[1] or "move");
    local ViewportSize = workspace.CurrentCamera.ViewportSize;
    local v217 = 250 + (u44.Visible and 124 or 0);
    local math_clamp_ret = math.clamp(ViewportSize.Y / 620, 0.7, 2.5);

    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
        local math_min_ret = math.min(1, ViewportSize.X * 0.52 / v217);
        math_clamp_ret = math.max(math_clamp_ret, math_min_ret);
    end;

    u38.Scale = math_clamp_ret;
    local UDim2_new = UDim2.new;
    local math_min_ret = math.min(ViewportSize.X * 0.5 + ViewportSize.Y * 0.28, ViewportSize.X * 0.98 - v217 * math_clamp_ret);
    u37.Position = UDim2_new(0, math.floor(math_min_ret), 0.5, 0);
    script_Parent.Visible = false;
    u37.Visible = true;

    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
        for _, child in ipairs(LocalPlayer.PlayerGui:GetChildren()) do
            if child:IsA("ScreenGui") and (child ~= Parent and (child.Enabled and child.Name ~= "TouchGui")) then
                child.Enabled = false;
                table.insert(u61, child);
            end;
        end;
    end;

    if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
        GuiService.SelectedObject = u181();
    end;

    u185();
    u59 = os.clock();
    shared.sfx({
        SoundId = "rbxassetid://6895079853",
        Volume = 0.5,
        Parent = workspace
    }):Play();
    local Character = LocalPlayer.Character;
    local v218 = Character and (not Character:GetAttribute("WC_" .. string.gsub(p201[1], " ", "")) and Character:FindFirstChild("Communicate"));

    if v218 then
        v218:FireServer({
            Goal = "Wear Cosmetic",
            cosmetic = p201[1]
        });
    end;
end;

local function u221() -- Line: 1357
    -- upvalues: LocalPlayer (copy), u6 (copy), u28 (copy)
    local v219 = LocalPlayer:GetAttribute("Cosmetics") or "[]";
    local v220 = game:GetService("HttpService"):JSONDecode(v219);

    for _, v in pairs(u6) do
        u28(v[1], v[2], v220);
    end;
end;

LocalPlayer:GetAttributeChangedSignal("TotalKillsFrb"):Connect(u221);
LocalPlayer:GetAttributeChangedSignal("Update"):Connect(u221);
LocalPlayer:GetAttributeChangedSignal("HandlerLoaded"):Connect(u221);
LocalPlayer:GetAttributeChangedSignal("CosmeticGamepass"):Connect(u221);
LocalPlayer:GetAttributeChangedSignal("Character"):Connect(u221);
LocalPlayer:GetAttributeChangedSignal("CharacterStats"):Connect(u221);
u221();

for _, child in pairs(script_Parent:GetChildren()) do
    if child:IsA("ScrollingFrame") then
        local u222 = child:FindFirstChildOfClass("UIGridLayout") or child:FindFirstChildOfClass("UIListLayout");
        child.CanvasSize = UDim2.new(0, 0, 0, u222.AbsoluteContentSize.Y);
        u222:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() -- Line: 1377
            -- upvalues: child (copy), u222 (copy)
            child.CanvasSize = UDim2.new(0, 0, 0, u222.AbsoluteContentSize.Y);
        end);
    elseif child:IsA("TextButton") then
        child.MouseButton1Click:Connect(function() -- Line: 1383
            -- upvalues: child (copy), script_Parent (copy)
            local v223 = string.sub(child.Text, 2, #child.Text):lower();
            local v224 = script_Parent:FindFirstChild(string.sub(child.Text, 1, 1):upper() .. v223 .. "SF");

            for _, child2 in pairs(script_Parent:GetChildren()) do
                if child2:IsA("ScrollingFrame") and child2 ~= v224 then
                    child2.Visible = false;
                end;
            end;

            if not v224.Visible then
                v224.Visible = true;
                shared.sfx({
                    SoundId = "rbxassetid://15675032796",
                    Volume = 0.5,
                    Parent = workspace
                }):Play();
            end;
        end);
    end;
end;

local function unequipButton(u225, u226) -- Line: 1406
    -- upvalues: script_Parent (copy), LocalPlayer (copy)
    local u227 = script_Parent:FindFirstChildOfClass("TextButton"):Clone();
    u227.Name = "UnequipAll";
    u227.Text = "UNEQUIP ALL";
    u227.Position = UDim2.new(0.671912849, 0, 1.0085, 0);
    u227.Visible = u225.Visible;
    u227.Parent = script_Parent;
    u225:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 1413
        -- upvalues: u227 (copy), u225 (copy)
        u227.Visible = u225.Visible;
    end);
    u227.MouseButton1Click:Connect(function() -- Line: 1416
        -- upvalues: LocalPlayer (ref), u226 (copy)
        local v228 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Communicate");

        if v228 then
            shared.sfx({
                SoundId = "rbxassetid://6895079853",
                Volume = 0.5,
                Parent = workspace
            }):Play();
            v228:FireServer({
                Goal = "Wear Cosmetic",
                unequipAll = u226
            });
        end;
    end);
end;

unequipButton(AccessoriesSF, "cosmetic");
unequipButton(AurasSF, "aura");
local UserInputService2 = game:GetService("UserInputService");
local GuiService2 = game:GetService("GuiService");
local u229 = script_Parent:FindFirstChildOfClass("TextButton"):Clone();
u229.Name = "EditHint";
u229.Text = "";
u229.AutoButtonColor = false;
u229.Selectable = false;
u229.Active = false;
u229.ClipsDescendants = true;
u229.Position = UDim2.new(0, 0, 1.0085, 0);
u229.Visible = false;
local Frame3 = Instance.new("Frame");
Frame3.BorderSizePixel = 0;
Frame3.BackgroundColor3 = Color3.new(1, 1, 1);
Frame3.BackgroundTransparency = 0.65;
Frame3.Size = UDim2.new(0, 0, 1, 0);
Frame3.Parent = u229;
local Frame4 = Instance.new("Frame");
Frame4.BorderSizePixel = 0;
Frame4.BackgroundColor3 = Color3.new(1, 1, 1);
Frame4.BackgroundTransparency = 1;
Frame4.Size = UDim2.new(1, 0, 1, 0);
Frame4.Parent = u229;
local ImageLabel = Instance.new("ImageLabel");
ImageLabel.BackgroundTransparency = 1;
ImageLabel.AnchorPoint = Vector2.new(0, 0.5);
ImageLabel.Position = UDim2.new(0.05, 0, 0.5, 0);
ImageLabel.SizeConstraint = Enum.SizeConstraint.RelativeYY;
ImageLabel.Size = UDim2.new(0.85, 0, 0.85, 0);
ImageLabel.ZIndex = 2;
ImageLabel.Parent = u229;
local TextLabel = Instance.new("TextLabel");
TextLabel.BackgroundTransparency = 1;
TextLabel.FontFace = u229.FontFace;
TextLabel.TextColor3 = u229.TextColor3;
TextLabel.TextStrokeTransparency = u229.TextStrokeTransparency;
TextLabel.TextScaled = true;
TextLabel.Text = "HOLD TO EDIT";
TextLabel.Position = UDim2.new(0.22, 0, 0.12, 0);
TextLabel.Size = UDim2.new(0.74, 0, 0.76, 0);
TextLabel.ZIndex = 2;
TextLabel.Parent = u229;
local v230 = u229:FindFirstChildOfClass("UITextSizeConstraint");

if v230 then
    v230:Clone().Parent = TextLabel;
end;

u229.Parent = script_Parent;
local u231 = nil;

local function setFill(p232, p233) -- Line: 1484
    -- upvalues: u231 (ref), Frame3 (copy)
    if u231 then
        u231:Cancel();
    end;

    u231 = game:GetService("TweenService"):Create(Frame3, TweenInfo.new(p233, Enum.EasingStyle.Linear), {
        Size = UDim2.new(p232, 0, 1, 0)
    });
    u231:Play();
end;

local function blink() -- Line: 1491
    -- upvalues: Frame4 (copy)
    Frame4.BackgroundTransparency = 0.45;
    game:GetService("TweenService"):Create(Frame4, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1
    }):Play();
end;

UserInputService2.InputBegan:Connect(function(p234) -- Line: 1495
    -- upvalues: u229 (copy), blink (copy), Frame3 (copy), setFill (copy)
    if p234.KeyCode == Enum.KeyCode.ButtonA and u229.Visible then
        blink();
        Frame3.Size = UDim2.new(0, 0, 1, 0);
        setFill(1, 0.45);
    end;
end);
UserInputService2.InputEnded:Connect(function(p235) -- Line: 1502
    -- upvalues: u229 (copy), blink (copy), setFill (copy)
    if p235.KeyCode == Enum.KeyCode.ButtonA then
        if u229.Visible then
            blink();
        end;

        setFill(0, 0.12);
    end;
end);

local function v237() -- Line: 1510
    -- upvalues: GuiService2 (copy), UserInputService2 (copy), u6 (copy), CosmeticEdit (copy), ImageLabel (copy), u231 (ref), Frame3 (copy), u229 (copy)
    local SelectedObject = GuiService2.SelectedObject;
    local v236 = false;

    if SelectedObject and UserInputService2.PreferredInput == Enum.PreferredInput.Gamepad then
        for _, v in ipairs(u6) do
            if (v[2].Edit or CosmeticEdit.awakenAccessory(v[2])) and v[1]:FindFirstChild("ImageButton") == SelectedObject then
                local EditBadge = v[1]:FindFirstChild("EditBadge", true);

                if EditBadge == nil then
                    v236 = false;
                else
                    v236 = EditBadge.Visible;
                end;

                break;
            end;
        end;
    end;

    if v236 then
        ImageLabel.Image = UserInputService2:GetImageForKeyCode(Enum.KeyCode.ButtonA);
    end;

    if u231 then
        u231:Cancel();
    end;

    Frame3.Size = UDim2.new(0, 0, 1, 0);
    u229.Visible = v236;
end;

GuiService2:GetPropertyChangedSignal("SelectedObject"):Connect(v237);
UserInputService2:GetPropertyChangedSignal("PreferredInput"):Connect(v237);

local function u243() -- Line: 1535
    -- upvalues: LocalPlayer (copy), Info (copy)
    local v238 = LocalPlayer:GetAttribute("Cosmetics") or "[]";
    local v239 = game:GetService("HttpService"):JSONDecode(v238);
    local v240 = 0;
    local v241 = {};

    for _, v in pairs(Info.Cosmetics) do
        local v242 = LocalPlayer:GetAttribute("CosmeticGamepass") and v[5];

        if not (v242 or ((LocalPlayer:GetAttribute("TotalKillsFrb") or 0) >= v[2] or (v239[v[1]] or (v[2] >= 100000 or v.Character)))) then
            v240 = v240 + 1;
            table.insert(v241, v);
        end;
    end;

    return v240, v241;
end;

local function u251() -- Line: 1550
    -- upvalues: script_Parent (copy), u243 (copy), CosmeticProducts (copy), LocalPlayer (copy), Frame2 (copy), Info (copy)
    local TitlesSF = script_Parent.TitlesSF;

    for _, child in pairs(TitlesSF:GetChildren()) do
        if not (child:IsA("UIGridLayout") or child:IsA("UIListLayout")) then
            child:Destroy();
        end;
    end;

    local v244 = u243();

    for _, v in pairs(CosmeticProducts) do
        if v.button then
            if v.count <= v244 then
                v.button.Visible = true;
            else
                v.button.Visible = false;
            end;
        end;
    end;

    local v245 = game:GetService("HttpService"):JSONDecode(LocalPlayer:GetAttribute("AllowedTitles") or "[]");
    local v246 = game:GetService("HttpService"):JSONDecode(LocalPlayer:GetAttribute("StoredTitles") or "[]");

    for _, v in pairs(v246) do
        local u247 = Frame2:Clone();
        u247.UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(0, 0, 0)), ColorSequenceKeypoint.new(1, v245[v] and Color3.fromRGB(125, 255, 129) or Color3.fromRGB(255, 157, 157)) });
        u247.Title.Text = v;
        u247.Description.Text = Info.TitleDescriptions[v] or "A title specifically tailored for you and you only! One-of-one.";

        if v == "Rank Title" then
            u247.Title.Text = string.format("Rank Title  —  %s", LocalPlayer:GetAttribute("OGRankTitle") or "N/A");
        elseif v == "Duel Title" then
            u247.Title.Text = string.format("Duel Title  —  %s", LocalPlayer:GetAttribute("OGDuelTitle") or "N/A");
        elseif v == "Character Title" then
            u247.Title.Text = string.format("Character Title  —  %s", LocalPlayer:GetAttribute("OGCharacterTitle") or "N/A");
        end;

        u247.Parent = TitlesSF;
        u247.Button.MouseButton1Click:Connect(function() -- Line: 1590
            -- upvalues: LocalPlayer (ref), v (copy), u247 (copy)
            shared.sfx({
                SoundId = "rbxassetid://552900451",
                Volume = 0.5,
                Parent = workspace
            }):Play();
            local Attribute = LocalPlayer:GetAttribute("AllowedTitles");
            local v248 = game:GetService("HttpService"):JSONDecode(Attribute);
            v248[v] = not v248[v];
            local v249 = {};

            for i, v2 in pairs(v248) do
                if typeof(v2) == "string" then
                    v248[i] = nil;
                else
                    v249[i] = v2;
                end;
            end;

            local v250 = game:GetService("HttpService"):JSONEncode(v249);
            u247.UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(0, 0, 0)), ColorSequenceKeypoint.new(1, v249[v] and Color3.fromRGB(125, 255, 129) or Color3.fromRGB(255, 157, 157)) });
            u247.Button.BackgroundTransparency = 0.4;
            game:GetService("TweenService"):Create(u247.Button, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 1
            }):Play();
            LocalPlayer.Character.Communicate:FireServer({
                Goal = "Update Titles",
                Title = v250
            });
        end);
    end;
end;

LocalPlayer:GetAttributeChangedSignal("StoredTitles"):Connect(u251);
LocalPlayer:GetAttributeChangedSignal("OGRankTitle"):Connect(u251);
LocalPlayer:GetAttributeChangedSignal("OGDuelTitle"):Connect(u251);
LocalPlayer:GetAttributeChangedSignal("OGCharacterTitle"):Connect(u251);
u251();
local Bulk = AccessoriesSF.Parent.Bulk;
local ImageButton = Bulk.ImageButton;
ImageButton.Name = "GP";
ImageButton.Parent = script;
local EmoteOrder = require(game.ReplicatedStorage.EmoteOrder);
local FontFace = ImageButton.Spin.FontFace;
local Parent2 = AccessoriesSF.Parent;
local u252 = nil;

local function u260(p253, p254, p255, p256, p257, p258, p259) -- Line: 1644
    -- upvalues: FontFace (copy)
    local Instance_new_ret = Instance.new(p254);
    Instance_new_ret.BackgroundTransparency = 1;
    Instance_new_ret.AnchorPoint = Vector2.new(0.5, 0.5);
    Instance_new_ret.Position = p256;
    Instance_new_ret.Size = p257;
    Instance_new_ret.FontFace = FontFace;
    Instance_new_ret.TextScaled = true;
    Instance_new_ret.TextColor3 = p258;
    Instance_new_ret.TextStrokeTransparency = 0.5;
    Instance_new_ret.Text = p255;
    Instance_new_ret.ZIndex = 51;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = p259;
    UITextSizeConstraint.Parent = Instance_new_ret;
    Instance_new_ret.Parent = p253;

    return Instance_new_ret;
end;

local function v261() -- Line: 1662
    -- upvalues: u252 (ref)
    if u252 then
        u252:Destroy();
        u252 = nil;
    end;
end;

LocalPlayer:GetAttributeChangedSignal("Cosmetics"):Connect(v261);
local GuiService3 = game:GetService("GuiService");

local function u264(u262, p263) -- Line: 1670
    -- upvalues: GuiService3 (copy), Parent2 (copy)
    u262.SelectionGroup = true;
    u262.SelectionBehaviorUp = Enum.SelectionBehavior.Stop;
    u262.SelectionBehaviorDown = Enum.SelectionBehavior.Stop;
    u262.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop;
    u262.SelectionBehaviorRight = Enum.SelectionBehavior.Stop;
    local SelectedObject = GuiService3.SelectedObject;

    if not (SelectedObject and SelectedObject:IsDescendantOf(Parent2)) and game:GetService("UserInputService").PreferredInput ~= Enum.PreferredInput.Gamepad then
        return;
    end;

    GuiService3.SelectedObject = p263;
    u262.Destroying:Once(function() -- Line: 1681
        -- upvalues: GuiService3 (ref), u262 (copy), SelectedObject (copy), Parent2 (ref)
        local SelectedObject2 = GuiService3.SelectedObject;

        if not (SelectedObject2 and SelectedObject2:IsDescendantOf(u262)) then
            return;
        end;

        task.defer(function() -- Line: 1686
            -- upvalues: SelectedObject (ref), Parent2 (ref), GuiService3 (ref)
            if SelectedObject and (SelectedObject.Parent and (SelectedObject:IsDescendantOf(Parent2) and (SelectedObject.Visible and Parent2.Visible))) then
                GuiService3.SelectedObject = SelectedObject;
            end;
        end);
    end);
end;

LocalPlayer:GetAttributeChangedSignal("CanBuyRandom"):Connect(v261);

local function _(p265) -- Line: 1694
    return string.format("%.3f", 100 / p265):gsub("0+$", ""):gsub("%.$", "");
end;

local u266 = u260(Parent2, "TextButton", "VIEW ODDS", UDim2.new(1.15, 0, -0.045, 0), UDim2.new(0.3, 0, 0.07, 0), Color3.new(1, 1, 1), 22);
u266.Name = "SpinOdds";
u266.ZIndex = 5;
LocalPlayer:GetAttributeChangedSignal("CanBuyRandom"):Connect(function() -- Line: 1700
    -- upvalues: u266 (copy), LocalPlayer (copy)
    u266.Visible = LocalPlayer:GetAttribute("CanBuyRandom") == true;
end);
u266.Visible = LocalPlayer:GetAttribute("CanBuyRandom") == true;
u266.MouseButton1Click:Connect(function() -- Line: 1705
    -- upvalues: u252 (ref), u243 (copy), Parent2 (copy), u260 (copy), u264 (copy)
    if u252 then
        u252:Destroy();
        u252 = nil;
    end;

    local _, v267 = u243();
    local v268 = {};

    for _, v in ipairs(v267) do
        table.insert(v268, string.upper(v.Display or v[1]));
    end;

    table.sort(v268);
    u252 = Instance.new("Frame");
    u252.Name = "SpinOddsInfo";
    u252.AnchorPoint = Vector2.new(0.5, 0.5);
    u252.Position = UDim2.new(0.5, 0, 0.5, 0);
    u252.Size = UDim2.new(1, 0, 1, 0);
    u252.BackgroundColor3 = Color3.new(0, 0, 0);
    u252.BackgroundTransparency = 0.12;
    u252.BorderSizePixel = 0;
    u252.Active = true;
    u252.ZIndex = 50;
    u252.Parent = Parent2;
    local u269 = u252;
    u260(u252, "TextLabel", "SPIN ODDS", UDim2.new(0.5, 0, 0.09, 0), UDim2.new(0.86, 0, 0.1, 0), Color3.new(1, 1, 1), 34);
    u260(u252, "TextLabel", #v268 > 0 and ("EACH ITEM BELOW: " .. string.format("%.3f", 100 / #v268):gsub("0+$", ""):gsub("%.$", "") .. "% (1 IN " .. #v268 .. ")" or "YOU OWN EVERY ITEM") or "YOU OWN EVERY ITEM", UDim2.new(0.5, 0, 0.18, 0), UDim2.new(0.86, 0, 0.06, 0), Color3.new(1, 1, 1), 18);
    u260(u252, "TextLabel", "ALL ITEMS YOU DON\'T OWN HAVE EQUAL ODDS. 3 AND 5 SPINS NEVER REPEAT AN ITEM.", UDim2.new(0.5, 0, 0.255, 0), UDim2.new(0.92, 0, 0.08, 0), Color3.fromRGB(197, 197, 197), 15);
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.AnchorPoint = Vector2.new(0.5, 0.5);
    ScrollingFrame.Position = UDim2.new(0.5, 0, 0.585, 0);
    ScrollingFrame.Size = UDim2.new(0.9, 0, 0.48, 0);
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollBarThickness = 6;
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.ZIndex = 51;
    ScrollingFrame.Parent = u252;
    local UIGridLayout = Instance.new("UIGridLayout");
    UIGridLayout.CellSize = UDim2.new(0.5, -6, 0, 22);
    UIGridLayout.CellPadding = UDim2.new(0, 6, 0, 2);
    UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIGridLayout.Parent = ScrollingFrame;

    for i, v in ipairs(v268) do
        local v270 = u260(ScrollingFrame, "TextButton", v, UDim2.new(), UDim2.new(), Color3.new(1, 1, 1), 16);
        v270.TextXAlignment = Enum.TextXAlignment.Left;
        v270.LayoutOrder = i;
    end;

    local v271 = u260(u252, "TextButton", "CLOSE", UDim2.new(0.5, 0, 0.9, 0), UDim2.new(0.3, 0, 0.1, 0), Color3.fromRGB(255, 101, 101), 30);
    u264(u252, v271);
    v271.MouseButton1Click:Connect(function() -- Line: 1752
        -- upvalues: u252 (ref), u269 (copy)
        if u252 == u269 and u252 then
            u252:Destroy();
            u252 = nil;
        end;
    end);
end);

local function u293(u272) -- Line: 1759
    -- upvalues: u252 (ref), u243 (copy), EmoteOrder (copy), LocalPlayer (copy), Parent2 (copy), u260 (copy), u264 (copy)
    if u252 then
        u252:Destroy();
        u252 = nil;
    end;

    local _, v273 = u243();
    local v274 = {};
    local u275 = {};
    local u276 = {};

    for _, v in ipairs(v273) do
        v274[v[1]] = true;
        u275[v[1]] = v.Display or v[1];
        u276[v[1]] = v;
    end;

    local v277 = EmoteOrder.next(LocalPlayer.UserId, v274, nil, u272.count);

    if #v277 < u272.count then
        return;
    end;

    u252 = Instance.new("Frame");
    u252.Name = "NextSpinsPreview";
    u252.AnchorPoint = Vector2.new(0.5, 0.5);
    u252.Position = UDim2.new(0.5, 0, 0.5, 0);
    u252.Size = UDim2.new(1, 0, 1, 0);
    u252.BackgroundColor3 = Color3.new(0, 0, 0);
    u252.BackgroundTransparency = 0.12;
    u252.BorderSizePixel = 0;
    u252.Active = true;
    u252.ZIndex = 50;
    u252.Parent = Parent2;
    local u278 = u252;
    u260(u252, "TextLabel", "YOUR NEXT " .. #v277 .. " " .. (#v277 == 1 and "SPIN" or "SPINS"), UDim2.new(0.5, 0, 0.1, 0), UDim2.new(0.86, 0, 0.11, 0), Color3.new(1, 1, 1), 34);
    u260(u252, "TextLabel", "YOU GET EXACTLY THESE, IN THIS ORDER", UDim2.new(0.5, 0, 0.2, 0), UDim2.new(0.86, 0, 0.06, 0), Color3.fromRGB(197, 197, 197), 18);
    local Frame5 = Instance.new("Frame");
    Frame5.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame5.Position = UDim2.new(0.5, 0, 0.52, 0);
    Frame5.Size = UDim2.new(0.9, 0, 0.5, 0);
    Frame5.BackgroundTransparency = 1;
    Frame5.ZIndex = 51;
    Frame5.Parent = u252;
    local UIGridLayout = Instance.new("UIGridLayout");
    UIGridLayout.CellSize = UDim2.new(0.5, -6, 0, 26);
    UIGridLayout.CellPadding = UDim2.new(0, 6, 0, 4);
    UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIGridLayout.Parent = Frame5;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "SpinItemPreview";
    Frame6.AnchorPoint = Vector2.new(1, 0.5);
    Frame6.Position = UDim2.new(-0.03, 0, 0.5, 0);
    Frame6.Size = UDim2.new(0.62, 0, 0.75, 0);
    Frame6.SizeConstraint = Enum.SizeConstraint.RelativeYY;
    Frame6.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame6.BackgroundTransparency = 0.12;
    Frame6.BorderSizePixel = 0;
    Frame6.ZIndex = 51;
    Frame6.Visible = false;
    Frame6.Parent = u252;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel2.Position = UDim2.new(0.5, 0, 0.42, 0);
    ImageLabel2.Size = UDim2.new(0.84, 0, 0.68, 0);
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.ScaleType = Enum.ScaleType.Fit;
    ImageLabel2.ZIndex = 52;
    ImageLabel2.Parent = Frame6;
    local u279 = u260(Frame6, "TextLabel", "", UDim2.new(0.5, 0, 0.87, 0), UDim2.new(0.9, 0, 0.14, 0), Color3.new(1, 1, 1), 22);
    u279.ZIndex = 52;
    local u280 = nil;

    local function _(p281) -- Line: 1821
        -- upvalues: u280 (ref), ImageLabel2 (copy), u276 (copy), u279 (copy), u275 (copy), Frame6 (copy)
        u280 = p281;
        local v282 = u276[p281];
        ImageLabel2.Image = v282[3] and v282[3] ~= "" and (v282[3] or "rbxassetid://16523852699") or "rbxassetid://16523852699";
        u279.Text = string.upper(u275[p281]);
        Frame6.Visible = true;
    end;

    local v283 = nil;

    for i, v in ipairs(v277) do
        local v284 = u260(Frame5, "TextButton", string.format("%d. %s", i, string.upper(u275[v])), UDim2.new(), UDim2.new(), Color3.new(1, 1, 1), 20);
        v284.TextXAlignment = Enum.TextXAlignment.Left;
        v284.LayoutOrder = i;
        v284.MouseEnter:Connect(function() -- Line: 1831
            -- upvalues: v (copy), u280 (ref), ImageLabel2 (copy), u276 (copy), u279 (copy), u275 (copy), Frame6 (copy)
            local v285 = v;
            u280 = v285;
            local v286 = u276[v285];
            ImageLabel2.Image = v286[3] and v286[3] ~= "" and (v286[3] or "rbxassetid://16523852699") or "rbxassetid://16523852699";
            u279.Text = string.upper(u275[v285]);
            Frame6.Visible = true;
        end);
        v284.MouseLeave:Connect(function() -- Line: 1834
            -- upvalues: u280 (ref), v (copy), Frame6 (copy)
            if u280 == v and game:GetService("UserInputService"):GetLastInputType() == Enum.UserInputType.MouseMovement then
                u280 = nil;
                Frame6.Visible = false;
            end;
        end);
        v284.Activated:Connect(function() -- Line: 1840
            -- upvalues: v (copy), u280 (ref), ImageLabel2 (copy), u276 (copy), u279 (copy), u275 (copy), Frame6 (copy)
            local v287 = v;
            u280 = v287;
            local v288 = u276[v287];
            ImageLabel2.Image = v288[3] and v288[3] ~= "" and (v288[3] or "rbxassetid://16523852699") or "rbxassetid://16523852699";
            u279.Text = string.upper(u275[v287]);
            Frame6.Visible = true;
        end);
        v284.SelectionGained:Connect(function() -- Line: 1843
            -- upvalues: v (copy), u280 (ref), ImageLabel2 (copy), u276 (copy), u279 (copy), u275 (copy), Frame6 (copy)
            local v289 = v;
            u280 = v289;
            local v290 = u276[v289];
            ImageLabel2.Image = v290[3] and v290[3] ~= "" and (v290[3] or "rbxassetid://16523852699") or "rbxassetid://16523852699";
            u279.Text = string.upper(u275[v289]);
            Frame6.Visible = true;
        end);
        v283 = v283 or v284;
    end;

    local v291 = u260(u252, "TextButton", "BUY THESE " .. #v277, UDim2.new(0.38, 0, 0.88, 0), UDim2.new(0.44, 0, 0.11, 0), Color3.fromRGB(158, 255, 174), 30);
    local v292 = u260(u252, "TextButton", "CANCEL", UDim2.new(0.75, 0, 0.88, 0), UDim2.new(0.24, 0, 0.11, 0), Color3.fromRGB(255, 101, 101), 30);
    u264(u252, v283 or v292);
    v291.MouseButton1Click:Connect(function() -- Line: 1851
        -- upvalues: LocalPlayer (ref), u272 (copy), u252 (ref), u278 (copy)
        LocalPlayer.Character.Communicate:FireServer({
            Goal = "Prompt Cosmetic",
            Id = u272.id
        });

        if u252 == u278 and u252 then
            u252:Destroy();
            u252 = nil;
        end;
    end);
    v292.MouseButton1Click:Connect(function() -- Line: 1860
        -- upvalues: u252 (ref), u278 (copy)
        if u252 == u278 and u252 then
            u252:Destroy();
            u252 = nil;
        end;
    end);
end;

for _, v in pairs(CosmeticProducts) do
    local id = v.id;
    local u294 = ImageButton:Clone();
    u294.Visible = false;
    u294.Parent = Bulk;
    task.spawn(function() -- Line: 1872
        -- upvalues: id (copy), u294 (copy), v (copy)
        local MarketplaceService = game:GetService("MarketplaceService");
        local success, result = pcall(MarketplaceService.GetProductInfo, MarketplaceService, id, Enum.InfoType.Product);
        u294.Spin.Text = string.format("<font size=\"45\">%s</font>\n<font size=\"35\" color=\"rgb(158, 255, 174)\">%s ROBUX</font>", v.count .. " " .. (v.count > 1 and "SPINS" or "SPIN"), success and (result and result.PriceInRobux) or "?");
    end);
    u294.Image = "rbxassetid://" .. 17859138719;
    u294.MouseButton1Click:Connect(function() -- Line: 1879
        -- upvalues: LocalPlayer (copy), u293 (ref), v (copy), id (copy)
        if LocalPlayer:GetAttribute("CanBuyRandom") then
            LocalPlayer.Character.Communicate:FireServer({
                Goal = "Prompt Cosmetic",
                Id = id
            });

            return;
        end;

        u293(v);
    end);
    v.button = u294;
end;

u251();
u221();
LocalPlayer:GetAttributeChangedSignal("Cosmetics"):Connect(function() -- Line: 1894
    -- upvalues: u221 (copy), u251 (copy)
    u221();
    u251();
end);
local Main = script.Parent.Parent.Main;
local script_Parent2 = script.Parent;
local u295 = {};
local u296 = { 53, 25, 73, 29, 15, 329 };

local function _(p297, p298, p299) -- Line: 1913
    return p297 + (p298 - p297) * p299;
end;

LocalPlayer:GetAttributeChangedSignal("NewCosmetic"):Connect(function() -- Line: 1917
    -- upvalues: script_Parent2 (copy), script_Parent (copy), LocalPlayer (copy), u243 (copy), Main (copy), u295 (copy), u296 (copy)
    script_Parent2.Visible = false;

    if not script_Parent.Parent.Enabled and shared.cosgui then
        shared.cosgui();
    end;

    local Attribute = LocalPlayer:GetAttribute("NewCosmetic");
    local u300 = game:GetService("HttpService"):JSONDecode(Attribute);
    local v301 = {};

    for i = 1, #u300 do
        local _, v302 = u243();
        table.insert(v301, v302);
        local _ = i;
    end;

    for i, v in pairs(u300) do
        local v303 = v301[i];
        Main.ImageLabel.Rotation = 0;
        local u304 = i;
        local v305 = v;

        for _, v2 in pairs(u295) do
            v2.brake = true;
        end;

        table.clear(u295);

        for _, child in pairs(Main.ImageLabel:GetChildren()) do
            local v306 = child:FindFirstChildOfClass("ImageLabel");

            if v306 then
                local v307 = v303[math.random(#v303)];
                v306.Image = v307[3] and v307[3] ~= "" and (v307[3] or "rbxassetid://16523852699") or "rbxassetid://16523852699";
            end;
        end;

        Main.Visible = true;
        local u308 = -(-1440 + 52 * math.random(#u296));
        local v309 = nil;

        for _, v2 in pairs(v303) do
            if v2[1] == v305 then
                v309 = v2;
            end;
        end;

        if v309 then
            Main.ImageLabel[u308].ImageLabel.Image = v309[3] and v309[3] ~= "" and (v309[3] or "rbxassetid://16523852699") or "rbxassetid://16523852699";
        end;

        local ImageLabel2 = Main.ImageLabel;
        ImageLabel2.Rotation = 0;
        local u310 = #u300 > 5 and 125 or (#u300 > 1 and 50 or 15);
        local u311 = {};
        local u312 = 0;
        u311.brake = false;
        table.insert(u295, u311);
        local u313 = false;
        local v314 = tick();
        local u315 = nil;
        u315 = shared.loop(function() -- Line: 1982
            -- upvalues: ImageLabel2 (copy), u308 (copy), u310 (ref), u312 (ref), u311 (copy), u300 (ref), u304 (copy), Main (ref), u313 (ref), script_Parent2 (ref), u315 (ref)
            local v316 = 1 - ImageLabel2.Rotation / u308;
            local v317 = v316 <= 0.001 and 0 or v316;
            ImageLabel2.Rotation = math.clamp(ImageLabel2.Rotation + u310 * v316, 0, u308);

            if ImageLabel2.Rotation - u312 > 15 then
                u312 = ImageLabel2.Rotation;
                shared.sfx({
                    SoundId = "rbxassetid://17849584689",
                    Volume = 1,
                    Parent = workspace,
                    PlaybackSpeed = 1 + ImageLabel2.Rotation / u308
                }):Play();
            end;

            if u308 <= ImageLabel2.Rotation or (u311.brake or v317 == 0) then
                if v317 == 0 then
                    local function _() -- Line: 2002
                        return (math.random(1, 2) == 1 and -1 or 1) * Random.new():NextNumber(1, 3);
                    end;

                    shared.sfx({
                        SoundId = "rbxassetid://17849807535",
                        Volume = 2,
                        Parent = workspace
                    }):Play();
                    local u318 = {};

                    for i2 = 1, #u300 == 5 and u304 ~= #u300 and 5 or 25 do
                        local v319 = (math.random(1, 2) == 1 and -1 or 1) * Random.new():NextNumber(1, 3) * math.random();
                        local v320 = Random.new():NextNumber(1, 3);
                        local v321 = (math.random(1, 2) == 1 and -1 or 1) * Random.new():NextNumber(1, 3) * math.random();
                        local v322 = Random.new():NextNumber(0.4, 0.6);
                        local Frame5 = Instance.new("Frame");
                        Frame5.BorderSizePixel = 0;
                        Frame5.Rotation = math.random(-360, 360);
                        Frame5.BackgroundColor3 = BrickColor.Random().Color;
                        Frame5.Size = UDim2.new(v322, 0, v322, 0);
                        Frame5.Parent = Main.Arrow;
                        local u323 = {
                            Frame5,
                            v319,
                            v320,
                            v321
                        };
                        task.delay(Random.new():NextNumber(0.6, 1.2), function() -- Line: 2023
                            -- upvalues: Frame5 (copy), u318 (copy), u323 (copy)
                            local v324 = Random.new():NextNumber(1, 2);
                            Frame5:TweenSize(UDim2.new(0, 0, 0, 0), nil, nil, v324);
                            task.delay(v324, function() -- Line: 2026
                                -- upvalues: Frame5 (ref), u318 (ref), u323 (ref)
                                Frame5:Destroy();
                                table.remove(u318, table.find(u318, u323));
                            end);
                        end);
                        table.insert(u318, u323);
                        local _ = i2;
                    end;

                    task.delay(#u300 == 5 and 0.5 or 1.5, function() -- Line: 2034
                        -- upvalues: u313 (ref)
                        u313 = true;
                    end);
                    local u325 = tick();
                    local u326 = nil;
                    u326 = shared.loop(function() -- Line: 2039
                        -- upvalues: u325 (copy), u318 (copy), u326 (ref)
                        if tick() - u325 > 3 or #u318 == 0 then
                            return u326();
                        end;

                        for _, v2 in pairs(u318) do
                            local v327 = v2[2];
                            local v328 = v2[3];
                            local _ = v2[4];
                            v2[2] = v2[2] * 0.99;
                            v2[3] = v2[3] - 0.08;
                            local v329 = v2[1];
                            v329.Rotation = v329.Rotation + 0.1;
                            v329.Position = UDim2.new(v329.Position.X.Scale, v329.Position.X.Offset + v327 * 5, v329.Position.Y.Scale, v329.Position.Y.Offset + v328 * 5);
                        end;
                    end, 60);
                end;

                if u304 == #u300 then
                    task.delay(#u300 > 1 and 1.75 or 3, function() -- Line: 2057
                        -- upvalues: Main (ref), script_Parent2 (ref)
                        Main.Visible = false;
                        script_Parent2.Visible = true;
                    end);
                end;

                return u315();
            end;
        end, 60);

        repeat
            task.wait();
        until u313 or tick() - v314 > 25;
    end;
end);