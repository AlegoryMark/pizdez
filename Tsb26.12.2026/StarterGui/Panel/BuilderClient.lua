-- LocalScript: BuilderClient
-- Path: StarterGui/Panel/BuilderClient

-- Decompiled with Potassium's decompiler.

local v1 = tick();

if not game:GetService("RunService"):IsStudio() then
    repeat
        task.wait();
    until tick() - v1 > 30 or (workspace:GetAttribute("VIPServer") or game.Players.LocalPlayer:GetAttribute("psgamepas"));

    if not (workspace:GetAttribute("VIPServer") or game.Players.LocalPlayer:GetAttribute("psgamepas")) then
        return script.Parent:Destroy();
    end;
end;

local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local MenuContainer = script_Parent.MenuContainer;
local Frame = MenuContainer.Frame;
local SideContainerFrame = MenuContainer.SideContainerFrame;
local SideContainer = SideContainerFrame.SideContainer;
SideContainer.Parent = script;
local Info = require(game.ReplicatedStorage.Info);
local Skillsets = Info.Skillsets;
local LocalPlayer = game.Players.LocalPlayer;
local u2 = nil;
local GetSerial = Info.GetSerial;

local function u6(p3) -- Line: 22
    -- upvalues: GetSerial (copy)
    local v4 = GetSerial(p3);

    if _G.builtblocks[v4] then
        local v5 = 0;

        repeat
            v4 = GetSerial(p3);
            v5 = v5 + 1;
        until not _G.builtblocks[v4];
    end;

    return v4;
end;

local function u9(p7, p8) -- Line: 33
    p7:FireServer(p8);
end;

local Builder = script:WaitForChild("Builder");
local u10 = require(Builder);
_G.builtblocks = {};
local Grid = Frame.Grid;
Grid:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 48
    -- upvalues: Grid (copy), u10 (ref)
    local v11 = tonumber(Grid.Text);

    if not v11 then
        return;
    end;

    u10.SetGridSize(v11);
end);
local v12 = {
    Delete = "caps",
    Move = "caps",
    Place = "caps",
    Resize = "caps",
    Rotate = "caps",
    Select = "caps"
};

for i, v in pairs(v12) do
    if v == "caps" then
        v12[i] = i:lower();
    end;
end;

local u13 = {};
local u14 = {};
local u15 = {};
local u16 = {};
local u17 = {};
local u18 = nil;
local u19 = {};
local u20 = nil;

local function u23(p21) -- Line: 76
    -- upvalues: u13 (copy), u19 (copy)
    local v22 = false;

    for _, v in pairs(p21 or u13) do
        if v.Parent then
            if not v22 then
                shared.sfx({
                    Volume = 0.3,
                    SoundId = ({ "rbxassetid://15675028888", "rbxassetid://15675024286", "rbxassetid://15674975792" })[math.random(1, 3)],
                    Parent = workspace
                }):Play();
                v22 = true;
            end;

            v:TweenPosition(UDim2.new(v.Position.X.Scale, 0, 1.75, 0), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.75, true);
            task.delay(0.5, function() -- Line: 89
                -- upvalues: v (copy)
                v:Destroy();
            end);
        end;
    end;

    table.clear(p21 or u13);

    if not p21 then
        for _, v in pairs(u19) do
            v:Disconnect();
        end;

        table.clear(u19);
    end;
end;

local u24 = 0;

local function u33(u25, p26, p27, u28) -- Line: 104
    -- upvalues: u16 (copy), u23 (copy), MenuContainer (copy), u10 (ref), u13 (copy), LocalPlayer (copy)
    local v29 = p26 or u16;
    shared.sfx({
        Volume = 0.3,
        SoundId = ({ "rbxassetid://15675028888", "rbxassetid://15675024286", "rbxassetid://15674975792" })[math.random(1, 3)],
        Parent = workspace
    }):Play();
    u23(v29);

    if (p27 or MenuContainer.SideContainerFrameTwo):FindFirstChild("ColorFrame") then
        return;
    end;

    local u30 = script.ColorFrame:Clone();
    u30.LocalScript.Value.Value = u10.lockedTargetObjects[1];
    u30.LocalScript.Enabled = true;
    u30.Position = UDim2.new(2.5, 0, 0.25, 0);
    u30.Parent = p27 or MenuContainer.SideContainerFrameTwo;
    u30:TweenPosition(UDim2.new(1.069, 0, 0.25, 0), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.75, true);
    table.insert(u13, u30);
    u30.Preview:GetPropertyChangedSignal("BackgroundColor3"):Connect(function() -- Line: 125
        -- upvalues: u28 (copy), u30 (copy), LocalPlayer (ref), u10 (ref), u25 (copy)
        if u28 then
            return u28(u30.Preview.BackgroundColor3);
        end;

        local Communicate = LocalPlayer.Character:FindFirstChild("Communicate");

        if Communicate then
            local v31 = {};

            for _, v in pairs(u10.lockedTargetObjects) do
                local v32 = {
                    Serial = v:GetAttribute("Serial")
                };
                table.insert(v31, v32);
                v.Color = u30.Preview.BackgroundColor3;
            end;

            Communicate:FireServer({
                Goal = "PS Build",
                Todo = "Change Color",
                Color = u25.Color,
                List = v31
            });
        end;
    end);
    table.insert(v29, u30);
end;

