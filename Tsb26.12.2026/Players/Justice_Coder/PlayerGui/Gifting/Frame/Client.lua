-- LocalScript: Client
-- Path: Players/Justice_Coder/PlayerGui/Gifting/Frame/Client

-- Decompiled with Potassium's decompiler.

local LocalPlayer = game.Players.LocalPlayer;
local script_Frame = script.Frame;
local script_ImageButton = script.ImageButton;
local MarketplaceService = game:GetService("MarketplaceService");
local TweenService = game:GetService("TweenService");
local ScrollingFrame = script.Parent.ScrollingFrame;
local ScrollingFrame2 = script.Parent.ReceiverMagic.Receiver.ScrollingFrame;
local script_Parent = script.Parent;
local u1 = false;
local Info = require(game.ReplicatedStorage.Info);
local u2 = {};
local GiftableGamepasses = Info.GiftableGamepasses;
ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, ScrollingFrame.UIGridLayout.AbsoluteContentSize.Y);
ScrollingFrame.UIGridLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() -- Line: 17
    -- upvalues: ScrollingFrame (copy)
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, ScrollingFrame.UIGridLayout.AbsoluteContentSize.Y);
end);
local Receiver = script_Parent.ReceiverMagic.Receiver;
Receiver:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 25
    -- upvalues: TweenService (copy), script_Parent (copy), Receiver (copy)
    TweenService:Create(script_Parent, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
        Position = UDim2.new(Receiver.Visible and 0.599 or 0.5, 0, 0.5, 0)
    }):Play();
end);
MarketplaceService.PromptProductPurchaseFinished:Connect(function(p3) -- Line: 31
    -- upvalues: LocalPlayer (copy), u1 (ref)
    if p3 == LocalPlayer.UserId then
        u1 = false;
    end;
end);
local u4 = {};

local function iterPageItems(u5) -- Line: 38
    return coroutine.wrap(function() -- Line: 39
        -- upvalues: u5 (copy)
        local v6 = 1;

        while true do
            for _, v in ipairs(u5:GetCurrentPage()) do
                coroutine.yield(v, v6);
            end;

            if u5.IsFinished then
                return;
            end;

            u5:AdvanceToNextPageAsync();
            v6 = v6 + 1;
        end;
    end);
end;

pcall(function() -- Line: 54
    -- upvalues: LocalPlayer (copy), u4 (copy)
    local FriendsAsync = game:GetService("Players"):GetFriendsAsync(LocalPlayer.UserId);

    for _, v in pairs(game:GetService("Players"):GetPlayers()) do
        if v ~= LocalPlayer then
            table.insert(u4, { v.Name, v.DisplayName, v.UserId });
        end;
    end;

    local v7 = {};

    for i, _ in coroutine.wrap(function() -- Line: 39
        -- upvalues: FriendsAsync (copy)
        local v8 = 1;

        while true do
            for _, v in ipairs(FriendsAsync:GetCurrentPage()) do
                coroutine.yield(v, v8);
            end;

            if FriendsAsync.IsFinished then
                return;
            end;

            FriendsAsync:AdvanceToNextPageAsync();
            v8 = v8 + 1;
        end;
    end) do
        table.insert(v7, i.Id);

        if i.IsOnline or math.random(1, 5) == 1 then
            table.insert(u4, { i.Username, i.DisplayName, i.Id });
        end;
    end;

    shared.friends = v7;
end);
local u9 = nil;

