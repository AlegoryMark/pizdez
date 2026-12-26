-- ModuleScript: TekrinnDialogue
-- Path: ReplicatedStorage/Resources/UFW/TekrinnDialogue

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local TextService = game:GetService("TextService");
local TweenService = game:GetService("TweenService");
local LocalPlayer = game.Players.LocalPlayer;
local v1 = {};
local _ = {
    {
        Text = "This will be the ",
        Bold = false,
        Italic = false,
        TypeSpeed = 0.03,
        Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 17, 17)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)) }),
        TextStrokeColor = Color3.new(0, 0, 0),
        Shake = {
            Enabled = false,
            Intensity = 1,
            Lifetime = 2
        }
    },
    {
        Text = "LAST TIME!",
        Bold = true,
        Italic = true,
        TypeSpeed = 0.04,
        Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 17, 17)) }),
        TextStrokeColor = Color3.new(0, 0, 0),
        Shake = {
            Enabled = true,
            Intensity = 5,
            Lifetime = 1
        }
    }
};

local function easeOutQuad(p2) -- Line: 55
    return math.pow(p2 - 1, 3) * 2.70158 + 1 + math.pow(p2 - 1, 2) * 1.70158;
end;

function getColor(p3, p4)
    local _ = p4[#p4];
    local Value = p4[1].Value;

    for i = 1, #p4 - 1 do
        if p4[i].Time <= p3 and p3 <= p4[i + 1].Time then
            local v5 = p4[i];
            local v6 = p4[i + 1];

            return v5.Value:lerp(v6.Value, (p3 - v5.Time) / (v6.Time - v5.Time));
        end;

        local _ = i;
    end;

    return Value;
end;

local function retireTexts(p7) -- Line: 82
    for _, child in p7:GetChildren() do
        if child.Name == "letter" then
            child:SetAttribute("Ending", true);
            game.TweenService:Create(child, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                TextTransparency = 1,
                TextStrokeTransparency = 1,
                Position = child.Position + UDim2.new(0, 0, 0, 50)
            }):Play();
            game.Debris:AddItem(child, 0.5);
        end;
    end;
end;

local function trimString(p8) -- Line: 98
    return type(p8) ~= "string" and "" or p8:gsub("^%s+", ""):gsub("%s+$", "");
end;

local function normalizeIconValue(p9) -- Line: 105
    local v10 = type(p9) ~= "string" and "" or p9:gsub("^%s+", ""):gsub("%s+$", "");

    if v10 == "" then
        return "";
    end;

    if v10:match("^rbxassetid://%d+$") then
        return v10;
    end;

    if v10:match("^rbxasset://") then
        return v10;
    end;

    if v10:match("^rbxthumb://") then
        return v10;
    end;

    if v10:lower():match("^https?://") then
        local v11 = v10:match("create%.roblox%.com/store/asset/(%d+)") or v10:match("roblox%.com/library/(%d+)") or (v10:match("[?&]assetId=(%d+)") or v10:match("[?&]id=(%d+)"));

        if v11 then
            return "rbxassetid://" .. v11;
        end;

        return v10;
    end;

    local v12 = v10:match("[?&]id=(%d+)");

    if v12 then
        return "rbxassetid://" .. v12;
    end;

    local v13 = v10:match("(%d+)");

    if v13 then
        return "rbxassetid://" .. v13;
    end;

    return v10;
end;

local function resolveGapBefore(p14) -- Line: 145
    if p14 then
        p14 = p14.GapBefore;
    end;

    local v15 = tonumber(p14) or 0;

    return math.clamp(v15 ~= v15 and 0 or v15, -300, 300);
end;

local function resolveSpeakerName(p16) -- Line: 153
    -- upvalues: trimString (copy)
    if typeof(p16) == "Instance" then
        return trimString(p16.Name);
    end;

    if type(p16) == "table" then
        return trimString(p16.Name);
    end;

    return type(p16) ~= "string" and "" or trimString(p16);