local function u94(u34) -- Line: 149
    -- upvalues: u23 (copy), u16 (copy), MenuContainer (copy), SideContainer (copy), u13 (copy), LocalPlayer (copy), u10 (ref), Frame (copy), u9 (copy), SideContainerFrame (copy), u94 (ref), u24 (ref), u33 (copy), u17 (copy)
    shared.sfx({
        Volume = 0.3,
        SoundId = ({ "rbxassetid://15675028888", "rbxassetid://15675024286", "rbxassetid://15674975792" })[math.random(1, 3)],
        Parent = workspace
    }):Play();

    if not u34.chill then
        u23(u16);
    end;

    local v35 = u34.Parent or MenuContainer.SideContainerFrameTwo;

    if v35:FindFirstChild("SideContainer" .. u34.Title) then
        return;
    end;

    local v36 = SideContainer:Clone();
    local v37 = v36.ScrollingFrame:FindFirstChild("Transparency"):Clone();
    local v38 = v36.ScrollingFrame.Material:Clone();

    for _, child in pairs(v36.ScrollingFrame:GetChildren()) do
        if child.Name ~= "ImageButton" and child.Name ~= "UIListLayout" then
            child:Destroy();
        end;
    end;

    if not u34.chill then
        u23(u16);
    end;

    v36.ScrollingFrame.ImageButton:Destroy();
    v36:SetAttribute("Title", u34.Title);

    if u34.Title == "Gears" then
        local u39 = script.Search:Clone();
        u39.LayoutOrder = 0;
        u39.Parent = v36.ScrollingFrame;
        local u40 = 0;

        local function _(p41, p42) -- Line: 188
            local string_lower_ret = string.lower(p41);
            local string_len_ret = string.len(p42);

            return string.sub(string_lower_ret, 1, string_len_ret) == string.lower(p42);
        end;

        u39:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 192
            -- upvalues: u40 (ref), u39 (ref)
            u40 = tick();
            task.delay(0.3, function() -- Line: 195
                -- upvalues: u40 (ref), u39 (ref)
                if tick() - u40 > 0.3 then
                    local Text = u39.Text;

                    for _, child in pairs(u39.Parent:GetChildren()) do
                        if child:IsA("TextButton") then
                            local v43 = false;
                            local string_lower_ret = string.lower(child.Text);
                            local string_len_ret = string.len(Text);
                            local v44;

                            if string.sub(string_lower_ret, 1, string_len_ret) == string.lower(Text) then
                                v44 = child;
                                v43 = true;
                            else
                                local v45 = child.Name:split(" ");

                                if #v45 > 1 then
                                    v44 = child;

                                    for _, v in pairs(v45) do
                                        local string_lower_ret2 = string.lower(v);
                                        local string_len_ret2 = string.len(Text);

                                        if string.sub(string_lower_ret2, 1, string_len_ret2) == string.lower(Text) then
                                            v43 = true;
                                            break;
                                        end;
                                    end;
                                else
                                    v44 = child;
                                end;
                            end;

                            if v43 then
                                v44.Visible = true;
                            else
                                v44.Visible = false;
                            end;
                        end;
                    end;
                end;
            end);
        end);
    end;

    local ImageButton = v36.ScrollingFrame.ImageButton;
    ImageButton.LayoutOrder = 0;
    ImageButton.BackgroundColor3 = Color3.fromRGB(148, 255, 166);
    ImageButton.TextLabel.Text = u34.Title;
    v36.Position = UDim2.new(1.5, 0, 0.5, 0);
    v36.Name = v36.Name .. u34.Title;
    v36.Parent = v35;
    v36:TweenPosition(UDim2.new(0.5, 0, 0.5, 0), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.75, true);
    table.insert(u13, v36);
    table.insert(u16, v36);

    if string.sub(u34.Title, 0, 4) == "Slot" then
        local Title = u34.Title;
        local Attribute = LocalPlayer:GetAttribute("SlotNames");
        local v46 = tostring(Title:sub(6, 6));
        local v47 = game:GetService("HttpService"):JSONDecode(Attribute);

        if v47[v46] then
            ImageButton.TextLabel.Text = v47[v46];
        end;
    end;

    local u48 = u10.lockedTargetObjects[1];
    local v49, v50;

    if u48 then
        local v51 = u48:GetAttribute("CurrentMoves") or "[]";
        v49 = game:GetService("HttpService"):JSONDecode(v51);
        local v52 = u48:GetAttribute("CurrentGears") or "[]";
        v50 = game:GetService("HttpService"):JSONDecode(v52);
    else
        v50 = nil;
        v49 = nil;
    end;

    for _, v in pairs(u34.Contents) do
        local v53 = true;
        local u54, v55, v56, v57, u58;

        if typeof(v) == "table" then
            u54 = v[1];
            v55 = rawget(v, "Text");
            v56 = rawget(v, "Toggle");
            v57 = rawget(v, "Color");
            u58 = rawget(v, "ToolName");

            if v.Section then
                local v59 = Frame.ImageButton:Clone();
                v59.LayoutOrder = 3;
                v59.BackgroundColor3 = Color3.fromRGB(148, 255, 166);
                v59.TextLabel.Text = v.Section;
                v59.Parent = v36.ScrollingFrame;
                v53 = false;
            end;
        else
            u54 = v;
            u58 = nil;
            v57 = nil;
            v55 = nil;
            v56 = nil;
        end;

        if v53 then
            local u60;

            if v55 then
                u60 = v37:Clone();
            else
                u60 = v38:Clone();
            end;

            u60.TextWrapped = true;

            if u60:IsA("TextButton") then
                u60.Text = u54;

                if string.sub(u54, 0, 4) == "Slot" then
                    local Attribute = LocalPlayer:GetAttribute("SlotNames");
                    local v61 = tostring(u54:sub(6, 6));
                    local v62 = game:GetService("HttpService"):JSONDecode(Attribute);

                    if v62[v61] then
                        u60.Text = v62[v61];
                    end;
                end;
            else
                u60.PlaceholderText = u54;
            end;

            u60.Name = u54;
            u60.Parent = v36.ScrollingFrame;

            if v57 then
                u60.TextColor3 = v57;
            end;

            local u63;

            if v56 then
                u60.LayoutOrder = 0;
                local v64;

                if u34.Title == "Moves" then
                    v64 = table.find(v49, u54);
                elseif u34.Title == "Gears" then
                    v64 = table.find(v50, u54);
                else
                    v64 = u10.lockedTargetObjects[1]:GetAttribute(string.gsub(u60.Text, " ", ""));
                end;

                u63 = script.Toggle:Clone();
                u63.Parent = u60;
                u63.BackgroundColor3 = not v64 and Color3.fromRGB(255, 87, 87) or Color3.fromRGB(114, 255, 98);
            else
                u63 = nil;
            end;

            if u60:IsA("TextButton") then
                u60.MouseButton1Click:Connect(function() -- Line: 325
                    -- upvalues: LocalPlayer (ref), u34 (copy), u54 (ref), u10 (ref), u63 (ref), v (copy), u9 (ref), SideContainerFrame (ref), MenuContainer (ref), u23 (ref), u94 (ref), u24 (ref), ImageButton (copy), u33 (ref), u48 (copy), u17 (ref), u58 (ref)
                    shared.sfx({
                        SoundId = "rbxassetid://15675055424",
                        Volume = 0.3,
                        Parent = workspace
                    }):Play();
                    local Character = LocalPlayer.Character;
                    local Communicate = Character:FindFirstChild("Communicate");

                    if Communicate then
                        if u34.Title == "Object" then
                            table.find(shared.prefabscache, u54);
                            u10.setObject(u54);

                            return;
                        end;

                        if u54 == "Emit Light" then
                            local Attribute = u10.lockedTargetObjects[1]:GetAttribute("EmitLight");
                            local v65 = {};

                            for _, v2 in pairs(u10.lockedTargetObjects) do
                                local v66 = {
                                    Serial = v2:GetAttribute("Serial")
                                };
                                table.insert(v65, v66);
                                v2:SetAttribute("EmitLight", not Attribute);
                            end;

                            if Attribute then
                                u63.BackgroundColor3 = Color3.fromRGB(255, 87, 87);
                            else
                                u63.BackgroundColor3 = Color3.fromRGB(114, 255, 98);
                            end;

                            Communicate:FireServer({
                                Goal = "PS Build",
                                Todo = "Property Change",
                                Property = "EmitLight",
                                List = v65,
                                New = not Attribute
                            });

                            return;
                        end;

                        if u34.Title == "Save Menu" then
                            if v and (typeof(v) == "table" and v.Map) then
                                return u9(Communicate, {
                                    Goal = "PS Build",
                                    Todo = "New Map",
                                    Map = u54
                                });
                            end;

                            if u54 == "Buy Slot" then
                                return game:GetService("MarketplaceService"):PromptProductPurchase(LocalPlayer, 1806370003);
                            end;

                            if u54 == "Clear Current" then
                                local BindableFunction = Instance.new("BindableFunction");

                                function BindableFunction.OnInvoke(p67) -- Line: 382
                                    -- upvalues: Communicate (copy), Character (copy), LocalPlayer (ref)
                                    if p67 == "Yes" then
                                        Communicate:FireServer({
                                            Goal = "PS Build",
                                            Todo = "Clear"
                                        });

                                        if Character:GetAttribute("OPped") and workspace:GetAttribute("VIPServer") ~= LocalPlayer.UserId then
                                            return;
                                        end;

                                        for _, v2 in pairs(game:GetService("CollectionService"):GetTagged("psbuilt2")) do
                                            v2:Destroy();
                                        end;

                                        for _, v2 in pairs(game:GetService("CollectionService"):GetTagged("PSBuilt")) do
                                            v2:Destroy();
                                        end;
                                    end;
                                end;

                                shared.repfire({
                                    Effect = "Notification",
                                    Duration = 5,
                                    Stack = true,
                                    Button1 = "Yes",
                                    Button2 = "No",
                                    Title = string.sub(u54, 0, 5):upper(),
                                    Text = string.format("Are you sure you want to clear the current map, this cannot be undone!"),
                                    Callback = BindableFunction
                                });

                                return;
                            end;

                            local string_sub_ret = string.sub(u54, 0, 4);
                            local string_sub_ret2 = string.sub(u54, 6, 6);

                            if string_sub_ret == "Slot" then
                                local Children = SideContainerFrame:GetChildren();
                                local v68;

                                if Children[1] and Children[1]:GetAttribute("Title") == "Save Menu" then
                                    v68 = true;
                                    local Children2 = MenuContainer.SideContainerFrameTwo:GetChildren();

                                    if Children2[1] and Children2[1]:GetAttribute("Title"):find("Slot") then
                                        u23({ Children2[1] });
                                    end;
                                else
                                    v68 = false;
                                end;

                                return u94({
                                    Title = "Slot " .. string_sub_ret2,
                                    Contents = { {
                                            "Save",
                                            Button = true
                                        }, {
                                            "Load",
                                            Button = true
                                        }, {
                                            "Slot Name",
                                            Text = true
                                        } },
                                    chill = v68
                                });
                            end;

                            return;
                        end;

                        if u34.Title:find("Slot") then
                            local string_sub_ret = string.sub(u54, 0, 4);

                            if string_sub_ret == "Save" or string_sub_ret == "Load" then
                                if tick() - (u24 or 0) < 6.25 then
                                    shared.repfire({
                                        Effect = "Notification",
                                        Text = "Please wait a little before using this again.",
                                        Title = "COOLDOWN",
                                        Stack = true
                                    });

                                    return;
                                end;

                                local BindableFunction = Instance.new("BindableFunction");

                                function BindableFunction.OnInvoke(p69) -- Line: 456
                                    -- upvalues: u24 (ref), Communicate (copy), string_sub_ret (copy), u34 (ref)
                                    if p69 == "Yes" then
                                        u24 = tick() - 5;
                                        Communicate:FireServer({
                                            Goal = "PS Build",
                                            Todo = string_sub_ret .. " " .. u34.Title:sub(6, 6)
                                        });
                                    end;
                                end;

                                local v70 = u34.Title:sub(6, 6);
                                local string_format_ret = string.format("Are you sure you want to %s slot %s?", string_sub_ret == "Save" and "save to" or "load", v70);

                                if ImageButton.TextLabel.Text ~= "Slot " .. v70 then
                                    string_format_ret = string.format("Are you sure you want to %s \"%s\" (Slot %s)?", string_sub_ret == "Save" and "save to" or "load", ImageButton.TextLabel.Text, v70);
                                end;

                                shared.repfire({
                                    Effect = "Notification",
                                    Duration = 5,
                                    Button1 = "Yes",
                                    Button2 = "No",
                                    Stack = true,
                                    Title = string.sub(u54, 0, 4):upper(),
                                    Text = string_format_ret,
                                    Callback = BindableFunction
                                });
                            end;

                            return;
                        end;

                        if u34.Title == "Text Display" then
                            if u54 == "Text Color" then
                                u33(u48, u17, MenuContainer.SideContainerFrameThree, function(p71) -- Line: 488
                                    -- upvalues: u10 (ref), Communicate (copy)
                                    local v72 = {};

                                    for _, v2 in pairs(u10.lockedTargetObjects) do
                                        local v73 = {
                                            Serial = v2:GetAttribute("Serial")
                                        };
                                        table.insert(v72, v73);
                                        v2:SetAttribute("TextColor", p71);
                                    end;

                                    Communicate:FireServer({
                                        Goal = "PS Build",
                                        Todo = "Property Change",
                                        Property = "TextColor",
                                        List = v72,
                                        New = p71
                                    });
                                end);

                                return;
                            end;

                            if u54 ~= "Text Font" then
                                if u54 == "Text Outline" then
                                    local Attribute = u10.lockedTargetObjects[1]:GetAttribute("TextOutline");
                                    local v74 = {};

                                    for _, v2 in pairs(u10.lockedTargetObjects) do
                                        local v75 = {
                                            Serial = v2:GetAttribute("Serial")
                                        };
                                        table.insert(v74, v75);
                                        v2:SetAttribute("TextOutline", not Attribute);
                                    end;

                                    if Attribute then
                                        u63.BackgroundColor3 = Color3.fromRGB(255, 87, 87);
                                    else
                                        u63.BackgroundColor3 = Color3.fromRGB(114, 255, 98);
                                    end;

                                    Communicate:FireServer({
                                        Goal = "PS Build",
                                        Todo = "Property Change",
                                        Property = "TextOutline",
                                        List = v74,
                                        New = not Attribute
                                    });
                                end;

                                return;
                            end;

                            local v76 = {};

                            for _, v2 in pairs(Enum.Font:GetEnumItems()) do
                                table.insert(v76, v2.Name);
                            end;

                            u94({
                                Title = "Font",
                                Contents = v76
                            });

                            return;
                        end;

                        if u34.Title == "Moves" then
                            local v77 = u10.lockedTargetObjects[1]:GetAttribute("CurrentMoves") or "[]";
                            local v78 = game:GetService("HttpService"):JSONDecode(v77);

                            if table.find(v78, u54) then
                                u63.BackgroundColor3 = Color3.fromRGB(255, 87, 87);
                                local table_find_ret = table.find(v78, u54);

                                if table_find_ret then
                                    table.remove(v78, table_find_ret);
                                end;
                            else
                                u63.BackgroundColor3 = Color3.fromRGB(114, 255, 98);
                                table.insert(v78, u54);
                            end;

                            local v79 = game:GetService("HttpService"):JSONEncode(v78);
                            local v80 = {};

                            for _, v2 in pairs(u10.lockedTargetObjects) do
                                local v81 = {
                                    Serial = v2:GetAttribute("Serial")
                                };
                                table.insert(v80, v81);
                                v2:SetAttribute("CurrentMoves", v79);
                            end;

                            Communicate:FireServer({
                                Goal = "PS Build",
                                Todo = "Change Moves",
                                New = v79,
                                List = v80
                            });

                            return;
                        end;

                        if u34.Title == "Gears" then
                            local v82 = u10.lockedTargetObjects[1]:GetAttribute("CurrentGears") or "[]";
                            local v83 = game:GetService("HttpService"):JSONDecode(v82);

                            if table.find(v83, u58) then
                                u63.BackgroundColor3 = Color3.fromRGB(255, 87, 87);
                                local table_find_ret = table.find(v83, u58);

                                if table_find_ret then
                                    table.remove(v83, table_find_ret);
                                end;
                            else
                                u63.BackgroundColor3 = Color3.fromRGB(114, 255, 98);
                                table.insert(v83, u58);
                            end;

                            local v84 = game:GetService("HttpService"):JSONEncode(v83);
                            local v85 = {};

                            for _, v2 in pairs(u10.lockedTargetObjects) do
                                local v86 = {
                                    Serial = v2:GetAttribute("Serial")
                                };
                                table.insert(v85, v86);
                                v2:SetAttribute("CurrentGears", v84);
                            end;

                            Communicate:FireServer({
                                Goal = "PS Build",
                                Todo = "Change Gears",
                                New = v84,
                                List = v85
                            });

                            return;
                        end;

                        local v87 = {};

                        for _, v2 in pairs(u10.lockedTargetObjects) do
                            local v88 = {
                                Serial = v2:GetAttribute("Serial")
                            };
                            table.insert(v87, v88);

                            if u34.Title == "Font" then
                                v2:SetAttribute("TextFont", Enum.Font[u54]);
                            elseif u34.Title == "Shape" then
                                if not v2:IsA("MeshPart") then
                                    v2.Shape = Enum.PartType[u54];
                                end;
                            else
                                v2.Material = Enum.Material[u54];
                            end;
                        end;

                        Communicate:FireServer({
                            Goal = "PS Build",
                            Todo = "Change " .. u34.Title,
                            List = v87,
                            New = u54
                        });
                    end;
                end);
            else
                local u89 = 0;
                u60.FocusLost:Connect(function(p90) -- Line: 630
                    -- upvalues: u60 (ref), LocalPlayer (ref), u34 (copy)
                    if not p90 then
                        return;
                    end;

                    if u60.Name == "Slot Name" then
                        local Communicate = LocalPlayer.Character:FindFirstChild("Communicate");
                        local v91 = {
                            Goal = "PS Build",
                            Todo = "Slot Name Change",
                            Slot = tonumber(string.match(u34.Title, "%d+")),
                            Name = u60.Text
                        };
                        u60.Text = "";
                        Communicate:FireServer(v91);
                    end;
                end);
                u60:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 647
                    -- upvalues: u89 (ref), LocalPlayer (ref), u34 (copy), u60 (ref), u10 (ref)
                    u89 = tick();
                    local Communicate = LocalPlayer.Character:FindFirstChild("Communicate");

                    if u34.Title ~= "Light" and (u34.Title ~= "Text Display" and u34.Title ~= "Mesh") then
                        return;
                    end;

                    if u34.Title == "Mesh" then
                        u60.Text = u60.Text:gsub("rbxassetid://", "");
                    end;

                    if u60.PlaceholderText ~= "Text" and not tonumber(u60.Text) then
                        return;
                    end;

                    if u60.PlaceholderText == "Text" then
                        task.wait(0.3);
                    end;

                    if tick() - u89 >= 0.3 or u60.PlaceholderText ~= "Text" then
                        local string_gsub_ret = string.gsub(u60.PlaceholderText, " ", "");
                        local v92 = {};

                        for _, v2 in pairs(u10.lockedTargetObjects) do
                            local v93 = {
                                Serial = v2:GetAttribute("Serial")
                            };
                            table.insert(v92, v93);

                            if u60.PlaceholderText ~= "Text" then
                                v2:SetAttribute(string_gsub_ret, u60.Text);
                            end;
                        end;

                        Communicate:FireServer({
                            Goal = "PS Build",
                            Todo = "Property Change",
                            List = v92,
                            Property = string_gsub_ret,
                            New = u60.Text
                        });
                    end;
                end);
            end;
        end;
    end;

    local ScrollingFrame = v36.ScrollingFrame;
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, ScrollingFrame.UIListLayout.AbsoluteContentSize.Y);
    ScrollingFrame.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() -- Line: 693
        -- upvalues: ScrollingFrame (copy)
        ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, ScrollingFrame.UIListLayout.AbsoluteContentSize.Y);
    end);