local function u18(u10, u11, p12, p13, p14, u15) -- Line: 73
    -- upvalues: MarketplaceService (copy), script_Frame (copy), ScrollingFrame (copy), LocalPlayer (copy), u9 (ref), script_Parent (copy), TweenService (copy), u2 (ref)
    local u16 = nil;
    pcall(function() -- Line: 75
        -- upvalues: u16 (ref), MarketplaceService (ref), u10 (copy), u11 (copy)
        u16 = MarketplaceService:GetProductInfo(u10, u11 and Enum.InfoType.Product or Enum.InfoType.GamePass);
    end);

    if not (u16 and (u16.Name and (not p12 or p12()))) then
        return;
    end;

    local u17 = script_Frame:Clone();
    u17.ImageLabel.Image = p13 or "rbxassetid://" .. u16.IconImageAssetId;
    u17.TextLabel.Text = p14 or u16.Name:upper():gsub(" RANDOM EMOTES", " EMOTES"):gsub(" SPINS", " COSMETICS");
    u17.ImageLabel.ImageColor3 = Color3.new(0.2, 0.2, 0.2);
    u17.TextLabel.TextLabel.Text = (u16.PriceInRobux or "N/A") .. " ROBUX";
    u17.Parent = ScrollingFrame;
    u17.Btn.MouseButton1Click:Connect(function() -- Line: 89
        -- upvalues: u15 (copy), MarketplaceService (ref), LocalPlayer (ref), u10 (copy), u9 (ref), u17 (copy), script_Parent (ref), TweenService (ref), u2 (ref)
        if u15 then
            MarketplaceService:PromptProductPurchase(LocalPlayer, u10);

            return;
        end;

        if u9 and u9 == u17 then
            return;
        end;

        if u9 and not u9.Parent then
            u9 = nil;
        end;

        if not script_Parent.ReceiverMagic.Receiver.Visible then
            shared.sfx({
                SoundId = "rbxassetid://10066914500",
                Volume = 0.5,
                Parent = workspace
            }):Play();
            script_Parent.ReceiverMagic.Receiver.Position = UDim2.new(1.5, 0, 0.5, 0);
            TweenService:Create(script_Parent.ReceiverMagic.Receiver, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                Position = UDim2.new(0.5, 0, 0.5, 0)
            }):Play();
        end;

        script_Parent.ReceiverMagic.Receiver.Visible = true;
        u2.Gamepass = u10;
        shared.sfx({
            SoundId = "rbxassetid://6895079853",
            Volume = 0.5,
            Parent = workspace
        }):Play();

        if u9 then
            TweenService:Create(u9.ImageLabel, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ImageColor3 = Color3.new(0.2, 0.2, 0.2)
            }):Play();
        end;

        u9 = u17;
        TweenService:Create(u17.ImageLabel, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageColor3 = Color3.new(1, 1, 1)
        }):Play();
    end);
end;

local u19 = 0;
local u20 = false;
local u21 = nil;
local Send = script_Parent.Send;
local u22 = {
    Text = Send.Text,
    Position = Send.Position
};
local Text = script_Parent.TextLabel.Text;
local u23 = {};

local function clearcards() -- Line: 144
    -- upvalues: ScrollingFrame (copy)
    for _, child in pairs(ScrollingFrame:GetChildren()) do
        if child:IsA("Frame") then
            child:Destroy();
        end;
    end;
end;

local function card(p24, p25, p26, p27) -- Line: 152
    -- upvalues: script_Frame (copy), ScrollingFrame (copy)
    local v28 = script_Frame:Clone();
    v28.ImageLabel.Image = p24;
    v28.ImageLabel.ImageColor3 = Color3.new(0.2, 0.2, 0.2);
    v28.TextLabel.Text = p25;
    v28.TextLabel.TextLabel.Text = p26;
    v28.LayoutOrder = p27;
    v28.Parent = ScrollingFrame;

    return v28;
end;

local function fishing(...) -- Line: 163
    local Fishing = game.ReplicatedStorage:FindFirstChild("Fishing");

    if Fishing then
        Fishing = Fishing:FindFirstChild("FishingRemote");
    end;

    if Fishing then
        Fishing:FireServer(...);
    end;
end;

local function click() -- Line: 171
    shared.sfx({
        SoundId = "rbxassetid://6895079853",
        Volume = 0.5,
        Parent = workspace
    }):Play();
end;

local function shade(p29, p30) -- Line: 179
    -- upvalues: TweenService (copy)
    TweenService:Create(p29.ImageLabel, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ImageColor3 = Color3.new(p30, p30, p30)
    }):Play();
end;