end;

local function toColor3FromAny(p17) -- Line: 166
    if typeof(p17) == "Color3" then
        return p17;
    end;

    if typeof(p17) ~= "Vector3" then
        return nil;
    end;

    local Color3_fromRGB = Color3.fromRGB;
    local math_floor_ret = math.floor(p17.X + 0.5);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, 255);
    local math_floor_ret2 = math.floor(p17.Y + 0.5);
    local math_clamp_ret2 = math.clamp(math_floor_ret2, 0, 255);
    local math_floor_ret3 = math.floor(p17.Z + 0.5);

    return Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp(math_floor_ret3, 0, 255)));
end;

local UDim2_new_ret = UDim2.new(0.5, 0, 1, 0);
local UDim2_new_ret2 = UDim2.new(0.5, 0, 0.965, 0);
local UDim2_new_ret3 = UDim2.new(0.5, 0, 0.82, 0);

local function findMoveEditorTimelineGui() -- Line: 184
    -- upvalues: LocalPlayer (copy)
    if not LocalPlayer then
        return nil;
    end;

    local v18 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if not v18 then
        return nil;
    end;

    local MoveEditor = v18:FindFirstChild("MoveEditor");

    if not (MoveEditor and (MoveEditor:IsA("ScreenGui") and MoveEditor.Enabled)) then
        return nil;
    end;

    local Timeline = MoveEditor:FindFirstChild("Timeline", true);

    if Timeline and (Timeline:IsA("GuiObject") and Timeline.Visible) then
        return Timeline;
    end;

    return nil;
end;

local function resolveHigherUpHolderPosition(p19, p20) -- Line: 207
    -- upvalues: UDim2_new_ret2 (copy), findMoveEditorTimelineGui (copy), UDim2_new_ret3 (copy)
    if not p20 then
        return UDim2_new_ret2;
    end;

    local v21 = findMoveEditorTimelineGui();

    if not v21 then
        return UDim2_new_ret2;
    end;

    if not (p19 and p19:IsA("GuiObject")) then
        return UDim2_new_ret3;
    end;

    local v22 = 0;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize.Y > 0 then
        v22 = workspace_CurrentCamera.ViewportSize.Y;
    elseif p19.AbsoluteSize.Y > 0 then
        v22 = p19.AbsoluteSize.Y;
    end;

    if v22 <= 0 then
        return UDim2_new_ret3;
    end;

    local math_floor_ret = math.floor((p19.AbsoluteSize.Y > 0 and p19.AbsoluteSize.Y or 56) * 0.15);
    local math_max_ret = math.max(8, math_floor_ret);
    local math_clamp_ret = math.clamp((v21.AbsolutePosition.Y - math_max_ret) / v22 + 0.06, 0.15, 0.94);

    return UDim2.new(0.5, 0, math_clamp_ret, 0);
end;