end;

local ScrollingFrame = script.Parent.MenuContainer.Frame.ScrollingFrame;
ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, ScrollingFrame.UIListLayout.AbsoluteContentSize.Y);
ScrollingFrame.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() -- Line: 701
    -- upvalues: ScrollingFrame (copy)
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, ScrollingFrame.UIListLayout.AbsoluteContentSize.Y);
end);

local function u96(p95) -- Line: 707
    -- upvalues: u15 (copy), u18 (ref)
    if typeof(p95) == "string" then
        p95 = u15[p95];
    end;

    if u18 then
        u18.Frame.BackgroundTransparency = 0.7;
        u18.Frame.BackgroundColor3 = Color3.new(0, 0, 0);
    end;

    p95.Frame.BackgroundTransparency = 0;
    p95.Frame.BackgroundColor3 = Color3.new(1, 1, 1);
    u18 = p95;
end;

function separateCapLockedChars(p97)
    local v98 = "";

    for i = 1, #p97 do
        local v99 = p97:sub(i, i);

        if v99:match("%u") and i > 1 then
            v98 = v98 .. " ";
        end;

        v98 = v98 .. v99;
        local _ = i;
    end;

    return v98;
end;

local Children = Frame.ScrollingFrame:GetChildren();

for _, child in pairs(Frame:GetChildren()) do
    table.insert(Children, child);