local function freebuttons(p31) -- Line: 185
    -- upvalues: u19 (ref), clearcards (copy), ScrollingFrame (copy), Info (copy), u23 (copy), script_Frame (copy), MarketplaceService (copy), u20 (ref), u21 (ref), shade (copy), Send (copy), TweenService (copy)
    u19 = u19 + 1;
    clearcards();
    ScrollingFrame.CanvasPosition = Vector2.zero;

    for i, v in ipairs(Info.Limited) do
        local v32 = table.find(p31, v.Name) ~= nil;
        local v33 = v.Image and "rbxassetid://" .. v.Image or (u23[v.ID] or "");
        local v34 = v.Name:upper();
        local u35 = script_Frame:Clone();
        u35.ImageLabel.Image = v33;
        u35.ImageLabel.ImageColor3 = Color3.new(0.2, 0.2, 0.2);
        u35.TextLabel.Text = v34;
        u35.TextLabel.TextLabel.Text = v32 and "FREE" or "OWNED";
        u35.LayoutOrder = (v32 and 0 or 1000) - i;
        u35.Parent = ScrollingFrame;

        if not (v.Image or u23[v.ID]) then
            task.spawn(function() -- Line: 193
                -- upvalues: MarketplaceService (ref), v (copy), u23 (ref), u35 (copy)
                local success, result = pcall(MarketplaceService.GetProductInfo, MarketplaceService, v.ID, Enum.InfoType.Product);

                if success and (result and result.IconImageAssetId) then
                    u23[v.ID] = "rbxassetid://" .. result.IconImageAssetId;
                    u35.ImageLabel.Image = u23[v.ID];
                end;
            end);
        end;

        if v32 then
            u35.ImageLabel.ImageColor3 = Color3.new(0.5, 0.5, 0.5);
            u35.Btn.MouseButton1Click:Connect(function() -- Line: 203
                -- upvalues: u20 (ref), u21 (ref), u35 (copy), shade (ref), v (copy), Send (ref), TweenService (ref)
                if not (u20 and (not u21 or u21.card ~= u35)) then
                    return;
                end;

                shared.sfx({
                    SoundId = "rbxassetid://6895079853",
                    Volume = 0.5,
                    Parent = workspace
                }):Play();

                if u21 then
                    shade(u21.card, 0.5);
                end;

                u21 = {
                    card = u35,
                    name = v.Name
                };
                shade(u35, 1);
                Send.Text = "CLAIM " .. v.Name:upper();

                if not Send.Visible then
                    Send.Size = UDim2.new(0, 0, 0.094, 0);
                    Send.Visible = true;
                    TweenService:Create(Send, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                        TextTransparency = 0,
                        Size = UDim2.new(1, 0, 0.094, 0)
                    }):Play();
                end;
            end);
        else
            u35.TextLabel.TextTransparency = 0.5;
            u35.TextLabel.TextLabel.TextTransparency = 0.5;
        end;
    end;
end;