local function doText(p23, p24) -- Line: 240
    -- upvalues: LocalPlayer (copy), CollectionService (copy), retireTexts (copy), toColor3FromAny (copy), normalizeIconValue (copy), TweenService (copy), resolveHigherUpHolderPosition (copy), UDim2_new_ret (copy), TextService (copy)
    local v25 = p24 or LocalPlayer;
    local v26;

    if typeof(v25) == "Instance" then
        local Name = v25.Name;
        v26 = type(Name) ~= "string" and "" or Name:gsub("^%s+", ""):gsub("%s+$", "");
    elseif type(v25) == "table" then
        local Name = v25.Name;
        v26 = type(Name) ~= "string" and "" or Name:gsub("^%s+", ""):gsub("%s+$", "");
    else
        v26 = type(v25) ~= "string" and "" or (type(v25) ~= "string" and "" or v25:gsub("^%s+", ""):gsub("%s+$", ""));
    end;

    local v27 = v26 == "" and (LocalPlayer and LocalPlayer.Name or "Speaker") or v26;
    local u28 = LocalPlayer.PlayerGui:FindFirstChild(v27 .. "KJUI") or script.KJDialogue:Clone();
    local v29 = "";
    local u30 = 0;
    local u31 = 0;
    local v32 = 0;

    if u28:GetAttribute("Created") then
        u28:SetAttribute("Created", os.clock());
    else
        local Template = u28:WaitForChild("Holder"):WaitForChild("Template");
        local ImageLabel = Template:WaitForChild("ImageLabel");

        if type(ImageLabel:GetAttribute("DefaultPosXScale")) ~= "number" then
            local Position = ImageLabel.Position;
            ImageLabel:SetAttribute("DefaultPosXScale", Position.X.Scale);
            ImageLabel:SetAttribute("DefaultPosXOffset", Position.X.Offset);
            ImageLabel:SetAttribute("DefaultPosYScale", Position.Y.Scale);
            ImageLabel:SetAttribute("DefaultPosYOffset", Position.Y.Offset);
        end;

        ImageLabel.BackgroundTransparency = 1;
        local Holder = u28.Holder;
        Holder.Position = Holder.Position - UDim2.new(0, 0, 0, #CollectionService:GetTagged("KJUI") * 100);
        ImageLabel.Position = ImageLabel.Position - UDim2.new(0, 0, 0, 100);
        ImageLabel.ImageTransparency = 1;
        local Name = Template:WaitForChild("Name");
        Name.Position = Name.Position - UDim2.new(0, 0, 0, 100);
        Template:WaitForChild("Name").TextTransparency = 1;
        Template:WaitForChild("Name").TextStrokeTransparency = 1;
        game.TweenService:Create(ImageLabel, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            ImageTransparency = 0,
            Position = ImageLabel.Position + UDim2.new(0, 0, 0, 100)
        }):Play();
        game.TweenService:Create(Template:WaitForChild("Name"), TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            TextTransparency = 0,
            TextStrokeTransparency = 0,
            Position = Template:WaitForChild("Name").Position + UDim2.new(0, 0, 0, 100)
        }):Play();
        task.spawn(function() -- Line: 286
            -- upvalues: u28 (copy), retireTexts (ref), ImageLabel (copy), Template (copy)
            u28:SetAttribute("Created", os.clock());

            repeat
                task.wait();
            until os.clock() - u28:GetAttribute("Created") > 5 or not u28.Parent;

            u28.Name = "deleting";
            retireTexts(u28.Holder.Template);
            game.TweenService:Create(ImageLabel, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
                ImageTransparency = 1,
                Position = ImageLabel.Position - UDim2.new(0, 0, 0, 100)
            }):Play();
            game.TweenService:Create(Template:WaitForChild("Name"), TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
                TextTransparency = 1,
                TextStrokeTransparency = 1,
                Position = Template:WaitForChild("Name").Position - UDim2.new(0, 0, 0, 100)
            }):Play();
            task.delay(1, function() -- Line: 305
                -- upvalues: u28 (ref)
                u28:Destroy();
            end);
        end);
    end;

    u28.Parent = LocalPlayer.PlayerGui;
    u28.Enabled = true;
    u28.Name = v27 .. "KJUI";
    u28:AddTag("KJUI");
    local Holder = u28:WaitForChild("Holder");
    local Template = Holder:WaitForChild("Template");
    local Name = Template:WaitForChild("Name");
    Name.Text = v27;
    local ImageLabel = Template:FindFirstChild("ImageLabel");
    local v33;

    if type(v25) == "table" then
        v33 = v25.__MoveEditorCustomText == true;
    else
        v33 = false;
    end;

    local v34 = type(v25) == "table" and toColor3FromAny(v25.NameColor);

    if v34 then
        Name.TextColor3 = v34;
    end;

    if ImageLabel and ImageLabel:IsA("ImageLabel") then
        local Attribute = ImageLabel:GetAttribute("DefaultImage");

        if type(Attribute) ~= "string" then
            Attribute = ImageLabel.Image;
            ImageLabel:SetAttribute("DefaultImage", Attribute);
        end;

        local Attribute2 = ImageLabel:GetAttribute("DefaultPosXScale");
        local Attribute3 = ImageLabel:GetAttribute("DefaultPosXOffset");
        local Attribute4 = ImageLabel:GetAttribute("DefaultPosYScale");
        local Attribute5 = ImageLabel:GetAttribute("DefaultPosYOffset");

        if type(Attribute2) ~= "number" or (type(Attribute3) ~= "number" or (type(Attribute4) ~= "number" or type(Attribute5) ~= "number")) then
            local Position = ImageLabel.Position;
            Attribute2 = Position.X.Scale;
            Attribute3 = Position.X.Offset;
            Attribute4 = Position.Y.Scale;
            Attribute5 = Position.Y.Offset;
            ImageLabel:SetAttribute("DefaultPosXScale", Attribute2);
            ImageLabel:SetAttribute("DefaultPosXOffset", Attribute3);
            ImageLabel:SetAttribute("DefaultPosYScale", Attribute4);
            ImageLabel:SetAttribute("DefaultPosYOffset", Attribute5);
        end;

        local function setImageDefaultPosition() -- Line: 357
            -- upvalues: ImageLabel (copy), Attribute2 (ref), Attribute3 (ref), Attribute4 (ref), Attribute5 (ref)
            ImageLabel.Position = UDim2.new(Attribute2, Attribute3, Attribute4, Attribute5);
        end;

        ImageLabel.BackgroundTransparency = 1;

        if v33 then
            local v35 = normalizeIconValue(type(v25) == "table" and (v25.Icon or "") or "");

            if v35 == "" then
                ImageLabel.Image = Attribute;
                ImageLabel.Visible = false;
                ImageLabel.ImageTransparency = 1;
                ImageLabel.Position = UDim2.new(Attribute2, Attribute3, Attribute4, Attribute5);
            else
                ImageLabel.Image = v35;
                ImageLabel.Visible = true;
                ImageLabel.ImageTransparency = 0;
                ImageLabel.Position = UDim2.new(Attribute2, Attribute3, Attribute4 - 0.1, Attribute5);
                warn(v35);
                warn(ImageLabel);
            end;
        else
            ImageLabel.Image = Attribute;
            ImageLabel.Visible = true;
            ImageLabel.ImageTransparency = 0;
            ImageLabel.Position = UDim2.new(Attribute2, Attribute3, Attribute4, Attribute5);
        end;
    end;

    for _, v in p23 do
        v29 = v29 .. v.Text;
    end;

    local v36 = false;

    for _, v in pairs(p23) do
        if v.HigherUp then
            TweenService:Create(u28.Holder, TweenInfo.new(0.2), {
                Position = resolveHigherUpHolderPosition(Holder, v33)
            }):Play();
            v36 = true;
        end;
    end;

    if not v36 and u28.Holder.Position ~= UDim2_new_ret then
        TweenService:Create(u28.Holder, TweenInfo.new(1), {
            Position = UDim2_new_ret
        }):Play();
    end;

    retireTexts(u28.Holder.Template);

    for _, v in p23 do
        local v37;

        if v then
            v37 = v.GapBefore;
        else
            v37 = v;
        end;

        local v38 = tonumber(v37) or 0;
        u30 = u30 + math.clamp(v38 ~= v38 and 0 or v38, -300, 300);
        local string_split_ret = string.split(v.Text, "");
        local v39 = v.Bold and Enum.Font.SourceSansBold or (v.Italic and Enum.Font.SourceSansItalic or Enum.Font.SourceSans);

        for _, v2 in string_split_ret do
            u30 = u30 + TextService:GetTextSize(v2, 25, v39, Vector2.new(100, 100)).X;
        end;
    end;

    for _, v in p23 do
        local v40;

        if v then
            v40 = v.GapBefore;
        else
            v40 = v;
        end;

        local v41 = tonumber(v40) or 0;
        u31 = u31 + math.clamp(v41 ~= v41 and 0 or v41, -300, 300);
        local string_split_ret = string.split(v.Text, "");
        local v42 = v.Bold and Enum.Font.SourceSansBold or (v.Italic and Enum.Font.SourceSansItalic or Enum.Font.SourceSans);
        local u43 = v;

        for _, v2 in string_split_ret do
            local TextSize = TextService:GetTextSize(v2, 25, v42, Vector2.new(100, 100));
            local TextLabel = Instance.new("TextLabel");
            UDim2.new(0.5, u31 - u30 / 2 // 1, 0.5, 0);
            TextLabel.AnchorPoint = Vector2.new(0, 0.5);
            TextLabel.Position = UDim2.new(0.5, u31 - u30 / 2 // 1, 0.5, 10);
            TextLabel.Size = UDim2.new(0, TextSize.X, 0, TextSize.Y);
            TextLabel.Text = v2;
            TextLabel.Name = "letter";
            TextLabel.Font = v42;
            TextLabel.TextSize = 25;
            TextLabel.Parent = u28.Holder.Template;
            TextLabel.BackgroundTransparency = 1;
            TextLabel.TextStrokeColor3 = u43.TextStrokeColor;
            TextLabel.TextStrokeTransparency = 0;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextTransparency = 1;
            task.delay(v32, function() -- Line: 462
                -- upvalues: u43 (copy), TextLabel (copy), u31 (copy), u30 (copy), u28 (copy)
                local os_clock_ret = os.clock();

                repeat
                    local v44 = (os.clock() - os_clock_ret) / 0.35;
                    local math_min_ret = math.min(v44, 1);
                    local v45 = (os.clock() - os_clock_ret) / u43.Shake.Lifetime;
                    local math_min_ret2 = math.min(v45, 1);
                    local v46 = not u43.Shake.Enabled and UDim2.new(0, 0, 0, 0) or UDim2.new(0, math.random(-u43.Shake.Intensity, u43.Shake.Intensity) * (1 - math_min_ret2), 0, math.random(-u43.Shake.Intensity, u43.Shake.Intensity) * (1 - math_min_ret2));
                    local v47 = 1 - (math.pow(math_min_ret - 1, 3) * 2.70158 + 1 + math.pow(math_min_ret - 1, 2) * 1.70158);
                    TextLabel.TextStrokeTransparency = (1 - math_min_ret) ^ 10;
                    TextLabel.TextTransparency = v47;
                    TextLabel.TextSize = 25 + 25 * v47;
                    TextLabel.TextColor3 = getColor(math_min_ret, u43.Color.Keypoints);
                    TextLabel.Position = UDim2.new(0.5, u31 - u30 / 2 // 1, 0.5, 0) + v46;
                    task.wait();
                until os.clock() - os_clock_ret > math.max(0.35, u43.Shake.Lifetime) or not (TextLabel and (TextLabel:IsDescendantOf(u28) and not TextLabel:GetAttribute("Ending")));

                if TextLabel then
                    TextLabel.TextStrokeTransparency = 0;
                    TextLabel.TextTransparency = 0;
                    TextLabel.TextSize = 25;
                    TextLabel.TextColor3 = u43.Color.Keypoints[#u43.Color.Keypoints].Value;
                    TextLabel.Position = UDim2.new(0.5, u31 - u30 / 2 // 1, 0.5, 0);
                end;
            end);
            v32 = v32 + u43.TypeSpeed;
            u31 = u31 + TextSize.X;
        end;
    end;
end;

function v1.Speak(p48, p49) -- Line: 514
    -- upvalues: doText (copy)
    doText(p49, p48);
end;

return v1;