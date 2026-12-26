-- LocalScript: client
-- Path: Players/Justice_Coder/PlayerGui/Notifications/NotificationFrame/client

-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;

if game:GetService("UserInputService").TouchEnabled then
    script_Parent.Parent.ScreenInsets = Enum.ScreenInsets.None;
end;

local script_Frame = script.Frame;
script_Frame.Parent = nil;
local TweenService = game:GetService("TweenService");
local Quad = Enum.EasingStyle.Quad;
local Out = Enum.EasingDirection.Out;
local u1 = {};

local function u8(p2, p3, p4) -- Line: 17
    -- upvalues: u1 (ref), TweenService (copy), Quad (copy), Out (copy)
    local v5 = 0;

    for i = #u1, 1, -1 do
        local v6 = u1[i];
        local _ = u1[i + 1];
        v5 = v5 - ((v6.Object:GetAttribute("TargetH") or v6.Object.Size.Y.Offset) + 4);
        local v7;

        if p2 then
            if p2 == i then
                return v5;
            end;

            v7 = i;
        elseif p3 then
            v6.Object.Position = UDim2.new(0, 0, 1, v5);
            v7 = i;
        else
            TweenService:Create(v6.Object, TweenInfo.new(0.5, Quad, Out), {
                Position = UDim2.new(0, 0, 1, v5)
            }):Play();
            v7 = i;
        end;
    end;
end;

local function u13(p9) -- Line: 43
    local v10 = { 64, 78, 92 };
    local v11 = v10[1];
    local math_abs_ret = math.abs(p9 - v10[1]);

    for i = 2, #v10 do
        local math_abs_ret2 = math.abs(p9 - v10[i]);
        local v12;

        if math_abs_ret2 < math_abs_ret then
            v11 = v10[i];
            math_abs_ret = math_abs_ret2;
            v12 = i;
        else
            v12 = i;
        end;
    end;

    return v11;
end;