local function u46() -- Line: 230
    -- upvalues: u20 (ref), u19 (ref), LocalPlayer (copy), GiftableGamepasses (copy), Info (copy), clearcards (copy), script_Frame (copy), ScrollingFrame (copy), fishing (copy), u18 (copy)
    if u20 then
        return;
    end;

    u19 = u19 + 1;
    local u36 = u19;

    local function v37() -- Line: 236
        -- upvalues: u19 (ref), u36 (copy)
        return u19 == u36;
    end;

    local v38 = LocalPlayer:GetAttribute("CanBuyRandom") ~= true;
    local v39 = {};

    for i, v in pairs(GiftableGamepasses) do
        if not (v38 and Info:IsEmoteProduct(i)) then
            table.insert(v39, {
                gamepassid = i,
                giftid = v[1],
                order = v[2],
                devproduct = v[3]
            });
        end;
    end;

    if not v38 then
        for i, v in pairs(Info.CosmeticProducts) do
            table.insert(v39, {
                devproduct = true,
                gamepassid = v.id,
                giftid = v.id,
                order = 11 + i
            });
        end;
    end;

    for i, v in pairs(Info.TierProducts) do
        table.insert(v39, {
            devproduct = true,
            icon = "rbxassetid://72132610768980",
            gamepassid = v.id,
            giftid = v.id,
            order = 14 + i / 10,
            title = v.count .. (v.count > 1 and " PASS TIERS" or " PASS TIER")
        });
    end;

    local HalloweenEvent = game.ReplicatedStorage:FindFirstChild("HalloweenEvent");
    local v40;

    if HalloweenEvent then
        v40 = tonumber(HalloweenEvent:GetAttribute("ShopRobuxProduct"));
    else
        v40 = HalloweenEvent;
    end;

    if not (v38 or (not v40 or v40 <= 0)) then
        table.insert(v39, {
            order = 0.5,
            devproduct = true,
            icon = "rbxassetid://80263210380941",
            title = "HALLOWEEN ITEM",
            gamepassid = v40,
            giftid = v40
        });
    end;

    local Config = require(game.ReplicatedStorage:WaitForChild("ChristmasShop"):WaitForChild("Config"));

    if not (v38 or (Config.RobuxProduct <= 0 or Config.Open ~= true and not game:GetService("RunService"):IsStudio())) then
        table.insert(v39, {
            order = 0.5,
            devproduct = true,
            icon = "rbxassetid://121042884301760",
            title = "CHRISTMAS PRESENT",
            gamepassid = Config.RobuxProduct,
            giftid = Config.RobuxProduct
        });
    end;

    local v41;

    if HalloweenEvent then
        v41 = tonumber(HalloweenEvent:GetAttribute("CandyRainProduct"));
    else
        v41 = HalloweenEvent;
    end;

    if v41 and (v41 > 0 and HalloweenEvent:GetAttribute("CandyRainOpen")) then
        table.insert(v39, {
            order = 0.6,
            devproduct = true,
            icon = "rbxassetid://129829541801922",
            title = "CANDY RAIN",
            direct = true,
            gamepassid = v41,
            giftid = v41
        });
    end;

    local GingerbreadDrops = game.ReplicatedStorage:FindFirstChild("GingerbreadDrops");

    if GingerbreadDrops then
        GingerbreadDrops = GingerbreadDrops:GetAttribute("RainProduct");
    end;

    if GingerbreadDrops then
        table.insert(v39, {
            order = 0.6,
            devproduct = true,
            icon = "rbxassetid://81688647692409",
            title = "GINGERBREAD RAIN",
            direct = true,
            gamepassid = GingerbreadDrops,
            giftid = GingerbreadDrops
        });
    end;

    local Attribute = workspace:GetAttribute("Limited");

    if Attribute then
        local v42 = game:GetService("HttpService"):JSONDecode(Attribute);

        for i, v in pairs(v42.items) do
            table.insert(v39, {
                devproduct = true,
                gamepassid = v.ID,
                giftid = v.ID,
                order = 14 + i
            });
        end;
    end;

    clearcards();

    if (LocalPlayer:GetAttribute("FreeLimited") or 0) > 0 then
        local v43 = script_Frame:Clone();
        v43.ImageLabel.Image = "rbxassetid://121042884301760";
        v43.ImageLabel.ImageColor3 = Color3.new(0.2, 0.2, 0.2);
        v43.TextLabel.Text = "LIMITED EMOTE";
        v43.TextLabel.TextLabel.Text = "FREE";
        v43.LayoutOrder = -1;
        v43.Parent = ScrollingFrame;
        v43.Btn.MouseButton1Click:Connect(function() -- Line: 335
            -- upvalues: fishing (ref)
            shared.sfx({
                SoundId = "rbxassetid://6895079853",
                Volume = 0.5,
                Parent = workspace
            }):Play();
            fishing("claim");
        end);
    end;

    table.sort(v39, function(p44, p45) -- Line: 341
        return p45.order > p44.order;
    end);

    for _, v in pairs(v39) do
        if u19 ~= u36 then
            return;
        end;

        u18(v.gamepassid, v.devproduct, v37, v.icon, v.title, v.direct);
    end;
end;

workspace:GetAttributeChangedSignal("Limited"):Connect(u46);
LocalPlayer:GetAttributeChangedSignal("FreeLimited"):Connect(u46);
LocalPlayer:GetAttributeChangedSignal("CanBuyRandom"):Connect(u46);

if game.ReplicatedStorage:FindFirstChild("HalloweenEvent") then
    game.ReplicatedStorage.HalloweenEvent:GetAttributeChangedSignal("ShopRobuxProduct"):Connect(u46);
