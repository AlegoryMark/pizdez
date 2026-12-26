-- ModuleScript: ArsenalWheel
-- Path: ReplicatedStorage/Resources/Zombie/ArsenalWheel

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local GuiService = game:GetService("GuiService");
local SoundService = game:GetService("SoundService");
local ContextActionService = game:GetService("ContextActionService");
local ArsenalWeapons = require(script.Parent:WaitForChild("ArsenalWeapons"));
local PSPlus = require(game.ReplicatedStorage:WaitForChild("PSPlus"));
local Info = require(game.ReplicatedStorage:WaitForChild("Info"));
local Gui = script:WaitForChild("Gui");
local sfx = script:WaitForChild("sfx");
local TweenInfo_new_ret = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local Color3_fromRGB_ret = Color3.fromRGB(95, 95, 95);
local Color3_fromRGB_ret2 = Color3.fromRGB(165, 165, 165);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret3 = Color3.fromRGB(45, 45, 45);
local Color3_new_ret2 = Color3.new(1, 1, 1);
local Value = Enum.ContextActionPriority.High.Value;
local u1 = {};
local u2 = nil;
local Random_new_ret = Random.new();
task.spawn(function() -- Line: 46
    -- upvalues: sfx (copy)
    game:GetService("ContentProvider"):PreloadAsync(sfx:GetChildren());
end);

local function send(p3, p4) -- Line: 50
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("Communicate");
    end;

    if Character then
        Character:FireServer({
            Goal = "ArsenalSelect",
            Session = p3,
            Weapon = p4
        });
    end;
end;

local function cooldownLeft(p5) -- Line: 58
    -- upvalues: PSPlus (copy), Players (copy)
    if PSPlus.on("NoCooldown", Players.LocalPlayer) then
        return 0;
    end;

    local Attribute = Players.LocalPlayer:GetAttribute("ArsenalCD_" .. p5.Id);

    return typeof(Attribute) == "number" and Attribute - workspace:GetServerTimeNow() or 0;
end;

local function buildCooldownRing(p6) -- Line: 66
    -- upvalues: Color3_new_ret2 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Cooldown";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    Frame.Size = UDim2.fromScale(0.6, 0.6);
    Frame.ZIndex = 8;
    Frame.Visible = false;
    local v7 = {};

    for i = 0, 1 do
        local Frame2 = Instance.new("Frame");
        Frame2.BackgroundTransparency = 1;
        Frame2.ClipsDescendants = true;
        Frame2.Position = UDim2.fromScale(i * 0.5, 0);
        Frame2.Size = UDim2.fromScale(0.5, 1);
        Frame2.ZIndex = 8;
        Frame2.Parent = Frame;
        local Frame3 = Instance.new("Frame");
        Frame3.BackgroundColor3 = Color3_new_ret2;
        Frame3.BackgroundTransparency = 0.3;
        Frame3.BorderSizePixel = 0;
        Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame3.Position = UDim2.fromScale(1 - i, 0.5);
        Frame3.Size = UDim2.fromScale(2, 1);
        Frame3.ZIndex = 8;
        Frame3.Parent = Frame2;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0.5, 0);
        UICorner.Parent = Frame3;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.5, 1),
            NumberSequenceKeypoint.new(0.501, 0),
            NumberSequenceKeypoint.new(1, 0)
        });
        UIGradient.Parent = Frame3;
        v7[i + 1] = UIGradient;
        local _ = i;
    end;

    Frame.Parent = p6;

    return {
        holder = Frame,
        left = v7[1],
        right = v7[2]
    };
end;

local function paintSlot(p8, p9, p10) -- Line: 110
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_new_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), TweenService (copy), TweenInfo_new_ret (copy)
    local v11 = p8.hovered == p9;
    local v12 = p10.locked and Color3_fromRGB_ret3 or v11 and Color3_new_ret or (p10.equipped and Color3_fromRGB_ret2 or Color3_fromRGB_ret);
    TweenService:Create(p10.frame.Icon, TweenInfo_new_ret, {
        ImageColor3 = v12,
        ImageTransparency = v11 and not p10.locked and 0 or 0.25
    }):Play();
    local Label = p10.frame.Label;
    local v13 = {};

    if p10.weapon.Hidden then
        v12 = Color3.new(1, 1, 1) or v12;
    end;

    v13.TextColor3 = v12;
    TweenService:Create(Label, TweenInfo_new_ret, v13):Play();