end;

for _, v in pairs(Children) do
    if v:IsA("TextButton") then
        if v.Text == "Save Menu" then
            v.MouseButton1Click:Connect(function() -- Line: 740
                -- upvalues: LocalPlayer (copy), SideContainerFrame (copy), u94 (ref)
                shared.sfx({
                    SoundId = "rbxassetid://15675055424",
                    Volume = 0.3,
                    Parent = workspace
                }):Play();
                local v100 = {};

                for i = 1, LocalPlayer:GetAttribute("SaveSlots") do
                    table.insert(v100, "Slot " .. i);
                    local _ = i;
                end;

                local v101 = {
                    "Buy Slot",
                    Color = Color3.fromRGB(255, 216, 19)
                };
                table.insert(v100, v101);
                local v102 = {
                    "Clear Current",
                    Color = BrickColor.new("Persimmon").Color
                };
                table.insert(v100, v102);
                table.insert(v100, {
                    Section = "Maps"
                });
                table.insert(v100, {
                    "Main Map",
                    Map = true
                });
                table.insert(v100, {
                    "Forest - Arena",
                    Map = true
                });
                table.insert(v100, {
                    "Valley",
                    Map = true
                });
                table.insert(v100, {
                    "Forest",
                    Map = true
                });
                table.insert(v100, {
                    "City",
                    Map = true
                });
                table.insert(v100, {
                    "Mountain",
                    Map = true
                });
                table.insert(v100, {
                    "Desert",
                    Map = true
                });
                table.insert(v100, {
                    "Beach",
                    Map = true
                });
                table.insert(v100, {
                    "Desert Arena",
                    Map = true
                });
                table.insert(v100, {
                    "Chamber",
                    Map = true
                });
                table.insert(v100, {
                    "Hero Rooftop",
                    Map = true
                });
                table.insert(v100, {
                    "Moon",
                    Map = true
                });
                table.insert(v100, {
                    "Classic",
                    Map = true
                });
                local Children2 = SideContainerFrame:GetChildren();
                local v103;

                if #(Children2[1] and (Children2[1]:GetAttribute("Title") == "Save Menu" or Children2[1]:GetAttribute("Title") == "Object") and {} or Children2) == 0 then
                    v103 = SideContainerFrame;
                else
                    v103 = false;
                end;

                return u94({
                    Title = "Save Menu",
                    Parent = v103,
                    Contents = v100
                });
            end);
        elseif v.Text == "Undo" then
            v.MouseButton1Click:Connect(function() -- Line: 784
                -- upvalues: u10 (ref), u2 (ref)
                local v104 = u10.Snapshots[#u10.Snapshots];

                if not v104 then
                    return warn("history clean");
                end;

                table.remove(u10.Snapshots, #u10.Snapshots);
                local v105 = {};

                for _, v2 in pairs(u10.lockedTargetObjects) do
                    v105[v2:GetAttribute("Serial")] = v2;
                end;

                local v106 = {};

                for i, v2 in pairs(v104.record) do
                    i.CFrame = v2.CFrame;

                    if v2.Deleted then
                        table.insert(v106, v2.Deleted);
                    end;

                    local v107 = v105[i:GetAttribute("Serial")];

                    if v107 then
                        v107.CFrame = v2.CFrame;
                    end;
                end;

                if #v106 > 0 then
                    u2(nil, nil, v106);
                end;
            end);
        end;

        local u108 = rawget(v12, v.Name);

        if u108 then
            u15[u108] = v;

            local function v112() -- Line: 819
                -- upvalues: u96 (copy), v (copy), u10 (ref), u108 (copy), SideContainerFrame (copy), u94 (ref)
                shared.sfx({
                    SoundId = "rbxassetid://15675055424",
                    Volume = 0.3,
                    Parent = workspace
                }):Play();
                u96(v);
                u10.SetMode(u108);

                if u108 == "place" then
                    local Children2 = SideContainerFrame:GetChildren();
                    local _ = #(Children2[1] and (Children2[1]:GetAttribute("Title") == "Save Menu" or Children2[1]:GetAttribute("Title") == "Object") and {} or Children2) == 0;
                    local v109 = { {
                            "Block",
                            Button = true
                        }, {
                            "Spawn Location",
                            Button = true
                        }, {
                            Section = "Prefabs"
                        }, {
                            "Trashcan",
                            Button = true
                        } };

                    if shared.prefabscache then
                        for _, v2 in pairs(shared.prefabscache) do
                            table.insert(v109, {
                                v2,
                                Button = true
                            });
                        end;
                    else
                        shared.prefabscache = {};

                        for _, child in pairs(game.ReplicatedStorage.Prefabs.Models:GetChildren()) do
                            local v110 = child;
                            local v111 = true;

                            for _, descendant in pairs(child:GetDescendants()) do
                                if not (descendant:IsA("Part") or descendant:IsA("Model")) then
                                    v111 = false;
                                    break;
                                end;
                            end;

                            if v111 then
                                table.insert(v109, {
                                    v110.Name,
                                    Button = true
                                });
                                table.insert(shared.prefabscache, v110.Name);
                            end;
                        end;
                    end;

                    u94({
                        Title = "Object",
                        Parent = SideContainerFrame,
                        Contents = v109
                    });
                    u10.Default = nil;
                end;
            end;

            v.MouseButton1Click:Connect(v112);
            u14[u108] = v112;
        end;
    end;
end;

local u113 = {
    [Enum.KeyCode.One] = "place",
    [Enum.KeyCode.Two] = "select",
    [Enum.KeyCode.Three] = "move",
    [Enum.KeyCode.Four] = "rotate",
    [Enum.KeyCode.Five] = "resize",
    [Enum.KeyCode.Six] = "delete"
};

local function u122(p114, p115, p116) -- Line: 887
    -- upvalues: u10 (ref), u96 (copy), u6 (copy)
    if #u10.lockedTargetObjects == 1 and not p116 then
        u10.Clone(p114);
        local v117 = p114:Clone();
        v117:SetAttribute("Serial", nil);
        u10.Default = v117;
        u10.SetMode("place", true);
        u96("place");

        return;
    end;

    local v118 = {};

    for _, v in pairs(p116 or u10.lockedTargetObjects) do
        if typeof(v) == "Instance" then
            local Pseudo = v:FindFirstChild("Pseudo");

            if Pseudo then
                Pseudo = Pseudo.Value;
            end;

            if Pseudo then
                local u119 = Pseudo:Clone();
                u119.CanCollide = false;
                u119.CanTouch = false;
                u119.CanQuery = false;
                u119.Transparency = 0;
                u119.CastShadow = false;
                u119.CFrame = v.CFrame;
                u119.Name = "Cloning";

                for i = 1, 5 do
                    local Invisible = u119:FindFirstChild("Invisible");
                    local v120;

                    if Invisible then
                        Invisible:Destroy();
                        v120 = i;
                    else
                        v120 = i;
                    end;
                end;

                Pseudo:GetAttributeChangedSignal("Parent"):Connect(function() -- Line: 924
                    -- upvalues: Pseudo (ref), u119 (copy)
                    if not Pseudo.Parent then
                        u119:Destroy();
                    end;
                end);
                local v121 = u6(u119);
                u119:SetAttribute("Live", v121);
                u119:SetAttribute("Serial", v121);
                u119.Parent = workspace;
                table.insert(v118, u119);
            end;
        end;
    end;

    u10.ResetSelection();

    for _, v in pairs(v118) do
        u10.ToggleSelection(v);
    end;

    u10.SetMode("move");
    u96("move");
end;

UserInputService.InputBegan:Connect(function(p123, p124) -- Line: 955
    -- upvalues: u10 (ref), u96 (copy), UserInputService (copy), u122 (ref), u113 (copy), u14 (copy)
    if p124 then
        return;
    end;

    if p123.KeyCode == Enum.KeyCode.R and not u10.ghostObject then
        local Mode = u10:GetMode();

        if (Mode == "rotate" or Mode == "move") and #u10.lockedTargetObjects > 0 then
            u10.SetMode(Mode == "rotate" and "move" or "rotate");
            u96(u10:GetMode());
        end;
    else
        if p123.KeyCode == Enum.KeyCode.V and (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) and (#u10.lockedTargetObjects > 0 and not u10.ghostObject)) then
            u122(u10.lockedTargetObjects[1]);

            return;
        end;

        local v125 = u10.active and u113[p123.KeyCode];

        if v125 then
            u14[v125]();
        end;
    end;
end);

local function u144() -- Line: 975
    -- upvalues: u10 (ref), u20 (ref), u23 (copy), u19 (copy), SideContainer (copy), LocalPlayer (copy), u122 (ref), u94 (ref), Skillsets (copy), Info (copy), u33 (copy), SideContainerFrame (copy), u13 (copy)
    local u126 = u10.lockedTargetObjects[1];

    if u10:GetMode() == "select" and u126 then
        if u20 ~= u126 then
            u23();
            local PropertyChangedSignal = u126:GetPropertyChangedSignal("Parent");
            table.insert(u19, PropertyChangedSignal:Connect(function() -- Line: 983
                -- upvalues: u126 (copy), u23 (ref)
                if not u126.Parent then
                    u23();
                end;
            end));
            local v127 = SideContainer:Clone();

            for _, descendant in pairs(v127:GetDescendants()) do
                if descendant.Name == "Toggle" then
                    local Parent = descendant.Parent;
                    local string_gsub_ret = string.gsub(Parent.Name, " ", "");
                    descendant.BackgroundColor3 = not u126:GetAttribute(string_gsub_ret) and Color3.fromRGB(255, 87, 87) or Color3.fromRGB(114, 255, 98);

                    if u126:IsA("SpawnLocation") then
                        if Parent.Name == "Destructible" or (Parent.Name == "Fragile" or Parent.Name == "No Attack") then
                            Parent:Destroy();
                        end;
                    elseif Parent.Name == "Checkpoint" then
                        Parent:Destroy();
                    end;

                    if Parent.Parent then
                        Parent.MouseButton1Click:Connect(function() -- Line: 1008
                            -- upvalues: LocalPlayer (ref), u126 (copy), string_gsub_ret (copy), u10 (ref), descendant (copy)
                            shared.sfx({
                                SoundId = "rbxassetid://15675055424",
                                Volume = 0.3,
                                Parent = workspace
                            }):Play();
                            local Communicate = LocalPlayer.Character:FindFirstChild("Communicate");
                            local Attribute = u126:GetAttribute(string_gsub_ret);

                            if not Communicate then
                                return;
                            end;

                            local v128 = {};

                            for _, v in pairs(u10.lockedTargetObjects) do
                                local v129 = {
                                    Serial = v:GetAttribute("Serial")
                                };
                                table.insert(v128, v129);
                                v:SetAttribute(string_gsub_ret, not Attribute);

                                if v:GetAttribute("NoAttack") then
                                    game:GetService("CollectionService"):AddTag(v, "NoAttackPS");
                                else
                                    game:GetService("CollectionService"):RemoveTag(v, "NoAttackPS");
                                end;

                                local _ = string_gsub_ret == "Collision";
                            end;

                            if Attribute then
                                descendant.BackgroundColor3 = Color3.fromRGB(255, 87, 87);
                            else
                                descendant.BackgroundColor3 = Color3.fromRGB(114, 255, 98);
                            end;

                            Communicate:FireServer({
                                Goal = "PS Build",
                                Todo = "Property Change",
                                List = v128,
                                Property = string_gsub_ret,
                                New = not Attribute
                            });
                        end);
                    end;
                elseif descendant.Name == "Clone" then
                    descendant.MouseButton1Click:Connect(function() -- Line: 1054
                        -- upvalues: u122 (ref), u126 (copy)
                        shared.sfx({
                            SoundId = "rbxassetid://15675055424",
                            Volume = 0.3,
                            Parent = workspace
                        }):Play();
                        u122(u126);
                    end);
                elseif descendant.Name == "Shape" then
                    descendant.MouseButton1Click:Connect(function() -- Line: 1064
                        -- upvalues: u94 (ref)
                        shared.sfx({
                            SoundId = "rbxassetid://15675055424",
                            Volume = 0.3,
                            Parent = workspace
                        }):Play();
                        local v130 = {};

                        for _, v in pairs(Enum.PartType:GetEnumItems()) do
                            table.insert(v130, v.Name);
                        end;

                        u94({
                            Title = "Shape",
                            Contents = v130
                        });
                    end);
                elseif descendant.Name == "Material" then
                    descendant.MouseButton1Click:Connect(function() -- Line: 1081
                        -- upvalues: u94 (ref)
                        shared.sfx({
                            SoundId = "rbxassetid://15675055424",
                            Volume = 0.3,
                            Parent = workspace
                        }):Play();
                        local v131 = {};

                        for _, v in pairs(Enum.Material:GetEnumItems()) do
                            table.insert(v131, v.Name);
                        end;

                        u94({
                            Title = "Material",
                            Contents = v131
                        });
                    end);
                elseif descendant.Name == "Light" then
                    descendant.MouseButton1Click:Connect(function() -- Line: 1098
                        -- upvalues: u94 (ref)
                        shared.sfx({
                            SoundId = "rbxassetid://15675055424",
                            Volume = 0.3,
                            Parent = workspace
                        }):Play();
                        u94({
                            Title = "Light",
                            Contents = { {
                                    "Emit Light",
                                    Toggle = true
                                }, {
                                    "Range",
                                    Text = true
                                }, {
                                    "Brightness",
                                    Text = true
                                } }
                        });
                    end);
                elseif descendant.Name == "Text" then
                    descendant.MouseButton1Click:Connect(function() -- Line: 1117
                        -- upvalues: u94 (ref)
                        shared.sfx({
                            SoundId = "rbxassetid://15675055424",
                            Volume = 0.3,
                            Parent = workspace
                        }):Play();
                        u94({
                            Title = "Text Display",
                            Contents = { {
                                    "Text",
                                    Text = true
                                }, {
                                    "Text Font",
                                    Button = true
                                }, {
                                    "Text Color",
                                    Button = true
                                }, {
                                    "Text Transparency",
                                    Text = true
                                }, {
                                    "Text Outline",
                                    Toggle = true
                                } }
                        });
                    end);
                elseif descendant.Name == "Moveset Modifier" then
                    descendant.MouseButton1Click:Connect(function() -- Line: 1137
                        -- upvalues: Skillsets (ref), Info (ref), LocalPlayer (ref), u94 (ref)
                        shared.sfx({
                            SoundId = "rbxassetid://15675055424",
                            Volume = 0.3,
                            Parent = workspace
                        }):Play();
                        local v132 = { {
                                "Random Moveset",
                                Toggle = true
                            }, {
                                "Clear Previous",
                                Toggle = true
                            } };
                        local RemoteFunction = game.ReplicatedStorage:FindFirstChild("RemoteFunction");

                        if RemoteFunction then
                            local v133 = game:GetService("HttpService"):JSONDecode(RemoteFunction:InvokeServer(nil, true));

                            for _, v in pairs(v133) do
                                table.insert(v132, {
                                    v.Name,
                                    Toggle = true
                                });
                            end;
                        end;

                        table.insert(v132, {
                            "Morph",
                            Toggle = true
                        });

                        for i, v in pairs(Skillsets) do
                            if Info:CanGiveMoveset(i, true) then
                                for _, v2 in pairs(v.Base) do
                                    if not Info:WipLocked(LocalPlayer, v2) then
                                        table.insert(v132, {
                                            v2,
                                            Toggle = true
                                        });
                                    end;
                                end;

                                for _, v2 in pairs(v.Ultimate) do
                                    if not Info:WipLocked(LocalPlayer, v2) then
                                        table.insert(v132, {
                                            v2,
                                            Toggle = true
                                        });
                                    end;
                                end;
                            end;
                        end;

                        for _, v in pairs(Info.Vaulted) do
                            table.insert(v132, {
                                v,
                                Toggle = true
                            });
                        end;

                        u94({
                            Title = "Moves",
                            Contents = v132
                        });
                    end);
                elseif descendant.Name == "Mesh" then
                    descendant.MouseButton1Click:Connect(function() -- Line: 1175
                        -- upvalues: u94 (ref)
                        shared.sfx({
                            SoundId = "rbxassetid://15675055424",
                            Volume = 0.3,
                            Parent = workspace
                        }):Play();
                        u94({
                            Title = "Mesh",
                            Contents = { {
                                    "Mesh ID",
                                    Text = true
                                }, {
                                    "Mesh Texture ID",
                                    Text = true
                                } }
                        });
                    end);
                elseif descendant.Name == "Gear Spawner" then
                    descendant.MouseButton1Click:Connect(function() -- Line: 1193
                        -- upvalues: u94 (ref)
                        shared.sfx({
                            SoundId = "rbxassetid://15675055424",
                            Volume = 0.3,
                            Parent = workspace
                        }):Play();
                        local Children2 = game.ReplicatedStorage.Gears:GetChildren();
                        table.sort(Children2, function(p134, p135) -- Line: 1202
                            local string_sub_ret = string.sub(p134.Name, 1, 1);
                            local string_byte_ret = string.byte(string_sub_ret:lower());
                            local string_sub_ret2 = string.sub(p135.Name, 1, 1);

                            return string_byte_ret < string.byte(string_sub_ret2:lower());
                        end);
                        local v136 = { {
                                "Random Gears",
                                Toggle = true,
                                ToolName = "Random Gears"
                            }, {
                                "Clear Previous",
                                Toggle = true,
                                ToolName = "Clear Previous"
                            } };

                        for _, v in pairs(Children2) do
                            local v137 = {
                                separateCapLockedChars(v.Name),
                                Toggle = true,
                                ToolName = v.Name
                            };
                            table.insert(v136, v137);
                        end;

                        u94({
                            Title = "Gears",
                            Contents = v136
                        });
                    end);
                elseif descendant.Name == "Scale" then
                    descendant:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1215
                        -- upvalues: descendant (copy)
                        descendant.Text = descendant.Text:gsub("[^%d%.]", "");
                    end);
                    descendant.FocusLost:Connect(function(p138) -- Line: 1219
                        -- upvalues: LocalPlayer (ref), descendant (copy), u10 (ref)
                        local Communicate = LocalPlayer.Character:FindFirstChild("Communicate");

                        if not tonumber(descendant.Text) then
                            return;
                        end;

                        if tonumber(descendant.Text) == 0 then
                            descendant.Text = 0.0001;
                        end;

                        local v139 = {};

                        for _, v in pairs(u10.lockedTargetObjects) do
                            local v140 = {
                                Serial = v:GetAttribute("Serial")
                            };
                            table.insert(v139, v140);
                        end;

                        local Model = Instance.new("Model");
                        local v141 = {};

                        for _, child in pairs(u10.groupSelectionHolder:GetChildren()) do
                            if child:GetAttribute("Pseudo") then
                                table.insert(v141, child);
                                child.Parent = Model;
                            end;
                        end;

                        Model:ScaleTo((tonumber(descendant.Text)));

                        for _, v in pairs(v141) do
                            v.Parent = u10.groupSelectionHolder;
                        end;

                        Model:Destroy();
                        Communicate:FireServer({
                            Goal = "PS Build",
                            Todo = "Scale Change",
                            List = v139,
                            New = descendant.Text
                        });
                        descendant.Text = "";
                    end);
                elseif descendant.Name == "Transparency" then
                    descendant:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1256
                        -- upvalues: LocalPlayer (ref), descendant (copy), u126 (copy), u10 (ref)
                        local Communicate = LocalPlayer.Character:FindFirstChild("Communicate");

                        if not Communicate then
                            descendant.Text = u126.Transparency;

                            return;
                        end;

                        if not tonumber(descendant.Text) then
                            descendant.Text = u126.Transparency;

                            return;
                        end;

                        if tonumber(descendant.Text) > 1 then
                            descendant.Text = 1;
                        end;

                        local v142 = {};

                        for _, v in pairs(u10.lockedTargetObjects) do
                            local v143 = {
                                Serial = v:GetAttribute("Serial")
                            };
                            table.insert(v142, v143);
                            v:SetAttribute("Transparency", descendant.Text);
                            v.Transparency = descendant.Text;
                        end;

                        Communicate:FireServer({
                            Goal = "PS Build",
                            Todo = "Property Change",
                            Property = "Transparency",
                            List = v142,
                            New = descendant.Text
                        });
                    end);
                elseif descendant.Name == "Color" then
                    descendant.MouseButton1Click:Connect(function() -- Line: 1282
                        -- upvalues: u33 (ref), u126 (copy)
                        shared.sfx({
                            SoundId = "rbxassetid://15675055424",
                            Volume = 0.3,
                            Parent = workspace
                        }):Play();
                        u33(u126);
                    end);
                end;
            end;

            local ScrollingFrame2 = v127.ScrollingFrame;
            ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, ScrollingFrame2.UIListLayout.AbsoluteContentSize.Y);
            ScrollingFrame2.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() -- Line: 1295
                -- upvalues: ScrollingFrame2 (copy)
                ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, ScrollingFrame2.UIListLayout.AbsoluteContentSize.Y);
            end);
            v127.Position = UDim2.new(1.5, 0, 0.5, 0);
            v127.Parent = SideContainerFrame;
            v127:TweenPosition(UDim2.new(0.5, 0, 0.5, 0), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.75, true);
            table.insert(u13, v127);
            shared.sfx({
                Volume = 0.3,
                SoundId = ({ "rbxassetid://15675028888", "rbxassetid://15675024286", "rbxassetid://15674975792" })[math.random(1, 3)],
                Parent = workspace
            }):Play();
            u20 = u126;
        end;
    else
        u20 = nil;
        u23();
    end;