function shared.createNotification(u14) -- Line: 59
    -- upvalues: u1 (ref), TweenService (copy), Quad (copy), Out (copy), script_Frame (copy), script_Parent (copy), u8 (copy), u13 (copy)
    local v15 = true;

    if u14.Stack then
        for _, v in pairs(u1) do
            if v.Text == u14.Text or (v.Text == u14.Message or u14.ID and v.ID == u14.ID) then
                v15 = false;

                if v.Bind then
                    v.Bind:SetAttribute("Extend", u14.Duration / 2 + math.random() / 100);
                end;

                v.Object.Notification.NotificationText.Text = u14.Message or u14.Text;
                v.Object.BackgroundTransparency = 0.8;
                TweenService:Create(v.Object, TweenInfo.new(0.5, Quad, Out), {
                    BackgroundTransparency = 1
                }):Play();
                local Glow = v.Object.Notification.FrameGlow.Glow;
                Glow.ImageTransparency = 0.3;
                TweenService:Create(Glow, TweenInfo.new(3, Quad, Out), {
                    ImageTransparency = 1
                }):Play();
                TweenService:Create(Glow.Parent.SubtleGlow, TweenInfo.new(0, Quad, Out), {
                    ImageTransparency = 1
                }):Play();
            end;
        end;

        if not v15 then
            shared.sfx({
                SoundId = "rbxassetid://87519554692663",
                Volume = 0.5,
                Parent = game.Players.LocalPlayer.PlayerGui
            }):Play();
        end;
    end;

    if not v15 then
        return;
    end;

    local u16 = script_Frame:Clone();
    local NotificationText = u16.Notification.NotificationText;
    local NotificationTitle = u16.Notification.NotificationTitle;
    local Notification = u16.Notification;
    local u17 = tick();
    local u18 = nil;
    local u19 = nil;
    NotificationTitle.Text = u14.Title or "";

    if u14.RichText then
        NotificationText.RichText = true;
    end;

    if u14.TextSize then
        NotificationText.TextSize = u14.TextSize;
    end;

    NotificationText.Text = u14.Text or "";
    u16.Parent = script_Parent;
    u14.Object = u16;
    table.insert(u1, u14);
    local v20 = {
        Good1 = {
            SoundId = "rbxassetid://73507725308522",
            Volume = 1
        },
        Bad1 = {
            SoundId = "rbxassetid://134573167668808",
            Volume = 1
        }
    };

    if not u14.Silent then
        local v21 = v20[u14.SFX or (u14.Error and "Bad1" or "Good1")];
        v21.Parent = game.Players.LocalPlayer.PlayerGui;
        shared.sfx(v21):Play();
    end;

    local function u22() -- Line: 141
        -- upvalues: u16 (copy), u14 (copy)
        local Notification2 = u16:FindFirstChild("Notification");

        if not Notification2 then
            return;
        end;

        local Parent = Notification2.Parent;
        local Button3 = Notification2.Button3;

        if not u14.Button1 then
            return;
        end;

        Parent.Size = UDim2.new(1, 0, 0, Button3.AbsolutePosition.Y - Parent.AbsolutePosition.Y + Button3.AbsoluteSize.Y);
        Notification2.Parent.Size = UDim2.new(1, 0, 0, Notification2.Size.Y.Offset + 34);
    end;

    local function u30(p23) -- Line: 155
        -- upvalues: NotificationText (copy), u16 (copy), u8 (ref), u1 (ref), u14 (copy), u13 (ref), NotificationTitle (copy), Notification (copy), Quad (ref), Out (ref), TweenService (ref), u22 (copy)
        NotificationText.Size = UDim2.new(1, -16, 0, 1000);

        if not p23 then
            u16.Position = UDim2.new(1.1, 0, 1, u8(table.find(u1, u14)));
        end;

        local Y = NotificationText.TextBounds.Y;
        u13(Y);

        if not (u14.Smooth and p23) then
            if Y >= 28 then
                local v24 = Y - 28;
                u16.Size = UDim2.new(1, 0, 0, 64 + v24);
                u16.Notification.Size = UDim2.new(1, 0, 0, 64 + v24);
            end;

            local v25 = NotificationTitle.AbsolutePosition.Y - Notification.AbsolutePosition.Y + NotificationTitle.AbsoluteSize.Y;
            local v26 = Notification.AbsoluteSize.Y - v25;
            NotificationText.Position = UDim2.new(0.5, 0, 0, v25);
            NotificationText.Size = UDim2.new(0.95, 0, 0, v26 < 0 and 0 or v26);

            if p23 then
                u22();
                u8(nil, nil, true);
            end;

            return;
        end;

        local v27 = math.max(0, Y - 28) + 64;
        local v28 = NotificationTitle.AbsolutePosition.Y - Notification.AbsolutePosition.Y + NotificationTitle.AbsoluteSize.Y;
        NotificationText.Position = UDim2.new(0.5, 0, 0, v28);
        NotificationText.Size = UDim2.new(0.95, 0, 0, (math.max(0, v27 - v28)));
        local v29 = v27 + (u14.Button1 and 34 or 0);
        u16:SetAttribute("TargetH", v29);
        local TweenInfo_new_ret = TweenInfo.new(0.25, Quad, Out);
        TweenService:Create(u16.Notification, TweenInfo_new_ret, {
            Size = UDim2.new(1, 0, 0, v27)
        }):Play();
        TweenService:Create(u16, TweenInfo_new_ret, {
            Size = UDim2.new(1, 0, 0, v29)
        }):Play();
        u8(nil, nil, true);
    end;

    u30();
    local u31 = 0;
    NotificationText:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 204
        -- upvalues: NotificationText (copy), u31 (ref), u30 (copy)
        local Text = NotificationText.Text;

        if #Text ~= u31 then
            u31 = #Text;
            u30(true);
        end;
    end);
    local Bind = u14.Bind;

    if Bind then
        Bind:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 214
            -- upvalues: NotificationText (copy), Bind (copy)
            NotificationText.Text = Bind.Value;
        end);
        Bind.AncestryChanged:Connect(function() -- Line: 217
            -- upvalues: Bind (copy), u18 (ref)
            if not Bind.Parent then
                u18();
            end;
        end);
        Bind:GetAttributeChangedSignal("Dismiss"):Connect(function() -- Line: 222
            -- upvalues: u18 (ref)
            u18();
        end);
        Bind:GetAttributeChangedSignal("Extend"):Connect(function() -- Line: 225
            -- upvalues: u17 (ref), Bind (copy)
            u17 = u17 + Bind:GetAttribute("Extend");
        end);
        Bind:GetAttributeChangedSignal("Title"):Connect(function() -- Line: 228
            -- upvalues: u14 (copy), Bind (copy), NotificationTitle (copy), u16 (copy), TweenService (ref), Quad (ref), Out (ref)
            u14.Title = Bind:GetAttribute("Title");
            NotificationTitle.Text = u14.Title;
            local SubtleGlow = u16.Notification.FrameGlow.SubtleGlow;
            SubtleGlow.ImageTransparency = 0.75;
            TweenService:Create(SubtleGlow, TweenInfo.new(2, Quad, Out), {
                ImageTransparency = 1
            }):Play();
        end);
        u16.Destroying:Once(function() -- Line: 239
            -- upvalues: Bind (copy)
            if Bind.Parent then
                Bind:Destroy();
            end;
        end);
    end;

    if u14.AnimatedTitle then
        task.spawn(function() -- Line: 246
            -- upvalues: NotificationTitle (copy), u14 (copy), u16 (copy), Bind (copy)
            local v32 = 1;

            repeat
                task.wait(0.3);
                NotificationTitle.Text = u14.Title .. string.rep(".", v32);
                local v33 = v32 + 1;
                v32 = v33 > 3 and 1 or v33;
            until not u16.Parent or Bind and Bind:GetAttribute("NoAnimation");

            if Bind and Bind:GetAttribute("NoAnimation") then
                NotificationTitle.Text = u14.Title;
            end;
        end);
    end;

    if u14.Button1 then
        local Notification2 = u16.Notification;

        if u14.Button2 then
            Notification2.Button1.Visible = true;
            Notification2.Button2.Visible = true;
            Notification2.Button1.Text = u14.Button1 or u14.Button;
            Notification2.Button2.Text = u14.Button2;
        else
            Notification2.Button3.Text = u14.Button1 or u14.Button;
            Notification2.Button3.Visible = true;
        end;

        u22();
    end;

    if u14.Changing then
        task.spawn(function() -- Line: 279
            -- upvalues: NotificationText (copy)
            for i = 1, math.random(10, 255) do
                local v34 = NotificationText;
                v34.Text = v34.Text .. string.char(math.random(97, 122));
                task.wait(math.random() / 25);
                local _ = i;
            end;
        end);
    end;

    u8();

    u18 = function() -- Line: 289
        -- upvalues: u18 (ref), u19 (ref), u1 (ref), u14 (copy), u8 (ref), TweenService (ref), u16 (copy), Quad (ref), Out (ref)
        u18 = function() -- Line: 290
        end;

        u19 = true;
        local v35 = {};

        for _, v in pairs(u1) do
            if v ~= u14 then
                table.insert(v35, v);
            end;
        end;

        u1 = v35;
        u8();
        TweenService:Create(u16, TweenInfo.new(0.5, Quad, Out), {
            Position = UDim2.new(1.1, 0, 1, u16.Position.Y.Offset)
        }):Play();
        game:GetService("Debris"):AddItem(u16, 0.7);
    end;

    if Bind and not Bind.Parent then
        u18();
    end;

    task.spawn(function() -- Line: 310
        -- upvalues: u14 (copy), u19 (ref), u17 (ref), u18 (ref)
        repeat
            task.wait(0.1);
        until u14.Persist and u19 or not u14.Persist and tick() - u17 > (u14.Duration or 5);

        u18();

        if u14.Custom == "Ranked" then
            game.ReplicatedStorage:FindFirstChild("Ranked"):FindFirstChild("QueueHandler"):FireServer({
                Wanted = "No",
                Type = "InvitationDecision",
                Person = u14.Person
            });
        end;
    end);
    local SubtleGlow = u16.Notification.FrameGlow.SubtleGlow;
    SubtleGlow.ImageTransparency = 0.65;
    task.delay(0.75, function() -- Line: 327
        -- upvalues: SubtleGlow (copy), TweenService (ref), Quad (ref), Out (ref)
        if not SubtleGlow.Parent then
            return;
        end;

        TweenService:Create(SubtleGlow, TweenInfo.new(2, Quad, Out), {
            ImageTransparency = 1
        }):Play();
    end);
    local Notification2 = u16.Notification;
    local Custom = u14.Custom;

    if Custom then
        function u14.Callback(p36) -- Line: 341
            -- upvalues: Custom (copy), u14 (copy)
            if Custom ~= "Ranked" then
                if Custom == "CataloguePaidItem" and p36 == "OPEN" then
                    if type(_G.OpenGlobalCatalogueWithSearch) == "function" then
                        _G.OpenGlobalCatalogueWithSearch(u14.SearchTerm);
                    elseif type(_G.OpenGlobalCatalogue) == "function" then
                        _G.OpenGlobalCatalogue();
                    end;

                    return false;
                end;

                return;
            end;

            game.ReplicatedStorage:FindFirstChild("Ranked"):FindFirstChild("QueueHandler"):FireServer({
                Type = "InvitationDecision",
                Person = u14.Person,
                Wanted = p36
            });
            u14.Custom = nil;
        end;
    end;

    for _, v in pairs({ Notification2.Button1, Notification2.Button2, Notification2.Button3 }) do
        if v.Visible then
            v.MouseButton1Click:Connect(function() -- Line: 366
                -- upvalues: u19 (ref), u14 (copy), v (copy), u18 (ref)
                if u19 then
                    return;
                end;

                local v37 = true;

                if u14.Callback then
                    local v38 = nil;

                    if typeof(u14.Callback) == "Instance" then
                        if u14.Callback:IsA("BindableFunction") then
                            v38 = u14.Callback:Invoke(v.Text);
                        elseif u14.Callback:IsA("BindableEvent") then
                            u14.Callback:Fire(v.Text);
                        end;
                    elseif typeof(u14.Callback) == "function" then
                        v38 = u14.Callback(v.Text);
                    end;

                    if v38 == false then
                        v37 = false;
                    end;
                end;

                if v37 then
                    u19 = true;
                    u18();
                end;

                shared.sfx({
                    SoundId = "rbxassetid://88442833509532",
                    Volume = 0.5,
                    Parent = workspace
                }):Play();
            end);
        end;
    end;
end;