end;

local function updateCooldowns(p14) -- Line: 117
    -- upvalues: PSPlus (copy), Players (copy), paintSlot (copy)
    for i, v in ipairs(p14.slots) do
        if v.ring then
            local Cooldown = v.weapon.Cooldown;
            local weapon = v.weapon;
            local v15;

            if PSPlus.on("NoCooldown", Players.LocalPlayer) then
                v15 = 0;
            else
                local Attribute = Players.LocalPlayer:GetAttribute("ArsenalCD_" .. weapon.Id);
                v15 = typeof(Attribute) == "number" and (Attribute - workspace:GetServerTimeNow() or 0) or 0;
            end;

            local v16 = v15 > 0;

            if v16 then
                local v17 = (1 - math.clamp(v15 / Cooldown, 0, 1)) * 360;
                v.ring.right.Rotation = math.min(v17, 180);
                v.ring.left.Rotation = math.max(v17, 180);
            end;

            v.ring.holder.Visible = v16;

            if v16 ~= v.locked then
                v.locked = v16;
                paintSlot(p14, i, v);
            end;
        end;
    end;
end;

local function playHoverSound(p18) -- Line: 137
    -- upvalues: sfx (copy), Random_new_ret (copy), SoundService (copy)
    local v19 = p18.Sound and sfx:FindFirstChild(p18.Sound);

    if not (v19 and (v19:IsA("Sound") and shared.sfx)) then
        return;
    end;

    shared.sfx({
        SoundId = v19.SoundId,
        Volume = v19.Volume,
        PlaybackSpeed = v19.PlaybackSpeed * Random_new_ret:NextNumber(0.92, 1.08),
        Parent = SoundService
    }):Play();
end;

local function setHover(p20, p21) -- Line: 150
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), paintSlot (copy), playHoverSound (copy)
    if p20.hovered == p21 then
        return;
    end;

    p20.hovered = p21;

    for i, v in ipairs(p20.slots) do
        local v22 = i == p21;
        TweenService:Create(v.scale, TweenInfo_new_ret, {
            Scale = v.size * (v22 and 1.18 or 1)
        }):Play();
        paintSlot(p20, i, v);

        if v.splat then
            TweenService:Create(v.splat, TweenInfo_new_ret, {
                ImageTransparency = v22 and math.max(0, v.splatIdle - 0.2) or v.splatIdle
            }):Play();
        end;

        v.frame.ZIndex = v22 and 7 or 6;
    end;

    if p21 then
        p21 = p20.slots[p21];
    end;

    p20.nameLabel.Text = p21 and (string.upper(p21.weapon.Name or p21.weapon.Id) or "ARSENAL") or "ARSENAL";

    if p21 then
        playHoverSound(p21.weapon);
    end;
end;

local function slotFor(p23, p24) -- Line: 171
    local v25 = nil;

    if p24 then
        local math_atan2_ret = math.atan2(p24.Y, p24.X);
        local v26 = (1 / 0);

        for i, v in ipairs(p23.slots) do
            local math_abs_ret = math.abs((math_atan2_ret - v.angle + 3.141592653589793) % 6.283185307179586 - 3.141592653589793);

            if math_abs_ret < v26 then
                v25 = i;
                v26 = math_abs_ret;
            end;
        end;
    end;

    return v25;
end;

local function updateHover(p27) -- Line: 186
    -- upvalues: UserInputService (copy), GuiService (copy), setHover (copy), slotFor (copy)
    local X = p27.wheel.AbsoluteSize.X;

    if X <= 0 then
        return;
    end;

    local stick = p27.stick;
    local v28;

    if stick or not p27.touchPos then
        if stick or p27.pad then
            v28 = stick;
        else
            v28 = UserInputService:GetMouseLocation() - GuiService:GetGuiInset() - (p27.wheel.AbsolutePosition + p27.wheel.AbsoluteSize / 2);

            if v28.Magnitude < X * 0.14 then
                v28 = stick;
            end;
        end;
    else
        v28 = p27.touchPos - (p27.wheel.AbsolutePosition + p27.wheel.AbsoluteSize / 2);

        if v28.Magnitude < X * 0.14 then
            v28 = stick;
        end;
    end;

    setHover(p27, (slotFor(p27, v28)));