end;

u46();
local u47 = "rbxthumb://type=AvatarHeadShot&id=1001242712&w=420&h=420";
pcall(function() -- Line: 364
    -- upvalues: u47 (ref)
    u47 = game.Players:GetUserThumbnailAsync(1001242712, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420);
end);
local u48 = {};
local u49 = nil;

local function u52(u50) -- Line: 369
    -- upvalues: script_ImageButton (copy), u47 (ref), u49 (ref), TweenService (copy), script_Parent (copy), u2 (ref), ScrollingFrame2 (copy), u48 (copy)
    local u51 = script_ImageButton:Clone();
    u51.Avatar.Image = string.gsub(u47, 1001242712, u50[3]);
    u51.Avatar.ImageColor3 = Color3.new(0.2, 0.2, 0.2);
    u51.TextLabel.Text = u50[2];
    u51.TextLabel.TextLabel.Text = string.format("(@%s)", u50[1]);
    u51.MouseButton1Click:Connect(function() -- Line: 375
        -- upvalues: u49 (ref), u51 (copy), TweenService (ref), script_Parent (ref), u2 (ref), u50 (copy)
        if u49 and u49 == u51 then
            return;
        end;

        if u49 then
            TweenService:Create(u49.Avatar, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ImageColor3 = Color3.new(0.2, 0.2, 0.2)
            }):Play();
            TweenService:Create(u49, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 1
            }):Play();
        end;

        shared.sfx({
            SoundId = "rbxassetid://6895079853",
            Volume = 0.5,
            Parent = workspace
        }):Play();

        if not script_Parent.Send.Visible then
            script_Parent.Send.Size = UDim2.new(0, 0, 0.094, 0);
            script_Parent.Send.TextTransparency = 1.75;
            TweenService:Create(script_Parent.Send, TweenInfo.new(0.62, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                TextTransparency = 0,
                Size = UDim2.new(1.552, 0, 0.094, 0)
            }):Play();
            shared.sfx({
                SoundId = "rbxassetid://9114157527",
                PlaybackSpeed = 1.6,
                Volume = 0.3,
                Parent = workspace
            }):Play();
        end;

        u2.Receiver = u50[3];
        script_Parent.Send.Visible = true;
        u49 = u51;
        TweenService:Create(u51, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 0.75
        }):Play();
        TweenService:Create(u51.Avatar, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageColor3 = Color3.new(1, 1, 1)
        }):Play();
    end);
    u51.Parent = ScrollingFrame2;
    table.insert(u48, u51);

    return u51;
end;

local u53 = 500;

local function v54() -- Line: 430
    -- upvalues: ScrollingFrame2 (copy), u53 (ref)
    local Y = ScrollingFrame2.UIListLayout.AbsoluteContentSize.Y;

    if u53 < Y then
        u53 = Y;
    end;

    local math_max_ret = math.max(Y, u53);
    ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, math_max_ret);
end;

local Y = ScrollingFrame2.UIListLayout.AbsoluteContentSize.Y;

if u53 < Y then
    u53 = Y;
end;

local math_max_ret = math.max(Y, u53);
ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, math_max_ret);
ScrollingFrame2.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(v54);
local u55 = {};
local u56 = false;

local function u57() -- Line: 444
    -- upvalues: u56 (ref), u4 (copy), u55 (copy), u52 (copy)
    if u56 then
        return;
    end;

    u56 = true;

    for _, v in pairs(u4) do
        if not u55[v[3]] then
            u55[v[3]] = true;
            u52(v);
        end;
    end;
end;

local function u60(p58, p59) -- Line: 455
    local string_lower_ret = string.lower(p58.Name);
    local string_len_ret = string.len(p59);

    if string.sub(string_lower_ret, 1, string_len_ret) ~= string.lower(p59) then
        local string_lower_ret2 = string.lower(p58.DisplayName);
        local string_len_ret2 = string.len(p59);

        if string.sub(string_lower_ret2, 1, string_len_ret2) ~= string.lower(p59) then
            return;
        end;
    end;

    return true;
end;

local TextBox = ScrollingFrame2.Parent.TextBox;
local u61 = 0;