end;

local u145 = false;

function shared.buildmode() -- Line: 1321
    -- upvalues: u10 (ref), u144 (copy), script_Parent (copy), u145 (ref), LocalPlayer (copy), u24 (ref)
    local v146 = u10.Activate(u144);
    u10.SetGridSize(4);
    u10.SetAngleSnap(5);
    u10.SetMoveSnap(0);
    u10.SetResizeSnap(0.25);
    v146.Orientation = Vector3.new(0, -67.499, 0);
    script_Parent.Enabled = true;

    if not u145 then
        if not shared.ismobile then
            shared.repfire({
                Effect = "Notification",
                Title = "INFO",
                Duration = 5,
                Text = string.format("Hold left control to multi select\n•ᴗ•")
            });
        end;

        u145 = true;
        LocalPlayer:GetAttributeChangedSignal("SaveBuildCD"):Connect(function() -- Line: 1339
            -- upvalues: u24 (ref)
            u24 = tick();
        end);
    end;
end;

function shared.nobuildmode() -- Line: 1345
    -- upvalues: script_Parent (copy), u10 (ref), u18 (ref)
    script_Parent.Enabled = false;
    u10.ResetSelection();
    u10.Deactivate();

    if u18 then
        u18.Frame.BackgroundTransparency = 0.7;
        u18.Frame.BackgroundColor3 = Color3.new(0, 0, 0);
    end;