end;

local function tapSlot(p29, p30) -- Line: 209
    -- upvalues: slotFor (copy)
    local X = p29.wheel.AbsoluteSize.X;
    local v31 = p30 - (p29.wheel.AbsolutePosition + p29.wheel.AbsoluteSize / 2);

    if X <= 0 or (v31.Magnitude < X * 0.14 or v31.Magnitude > X * 0.5) then
        return nil;
    end;

    return slotFor(p29, v31);
end;

local function resetCameraInput() -- Line: 218
    -- upvalues: Players (copy)
    local success, result = pcall(function() -- Line: 219
        -- upvalues: Players (ref)
        return require(Players.LocalPlayer.PlayerScripts.PlayerModule.CameraModule.CameraInput);
    end);

    if success and (type(result) == "table" and (result.getInputEnabled and result.getInputEnabled())) then
        result.setInputEnabled(false);
        result.setInputEnabled(true);
    end;
end;

function u1.Close(p32) -- Line: 228
    -- upvalues: u2 (ref), ContextActionService (copy), UserInputService (copy), Players (copy), TweenService (copy), TweenInfo_new_ret3 (copy)
    local u33 = u2;

    if not u33 then
        return;
    end;

    u2 = nil;

    for _, v in ipairs(u33.conns) do
        v:Disconnect();
    end;

    if u33.pad then
        ContextActionService:UnbindAction("ArsenalWheelStick");
    end;

    UserInputService.MouseIconEnabled = u33.mouseIcon;

    if p32 then
        local session = u33.session;
        local Character = Players.LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("Communicate");
        end;

        if Character then
            Character:FireServer({
                Goal = "ArsenalSelect",
                Weapon = nil,
                Session = session
            });
        end;
    end;

    u33.blocker.Modal = false;
    TweenService:Create(u33.wheelScale, TweenInfo_new_ret3, {
        Scale = 0.92 * u33.screenScale
    }):Play();
    TweenService:Create(u33.blocker, TweenInfo_new_ret3, {
        BackgroundTransparency = 1
    }):Play();
    task.delay(TweenInfo_new_ret3.Time, function() -- Line: 247
        -- upvalues: u33 (copy)
        u33.gui:Destroy();
    end);
end;

local function pick(p34) -- Line: 252
    -- upvalues: u2 (ref), Players (copy), u1 (copy)
    local v35 = u2;

    if v35 then
        if p34 then
            p34 = v35.slots[p34];
        end;
    else
        p34 = v35;
    end;

    if p34 and not p34.locked then
        local session = v35.session;
        local Id = p34.weapon.Id;
        local Character = Players.LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("Communicate");
        end;

        if Character then
            Character:FireServer({
                Goal = "ArsenalSelect",
                Session = session,
                Weapon = Id
            });
        end;

        u1.Close(false);
    end;
end;