local function u64(p62) -- Line: 464
    -- upvalues: ScrollingFrame2 (copy), u48 (copy), u49 (ref), TweenService (copy), u60 (copy)
    ScrollingFrame2.CanvasPosition = Vector2.new(0, 0);
    local v63 = 1;

    if p62 == "" then
        for i, v in pairs(u48) do
            if v.Parent then
                if u49 ~= v then
                    v.BackgroundTransparency = 0;
                    TweenService:Create(v, TweenInfo.new(v63 * 0.15 + 0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        BackgroundTransparency = 1
                    }):Play();
                end;

                v.Visible = true;
                v63 = v63 + 1;
            else
                u48[i] = nil;
            end;
        end;

        shared.sfx({
            SoundId = "rbxassetid://9114642939",
            Volume = 0.15,
            Parent = workspace
        }):Play();

        return;
    end;

    for i, v in pairs(u48) do
        if v.Parent then
            if u60({
                Name = string.sub(v.TextLabel.TextLabel.Text, 3, #v.TextLabel.TextLabel.Text - 1),
                DisplayName = v.TextLabel.Text
            }, p62) or v == u49 then
                if u49 ~= v then
                    v.BackgroundTransparency = 0;
                    TweenService:Create(v, TweenInfo.new(v63 * 0.15 + 0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        BackgroundTransparency = 1
                    }):Play();
                end;

                v.Visible = true;
                v63 = v63 + 1;
            else
                v.Visible = false;
            end;
        else
            u48[i] = nil;
        end;
    end;

    if v63 > 1 then
        shared.sfx({
            SoundId = "rbxassetid://9114642939",
            Volume = 0.15,
            Parent = workspace
        }):Play();
    end;
end;

script_Parent.Send.MouseButton1Click:Connect(function() -- Line: 527
    -- upvalues: u20 (ref), u21 (ref), fishing (copy), script_Parent (copy), LocalPlayer (copy), u2 (ref)
    shared.sfx({
        SoundId = "rbxassetid://6895079853",
        Volume = 0.5,
        Parent = workspace
    }):Play();

    if u20 then
        if u21 then
            fishing("claim", u21.name);
        end;

        script_Parent.Visible = false;

        return;
    end;

    local Character = LocalPlayer.Character;

    if not Character then
        return;
    end;

    local Communicate = Character:FindFirstChild("Communicate");

    if not Communicate then
        return;
    end;

    Communicate:FireServer({
        Goal = "Gift Gamepass",
        GiftData = u2
    });
    script_Parent.Visible = false;
end);
script_Parent:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 554
    -- upvalues: script_Parent (copy), u20 (ref), u21 (ref), Send (copy), u22 (copy), Text (copy), u46 (copy), u2 (ref), TweenService (copy), u49 (ref), u9 (ref)
    if not script_Parent.Visible then
        if u20 then
            u20 = false;
            u21 = nil;
            Send.Text = u22.Text;
            Send.Position = u22.Position;
            script_Parent.TextLabel.Text = Text;
            task.spawn(u46);
        end;

        script_Parent.ReceiverMagic.Receiver.Visible = false;
        script_Parent.Send.Visible = false;
        u2 = {};
        TweenService:Create(script_Parent.Send, TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Size = UDim2.new(0, 0, 0.094, 0)
        }):Play();
        TweenService:Create(script_Parent, TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }):Play();
        TweenService:Create(script_Parent.ReceiverMagic.Receiver, TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }):Play();

        if u49 then
            TweenService:Create(u49.Avatar, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ImageColor3 = Color3.new(0.2, 0.2, 0.2)
            }):Play();
            TweenService:Create(u49, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 1
            }):Play();
            u49 = nil;
        end;

        if u9 then
            TweenService:Create(u9.ImageLabel, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ImageColor3 = Color3.new(0.2, 0.2, 0.2)
            }):Play();
            u9 = nil;
        end;
    end;