end;

LocalPlayer.CharacterAdded:Connect(shared.nobuildmode);

for _, v in pairs({ SideContainerFrame, MenuContainer.SideContainerFrameTwo, MenuContainer.SideContainerFrameThree }) do
    local function v147() -- Line: 1358
        -- upvalues: v (copy)
        if #v:GetChildren() == 0 then
            v.Visible = false;

            return;
        end;

        v.Visible = true;
    end;

    v.ChildAdded:Connect(v147);
    v.ChildRemoved:Connect(v147);

    if #v:GetChildren() == 0 then
        v.Visible = false;
    else
        v.Visible = true;
    end;
end;

u10.PartCreated:Connect(function(p148, p149, p150) -- Line: 1371
    -- upvalues: LocalPlayer (copy), u6 (copy), u10 (ref)
    if p148:GetAttribute("Prefab") then
        return p148:SetAttribute("Created", true);
    end;

    local Communicate = LocalPlayer.Character.Communicate;
    local v151 = p149 or u6(p148);
    local v152 = {
        Goal = "PS Build",
        Todo = "Place",
        Class = p148.ClassName,
        Properties = p148:GetAttributes(),
        Size = p148.Size
    };
    local v153;

    if p148:IsA("Part") then
        v153 = p148.Shape or nil;
    else
        v153 = nil;
    end;

    v152.Shape = v153;
    v152.Serial = v151;
    v152.Transparency = p148:GetAttribute("Transparency");
    v152.Material = p148.Material;
    v152.Color = p148.Color;
    v152.CFrame = p150 or u10.currentGoal;
    Communicate:FireServer(v152);
    p148:SetAttribute("Serial", v151);
end);
u10.PartRemoved:Connect(function(p154) -- Line: 1393
    -- upvalues: LocalPlayer (copy), u6 (copy)
    local Communicate = LocalPlayer.Character.Communicate;
    local v155 = p154:GetAttribute("Serial") or u6(p154);

    if v155 then
        Communicate:FireServer({
            Goal = "PS Build",
            Todo = "Delete",
            Serial = v155
        });
        shared.sfx({
            SoundId = "rbxassetid://15675075163",
            Volume = 0.2,
            CFrame = p154.CFrame
        }):Play();
    end;
end);
local u156 = 0;
u10.PartChanged:Connect(function(p157, p158, p159) -- Line: 1412
    -- upvalues: u156 (ref), LocalPlayer (copy)
    if not p159 and tick() - u156 < 0.1 then
        return;
    end;

    u156 = tick();
    local Communicate = LocalPlayer.Character.Communicate;
    local v160 = {};

    for _, v in pairs(p157) do
        local v161 = {
            Serial = v:GetAttribute("Serial"),
            Size = v.Size,
            CFrame = v.CFrame
        };
        table.insert(v160, v161);
    end;

    Communicate:FireServer({
        Goal = "PS Build",
        Todo = "Resize",
        List = v160
    });
end);