function u1.Open(p36, p37) -- Line: 261
    -- upvalues: u2 (ref), u1 (copy), Players (copy), Gui (copy), UserInputService (copy), ArsenalWeapons (copy), Info (copy), PSPlus (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), buildCooldownRing (copy), TweenService (copy), TweenInfo_new_ret2 (copy), updateCooldowns (copy), RunService (copy), updateHover (copy), ContextActionService (copy), Value (copy), resetCameraInput (copy)
    if u2 then
        u1.Close(true);
        local Character = Players.LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("Communicate");
        end;

        if Character then
            Character:FireServer({
                Goal = "ArsenalSelect",
                Weapon = nil,
                Session = p36
            });
        end;

        return;
    end;

    local LocalPlayer = Players.LocalPlayer;
    local v38 = Gui:Clone();
    v38.Name = "ArsenalWheel";
    local Wheel = v38.Wheel;
    local SlotTemplate = v38.SlotTemplate;
    local Y = workspace.CurrentCamera.ViewportSize.Y;
    local v39 = Y / 884 * 1.25;

    if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
        local math_min_ret = math.min(Wheel.Size.Y.Scale * Y, Wheel.UISizeConstraint.MaxSize.Y);

        if math_min_ret > 0 then
            v39 = Y * 0.72 / math_min_ret;
        end;
    end;

    local LastInputType = UserInputService:GetLastInputType();
    local v40 = string.sub(LastInputType.Name, 1, 7) == "Gamepad";
    local u41 = {
        session = p36,
        gui = v38,
        wheel = Wheel,
        wheelScale = Wheel.Scale,
        screenScale = v39,
        pad = v40
    };
    local v42;

    if v40 then
        v42 = UserInputService:IsGamepadButtonDown(LastInputType, Enum.KeyCode[Players.LocalPlayer:GetAttribute("S_ControllerSkill1") or "ButtonL1"]);
    else
        v42 = v40;
    end;

    u41.hold = v42;
    u41.blocker = v38.Blocker;
    u41.nameLabel = Wheel.Inner.WeaponName;
    u41.mouseIcon = UserInputService.MouseIconEnabled;
    u41.slots = {};
    u41.conns = {};

    for i, v in ipairs(ArsenalWeapons) do
        local v43 = Info:WipLocked(Players.LocalPlayer, v.Id) and {
            Name = "?",
            Hidden = true,
            Id = v.Id,
            Skills = {}
        } or v;
        local v44 = SlotTemplate:Clone();
        local math_rad_ret = math.rad(-90 + (i - 1) * 360 / #ArsenalWeapons);
        local v45;

        if type(v43.Image) == "string" then
            v45 = v43.Image ~= "";
        else
            v45 = false;
        end;

        local v46 = v43.Id == p37;
        local v47;

        if v43.Hidden == true then
            v47 = true;
        elseif type(v43.Cooldown) == "number" then
            local v48;

            if PSPlus.on("NoCooldown", Players.LocalPlayer) then
                v48 = 0;
            else
                local Attribute = Players.LocalPlayer:GetAttribute("ArsenalCD_" .. v43.Id);
                v48 = typeof(Attribute) == "number" and (Attribute - workspace:GetServerTimeNow() or 0) or 0;
            end;

            v47 = v48 > 0;
        else
            v47 = false;
        end;

        v44.Name = v43.Id;
        v44.Position = UDim2.fromScale(math.cos(math_rad_ret) * 0.36 + 0.5, math.sin(math_rad_ret) * 0.36 + 0.5);
        local v49 = v47 and Color3_fromRGB_ret3 or (v46 and Color3_fromRGB_ret2 or Color3_fromRGB_ret);
        v44.Icon.Image = v45 and (v43.Image or "") or "";
        v44.Icon.Visible = v45;
        v44.Icon.ImageColor3 = v49;
        v44.Icon.ImageTransparency = 0.25;
        v44.Label.Text = string.upper(v43.Name or v43.Id);
        v44.Label.Visible = not v45;
        v44.Label.TextColor3 = v49;

        if v43.Hidden then
            local Label = v44.Label;
            Label.AnchorPoint = Vector2.new(0.5, 0.5);
            Label.Position = UDim2.fromScale(0.5, 0.5);
            Label.Size = UDim2.fromScale(0.6, 0.6);
            Label.FontFace = Font.new("rbxasset://fonts/families/Balthazar.json", Enum.FontWeight.Bold, Enum.FontStyle.Italic);
            Label.TextColor3 = Color3.new(1, 1, 1);
            Label.TextTransparency = 0.4;
            local v50 = Label:FindFirstChildOfClass("UITextSizeConstraint");

            if v50 then
                v50.MaxTextSize = 100;
            end;

            local v51 = Label:Clone();
            v51.Name = "Shadow";
            v51.TextColor3 = Color3.new(0, 0, 0);
            v51.TextTransparency = 0.65;
            v51.Position = UDim2.new(0.5, 2, 0.5, 2);
            v51.ZIndex = Label.ZIndex - 1;
            v51.Parent = v44;
        end;

        local v52 = type(v43.Scale) == "number" and (v43.Scale or 1) or 1;
        v44.Scale.Scale = v52;
        v44.Visible = true;
        v44.Parent = Wheel.Slots;
        local slots = u41.slots;
        local v53 = {
            weapon = v43,
            frame = v44,
            scale = v44.Scale,
            size = v52,
            angle = math_rad_ret,
            equipped = v46,
            locked = v47
        };
        local v54;

        if type(v43.Cooldown) == "number" then
            v54 = buildCooldownRing(v44) or nil;
        else
            v54 = nil;
        end;

        v53.ring = v54;
        v53.splat = v44:FindFirstChild("Splatter");
        local v55 = v44:FindFirstChild("Splatter") and v44.Splatter.ImageTransparency;
        v53.splatIdle = v55;
        slots[i] = v53;
        table.insert(u41.conns, v44.Activated:Connect(function() -- Line: 354
            -- upvalues: i (copy), u2 (ref), Players (ref), u1 (ref)
            local v56 = i;
            local v57 = u2;

            if v57 then
                if v56 then
                    v56 = v57.slots[v56];
                end;
            else
                v56 = v57;
            end;

            if v56 and not v56.locked then
                local session = v57.session;
                local Id = v56.weapon.Id;
                local Character = Players.LocalPlayer.Character;

                if Character then
                    Character = Character:FindFirstChild("Communicate");
                end;

                if Character then
                    Character:FireServer({
                        Goal = "ArsenalSelect",
                        Session = session,
                        Weapon = Id
                    });
                end;

                u1.Close(false);
            end;
        end));
    end;

    SlotTemplate:Destroy();
    u2 = u41;
    UserInputService.MouseIconEnabled = true;
    u41.wheelScale.Scale = 0.92 * u41.screenScale;
    u41.blocker.BackgroundTransparency = 1;
    v38.Parent = LocalPlayer:WaitForChild("PlayerGui");
    TweenService:Create(u41.wheelScale, TweenInfo_new_ret2, {
        Scale = u41.screenScale
    }):Play();
    TweenService:Create(u41.blocker, TweenInfo_new_ret2, {
        BackgroundTransparency = 1
    }):Play();
    updateCooldowns(u41);
    table.insert(u41.conns, RunService.RenderStepped:Connect(function() -- Line: 369
        -- upvalues: updateHover (ref), u41 (copy), updateCooldowns (ref)
        updateHover(u41);
        updateCooldowns(u41);
    end));
    table.insert(u41.conns, u41.blocker.Activated:Connect(function() -- Line: 373
        -- upvalues: u41 (copy), u2 (ref), Players (ref), u1 (ref)
        if u41.touchMode then
            return;
        end;

        if u41.hovered then
            local hovered = u41.hovered;
            local v58 = u2;

            if v58 then
                if hovered then
                    hovered = v58.slots[hovered];
                end;
            else
                hovered = v58;
            end;

            if hovered and not hovered.locked then
                local session = v58.session;
                local Id = hovered.weapon.Id;
                local Character = Players.LocalPlayer.Character;

                if Character then
                    Character = Character:FindFirstChild("Communicate");
                end;

                if Character then
                    Character:FireServer({
                        Goal = "ArsenalSelect",
                        Session = session,
                        Weapon = Id
                    });
                end;

                u1.Close(false);
            end;
        else
            u1.Close(true);
        end;
    end));
    table.insert(u41.conns, UserInputService.InputBegan:Connect(function(p59) -- Line: 383
        -- upvalues: LocalPlayer (copy), u41 (copy), u1 (ref), u2 (ref), Players (ref)
        if p59.UserInputType ~= Enum.UserInputType.Touch then
            if p59.UserInputType == Enum.UserInputType.MouseButton2 or p59.KeyCode == Enum.KeyCode.ButtonB then
                u1.Close(true);

                return;
            end;

            if p59.KeyCode == Enum.KeyCode.ButtonA and u41.hovered then
                local hovered = u41.hovered;
                local v60 = u2;

                if v60 then
                    if hovered then
                        hovered = v60.slots[hovered];
                    end;
                else
                    hovered = v60;
                end;

                if hovered and not hovered.locked then
                    local session = v60.session;
                    local Id = hovered.weapon.Id;
                    local Character = Players.LocalPlayer.Character;

                    if Character then
                        Character = Character:FindFirstChild("Communicate");
                    end;

                    if Character then
                        Character:FireServer({
                            Goal = "ArsenalSelect",
                            Session = session,
                            Weapon = Id
                        });
                    end;

                    u1.Close(false);
                end;
            end;

            return;
        end;

        local Vector2_new_ret = Vector2.new(p59.Position.X, p59.Position.Y);

        for _, v in ipairs(LocalPlayer:WaitForChild("PlayerGui"):GetGuiObjectsAtPosition(Vector2_new_ret.X, Vector2_new_ret.Y)) do
            if v:IsA("GuiButton") and not v:IsDescendantOf(u41.gui) then
                return;
            end;
        end;

        u41.touchMode = true;
        u41.touch = p59;
        u41.touchPos = Vector2_new_ret;
    end));
    table.insert(u41.conns, UserInputService.InputChanged:Connect(function(p61) -- Line: 400
        -- upvalues: u41 (copy)
        if p61 == u41.touch then
            u41.touchPos = Vector2.new(p61.Position.X, p61.Position.Y);
        end;
    end));
    table.insert(u41.conns, UserInputService.InputEnded:Connect(function(p62) -- Line: 405
        -- upvalues: u41 (copy), updateHover (ref), u2 (ref), Players (ref), u1 (ref)
        if p62 ~= u41.touch then
            if u41.hold and p62.KeyCode == Enum.KeyCode[Players.LocalPlayer:GetAttribute("S_ControllerSkill1") or "ButtonL1"] then
                if u41.hovered and not u41.slots[u41.hovered].locked then
                    local hovered = u41.hovered;
                    local v63 = u2;

                    if v63 then
                        if hovered then
                            hovered = v63.slots[hovered];
                        end;
                    else
                        hovered = v63;
                    end;

                    if hovered and not hovered.locked then
                        local session = v63.session;
                        local Id = hovered.weapon.Id;
                        local Character = Players.LocalPlayer.Character;

                        if Character then
                            Character = Character:FindFirstChild("Communicate");
                        end;

                        if Character then
                            Character:FireServer({
                                Goal = "ArsenalSelect",
                                Session = session,
                                Weapon = Id
                            });
                        end;

                        u1.Close(false);

                        return;
                    end;
                else
                    u1.Close(true);
                end;
            end;

            return;
        end;

        u41.touch = nil;
        u41.touchPos = Vector2.new(p62.Position.X, p62.Position.Y);
        updateHover(u41);
        u41.touchPos = nil;

        if u41.hovered and not u41.slots[u41.hovered].locked then
            local hovered = u41.hovered;
            local v64 = u2;

            if v64 then
                if hovered then
                    hovered = v64.slots[hovered];
                end;
            else
                hovered = v64;
            end;

            if hovered and not hovered.locked then
                local session = v64.session;
                local Id = hovered.weapon.Id;
                local Character = Players.LocalPlayer.Character;

                if Character then
                    Character = Character:FindFirstChild("Communicate");
                end;

                if Character then
                    Character:FireServer({
                        Goal = "ArsenalSelect",
                        Session = session,
                        Weapon = Id
                    });
                end;

                u1.Close(false);
            end;
        end;
    end));

    if v40 then
        ContextActionService:BindActionAtPriority("ArsenalWheelStick", function(p65, p66, p67) -- Line: 425
            -- upvalues: u41 (copy)
            if p66 ~= Enum.UserInputState.Cancel then
                local Vector2_new_ret = Vector2.new(p67.Position.X, -p67.Position.Y);

                if Vector2_new_ret.Magnitude > 0.4 then
                    u41.stick = Vector2_new_ret;
                end;
            end;

            return Enum.ContextActionResult.Sink;
        end, false, Value, Enum.KeyCode.Thumbstick2);
        resetCameraInput();
    end;

    local v68 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");

    if v68 then
        table.insert(u41.conns, v68.Died:Connect(function() -- Line: 438
            -- upvalues: u1 (ref)
            u1.Close(false);
        end));
    end;

    table.insert(u41.conns, LocalPlayer.CharacterRemoving:Connect(function() -- Line: 442
        -- upvalues: u1 (ref)
        u1.Close(false);
    end));
end;

function u1.Handle(p69) -- Line: 447
    -- upvalues: u2 (ref), u1 (copy)
    if p69.Close then
        if u2 and u2.session == p69.Session then
            u1.Close(false);
        end;

        return;
    end;

    u1.Open(p69.Session, p69.Current);
end;

return u1;