end);
TextBox.Focused:Connect(function() -- Line: 600
    shared.sfx({
        SoundId = "rbxassetid://6052548458",
        Volume = 0.2,
        Parent = workspace
    }):Play();
end);
TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 608
    -- upvalues: u61 (ref), TextBox (copy), u55 (copy), LocalPlayer (copy), u52 (copy), u64 (copy)
    u61 = tick();
    shared.sfx({
        SoundId = "rbxassetid://147982968",
        Volume = 0.2,
        PlaybackSpeed = 2,
        Parent = workspace
    }):Play();
    task.delay(0.3, function() -- Line: 618
        -- upvalues: u61 (ref), TextBox (ref), u55 (ref), LocalPlayer (ref), u52 (ref), u64 (ref)
        if tick() - u61 > 0.3 then
            local u65 = nil;
            pcall(function() -- Line: 621
                -- upvalues: TextBox (ref), u55 (ref), LocalPlayer (ref), u52 (ref), u65 (ref)
                local UserIdFromNameAsync = game.Players:GetUserIdFromNameAsync(TextBox.Text);
                local v66 = UserIdFromNameAsync and game:GetService("UserService"):GetUserInfosByUserIdsAsync({ UserIdFromNameAsync })[1];

                if v66 then
                    local v67 = { v66.Username, v66.DisplayName, v66.Id };

                    if not u55[v67[3]] and v67[3] ~= LocalPlayer.UserId then
                        u55[v67[3]] = true;
                        u52(v67);
                        u65 = v67[1];
                    end;
                end;
            end);
            u64(u65 or TextBox.Text);
        end;
    end);
end);
TextBox.Visible = true;
TextBox.Parent.Frame.Visible = true;
game.Players.PlayerAdded:Connect(function(u68) -- Line: 646
    -- upvalues: u55 (copy), LocalPlayer (copy), u52 (copy), u49 (ref), u48 (copy)
    local u69 = { u68.Name, u68.DisplayName, u68.UserId };

    if not u55[u69[3]] and u69[3] ~= LocalPlayer.UserId then
        u55[u69[3]] = true;
        local u70 = u52(u69);
        u68:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 653
            -- upvalues: u68 (copy), u49 (ref), u70 (copy), u48 (ref), u55 (ref), u69 (copy)
            if not u68.Parent then
                if u49 == u70 then
                    u49 = nil;
                end;

                table.remove(u48, table.find(u48, u70));
                u70:Destroy();
                u55[u69[3]] = nil;
            end;
        end);
    end;
end);
task.spawn(function() -- Line: 666
    -- upvalues: LocalPlayer (copy), u20 (ref), u21 (ref), u9 (ref), u2 (ref), script_Parent (copy), Send (copy), u22 (copy), freebuttons (copy), Info (copy)
    local Fishing = game.ReplicatedStorage:WaitForChild("Fishing", 30);

    if Fishing then
        Fishing = Fishing:WaitForChild("FishingRemote", 30);
    end;

    if not Fishing then
        return;
    end;

    Fishing.OnClientEvent:Connect(function(p71, p72, p73) -- Line: 672
        -- upvalues: LocalPlayer (ref), u20 (ref), u21 (ref), u9 (ref), u2 (ref), script_Parent (ref), Send (ref), u22 (ref), freebuttons (ref), Info (ref)
        if p71 ~= LocalPlayer or (p72 ~= "pick" or (type(p73) ~= "table" or not LocalPlayer.Character)) then
            return;
        end;

        u20 = true;
        u21 = nil;
        u9 = nil;
        u2 = {};
        script_Parent.ReceiverMagic.Receiver.Visible = false;
        Send.Visible = false;
        Send.Position = UDim2.new(0.5, 0, u22.Position.Y.Scale, u22.Position.Y.Offset);
        script_Parent.TextLabel.Text = "PICK A FREE LIMITED EMOTE";
        freebuttons(p73);

        if not script_Parent.Visible then
            pcall(Info.hideGUI, script.Parent.Parent);
            shared.virtualcursor(script.Parent.Parent);
            script_Parent.Visible = true;
        end;
    end);
end);

function shared.giftgui() -- Line: 693
    -- upvalues: u57 (copy), script_Parent (copy), Info (copy)
    u57();

    if not script_Parent.Visible then
        Info.hideGUI(script.Parent.Parent);
        shared.virtualcursor(script.Parent.Parent);
    end;

    script_Parent.Visible = not script_Parent.Visible;
end;