-- LocalScript: LocalScript
-- Path: Players/Justice_Coder/PlayerGui/serverlist/LocalScript

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local LocalPlayer = Players.LocalPlayer;
LocalPlayer:WaitForChild("PlayerGui");
workspace:GetAttributeChangedSignal("ServerShuttingDown"):Connect(function() -- Line: 9
    if not workspace:GetAttribute("ServerShuttingDown") then
        return;
    end;

    local PlayerGui = game.Players.LocalPlayer.PlayerGui;
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "ShutdownUI";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.DisplayOrder = 999;
    ScreenGui.Parent = PlayerGui;
    local Frame = Instance.new("Frame");
    Frame.Size = UDim2.new(1, 0, 1, 0);
    Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
    Frame.BackgroundTransparency = 0.3;
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    local Frame2 = Instance.new("Frame");
    Frame2.Size = UDim2.new(0.6, 0, 0.4, 0);
    Frame2.Position = UDim2.new(0.2, 0, 0.3, 0);
    Frame2.BackgroundColor3 = Color3.fromRGB(40, 40, 40);
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 12);
    UICorner.Parent = Frame2;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Size = UDim2.new(1, -40, 0, 60);
    TextLabel.Position = UDim2.new(0, 20, 0, 20);
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Text = "⚠️ SERVER SHUTTING DOWN";
    TextLabel.TextColor3 = Color3.fromRGB(255, 200, 0);
    TextLabel.TextSize = 36;
    TextLabel.Font = Enum.Font.GothamBold;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.Parent = Frame2;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Size = UDim2.new(1, -40, 1, -100);
    TextLabel2.Position = UDim2.new(0, 20, 0, 80);
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.Text = "This custom server has been deleted.\n\nYou will be teleported to a public server shortly.";
    TextLabel2.TextColor3 = Color3.fromRGB(220, 220, 220);
    TextLabel2.TextSize = 24;
    TextLabel2.Font = Enum.Font.Gotham;
    TextLabel2.TextWrapped = true;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel2.Parent = Frame2;
    task.spawn(function() -- Line: 64
        -- upvalues: TextLabel2 (copy)
        local v1 = "";

        while true do
            local v2 = v1 .. ".";
            v1 = #v2 > 3 and "" or v2;
            TextLabel2.Text = "This custom server has been deleted.\n\nYou will be teleported to a public server shortly" .. v1;
            task.wait(0.5);
        end;
    end);
end);
local u3 = nil;
local u4 = nil;
local u5 = nil;

local function init() -- Line: 77
    -- upvalues: u4 (ref), u3 (ref), u5 (ref)
    if u4 then
        repeat
            task.wait();
        until u3 or u5;

        return;
    end;

    u4 = true;
    local success, result = pcall(function() -- Line: 83
        return require(script.Impl)(script);
    end);

    if success then
        u3 = result;

        return;
    end;

    u5 = true;
    warn("serverlist init failed: " .. tostring(result));
end;

local PlayerGui = LocalPlayer.PlayerGui;

function shared.serverlistgui(p6, p7) -- Line: 96
    -- upvalues: PlayerGui (copy), init (copy), ReplicatedStorage (copy)
    local Serverlist = PlayerGui.serverlist:FindFirstChild("Serverlist");

    if not Serverlist then
        return;
    end;

    if p7 then
        return Serverlist.Visible;
    end;

    init();

    if PlayerGui.serverlist.Serverlist.Visible then
        shared.virtualcursor();
    else
        require(ReplicatedStorage.Info).hideGUI(PlayerGui.serverlist);
        shared.virtualcursor(PlayerGui.serverlist);
    end;

    if p6 == nil then
        Serverlist.Visible = not Serverlist.Visible;

        return;
    end;

    Serverlist.Visible = p6;
end;

task.spawn(function() -- Line: 120
    -- upvalues: ReplicatedStorage (copy), u3 (ref), init (copy)
    local Replication = ReplicatedStorage:WaitForChild("Replication");
    local u8 = nil;
    u8 = Replication.OnClientEvent:Connect(function(p9) -- Line: 123
        -- upvalues: u3 (ref), u8 (ref), init (ref)
        if u3 then
            u8:Disconnect();

            return;
        end;

        if type(p9) ~= "table" then
            return;
        end;

        local Effect = p9.Effect;

        if Effect ~= "CustomServerTeleporting" and Effect ~= "CustomServerCreationFailed" then
            return;
        end;

        u8:Disconnect();
        init();

        if u3 then
            u3.onrep(p9);
        end;
    end);
end);