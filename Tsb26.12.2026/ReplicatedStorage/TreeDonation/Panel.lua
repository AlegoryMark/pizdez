-- ModuleScript: Panel
-- Path: ReplicatedStorage/TreeDonation/Panel

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local GuiService = game:GetService("GuiService");
local ContentProvider = game:GetService("ContentProvider");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local LocalPlayer = Players.LocalPlayer;
local v1 = {};
local u2 = { "rbxassetid://121042884301760", "rbxassetid://108025045169202", "rbxassetid://72050249808886", "rbxassetid://92428235189080" };

function v1.start() -- Line: 18
    -- upvalues: LocalPlayer (copy), GuiService (copy), TweenService (copy), RunService (copy), u2 (copy), ReplicatedStorage (copy), ContentProvider (copy), CollectionService (copy)
    local TreeDonationGui = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("TreeDonationGui");
    local Panel = TreeDonationGui:WaitForChild("Panel");
    local Dim = Panel:WaitForChild("Dim");
    local Popup = TreeDonationGui:WaitForChild("Popup");
    local script_Parent = script.Parent;
    local Config = require(script_Parent:WaitForChild("Config"));
    local Donate = script_Parent:WaitForChild("Donate");
    local Claim = script_Parent:WaitForChild("Claim");
    local u3 = Config.ZoneTag or "TreeDonationZone";
    local Goals = Config.Goals;
    local Vector2_new_ret = Vector2.new(1280, 720);
    local u4 = {
        total = 0,
        balance = 0,
        amount = 100,
        claimed = {},
        icons = {}
    };

    local function readState() -- Line: 44
        -- upvalues: Config (copy), u4 (copy), script_Parent (copy), LocalPlayer (ref), Goals (copy)
        Config.readGoals();
        u4.total = script_Parent:GetAttribute("Total") or 0;
        u4.testing = script_Parent:GetAttribute("Testing") == true;
        u4.balance = u4.testing and LocalPlayer:GetAttribute("TreeTestGingerbread") or (LocalPlayer:GetAttribute("Gingerbread") or 0);
        local v5 = LocalPlayer:GetAttribute("TreeClaimed") or 0;

        for i = 1, #Goals do
            local claimed = u4.claimed;
            local bit32_lshift_ret = bit32.lshift(1, i - 1);
            claimed[i] = bit32.band(v5, bit32_lshift_ret) ~= 0;
            local _ = i;
        end;
    end;

    readState();

    local function claimable(p6) -- Line: 56
        -- upvalues: u4 (copy), script_Parent (copy)
        local testing = u4.testing;

        if not testing then
            local v7 = script_Parent:GetAttribute("Rewards") or 0;
            local bit32_lshift_ret = bit32.lshift(1, p6 - 1);
            testing = bit32.band(v7, bit32_lshift_ret) ~= 0;
        end;

        return testing;
    end;

    local function most() -- Line: 60
        -- upvalues: u4 (copy)
        return math.max(u4.balance, 0);
    end;

    local function requestDonate(p8) -- Line: 64
        -- upvalues: Donate (copy)
        local success, result = pcall(Donate.InvokeServer, Donate, p8);

        if success then
            success = result == true;
        end;

        return success;
    end;

    local function requestClaim(p9) -- Line: 68
        -- upvalues: Claim (copy), u4 (copy)
        local v10, v11, v12, v13 = pcall(Claim.InvokeServer, Claim, p9);

        if not v10 or v11 ~= true then
            return false;
        end;

        u4.icons[p9] = v12;

        return true, v13;
    end;

    local Quint = Enum.EasingStyle.Quint;
    local Quad = Enum.EasingStyle.Quad;
    local Out = Enum.EasingDirection.Out;
    local In = Enum.EasingDirection.In;

    local function reducedMotion() -- Line: 80
        -- upvalues: GuiService (ref)
        local success, result = pcall(function() -- Line: 81
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled;
        end);

        if success then
            success = result == true;
        end;

        return success;
    end;

    local function tween(p14, p15, p16, p17, p18) -- Line: 85
        -- upvalues: GuiService (ref), TweenService (ref)
        local success, result = pcall(function() -- Line: 81
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled;
        end);

        if success then
            success = result == true;
        end;

        if success then
            for i, v in pairs(p18) do
                p14[i] = v;
            end;

            return nil;
        end;

        local v19 = TweenService:Create(p14, TweenInfo.new(p15, p16, p17), p18);
        v19:Play();

        return v19;
    end;

    local function fmt(p20) -- Line: 95
        local math_floor_ret = math.floor(p20);
        local v21 = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse();

        if v21:sub(1, 1) == "," then
            v21 = v21:sub(2);
        end;

        return v21;
    end;

    local function fillFraction(p22) -- Line: 104
        -- upvalues: Goals (copy)
        for i, v in ipairs(Goals) do
            if p22 < v then
                local v23 = i == 1 and 0 or Goals[i - 1];

                return ((i - 1) * 175.2 + 55.2 * ((p22 - v23) / (v - v23))) / 756;
            end;
        end;

        return 1;
    end;

    local Milestones = Panel.Milestones;
    local FillHolder = Milestones.Track.FillHolder;
    local u24 = {
        Popup.Chips["Chip" .. 1],
        Popup.Chips["Chip" .. 2],
        Popup.Chips["Chip" .. 3],
        Popup.Chips["Chip" .. 4]
    };
    local u25 = 1;

    local function updateScale() -- Line: 120
        -- upvalues: u25 (ref), Vector2_new_ret (copy), Panel (copy), Popup (copy)
        local ViewportSize = workspace.CurrentCamera.ViewportSize;
        local math_min_ret = math.min(ViewportSize.X / Vector2_new_ret.X, ViewportSize.Y / Vector2_new_ret.Y);
        u25 = math.clamp(math_min_ret, 0.6, 1.6) * 0.75;
        Panel.Scale.Scale = u25;
        Popup.Scale.Scale = u25;
    end;

    local ViewportSize = workspace.CurrentCamera.ViewportSize;
    local math_min_ret = math.min(ViewportSize.X / Vector2_new_ret.X, ViewportSize.Y / Vector2_new_ret.Y);
    u25 = math.clamp(math_min_ret, 0.6, 1.6) * 0.75;
    Panel.Scale.Scale = u25;
    Popup.Scale.Scale = u25;
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale);

    local function setChipSelected(p26, p27) -- Line: 133
        p26.SelStroke.Enabled = p27;
        local v28 = p27 and 0.76 or 0.92;
        p26:SetAttribute("BaseT", v28);
        p26.BackgroundTransparency = v28;
    end;

    local total = u4.total;
    local u29 = nil;

    local function showTotal(p30) -- Line: 142
        -- upvalues: u29 (ref), Panel (copy), total (ref), u4 (copy), GuiService (ref), fmt (copy), RunService (ref), TweenService (ref), Quint (copy), Out (copy)
        if u29 then
            u29:Disconnect();
            u29 = nil;
        end;

        local TotalText = Panel.TotalRow.TotalText;
        local u31 = total;
        local total2 = u4.total;

        if p30 and u31 ~= total2 then
            local success, result = pcall(function() -- Line: 81
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled;
            end);

            if success then
                success = result == true;
            end;

            if not success then
                local os_clock_ret = os.clock();
                u29 = RunService.RenderStepped:Connect(function() -- Line: 155
                    -- upvalues: os_clock_ret (copy), total (ref), u31 (copy), total2 (copy), TweenService (ref), Quint (ref), Out (ref), TotalText (copy), fmt (ref), u29 (ref)
                    local v32 = (os.clock() - os_clock_ret) / 0.6;
                    local math_min_ret2 = math.min(v32, 1);
                    total = u31 + (total2 - u31) * TweenService:GetValue(math_min_ret2, Quint, Out);
                    TotalText.Text = fmt(total);

                    if math_min_ret2 >= 1 then
                        total = total2;
                        TotalText.Text = fmt(total2);

                        if u29 then
                            u29:Disconnect();
                            u29 = nil;
                        end;
                    end;
                end);

                return;
            end;
        end;

        total = total2;
        TotalText.Text = fmt(total2);
    end;

    local u33 = nil;

    local function renderFill(p34) -- Line: 171
        -- upvalues: showTotal (copy), Panel (copy), fmt (copy), Goals (copy), fillFraction (copy), u4 (copy), u33 (ref), tween (copy), FillHolder (copy), Quint (copy), Out (copy)
        showTotal(p34);
        Panel.TotalRow.GoalText.Text = "/ " .. fmt(Goals[#Goals]);
        local v35 = fillFraction(u4.total);
        local UDim2_fromScale_ret = UDim2.fromScale(v35, 1);

        if u33 then
            u33:Cancel();
            u33 = nil;
        end;

        if p34 then
            u33 = tween(FillHolder, 0.6, Quint, Out, {
                Size = UDim2_fromScale_ret
            });
        else
            FillHolder.Size = UDim2_fromScale_ret;
        end;

        FillHolder.Glow.Visible = v35 > 0;
        local v36;

        if v35 > 0 then
            v36 = v35 < 1;
        else
            v36 = false;
        end;

        FillHolder.Tip.Visible = v36;
        FillHolder.TipGlow.Visible = FillHolder.Tip.Visible;
    end;

    local u37 = {};

    local function showReward(p38) -- Line: 189
        -- upvalues: u4 (copy), Goals (copy), script_Parent (copy), Milestones (copy), u2 (ref)
        local v39 = u4.total >= Goals[p38] and (script_Parent:GetAttribute("Icon" .. p38) or u4.claimed[p38] and u4.icons[p38]);
        Milestones["Milestone" .. p38].Box.Reward.Image = v39 or u2[p38];
    end;

    local function renderMilestones() -- Line: 195
        -- upvalues: Goals (copy), Milestones (copy), u4 (copy), u37 (copy), script_Parent (copy), u2 (ref), fmt (copy), Panel (copy)
        local v40 = nil;

        for i, v in ipairs(Goals) do
            local v41 = Milestones["Milestone" .. i];
            local Box = v41.Box;
            local v42 = v <= u4.total;
            local v43;

            if v42 then
                v43 = u4.claimed[i] == true;
            else
                v43 = v42;
            end;

            if not u37[i] then
                local v44 = u4.total >= Goals[i] and (script_Parent:GetAttribute("Icon" .. i) or u4.claimed[i] and u4.icons[i]);
                Milestones["Milestone" .. i].Box.Reward.Image = v44 or u2[i];
                local Claim2 = Box.Claim;
                local v45 = v42 and not v43;

                if v45 then
                    v45 = u4.testing;

                    if not v45 then
                        local v46 = script_Parent:GetAttribute("Rewards") or 0;
                        local bit32_lshift_ret = bit32.lshift(1, i - 1);
                        v45 = bit32.band(v46, bit32_lshift_ret) ~= 0;
                    end;
                end;

                Claim2.Visible = v45;
                Box.ClaimGlow.Visible = Box.Claim.Visible;
                Box.Claimed.Visible = v43;
            end;

            v41.GoalRow.GoalText.Text = fmt(v);

            if not (v42 or v40) then
                v40 = v;
            end;
        end;

        Panel.NextLine.Text = v40 and fmt(v40 - u4.total) .. " MORE TO UNLOCK THE NEXT REWARD" or "FULLY POWERED, KEEP DONATING TO TOP THE LEADERBOARD";
        local DonateButton = Panel.DonateButton;
        DonateButton:SetAttribute("BaseT", 0.88);
        DonateButton.BackgroundTransparency = 0.88;
        DonateButton.TextTransparency = 0;
    end;

    local function chipAmount(p47) -- Line: 219
        -- upvalues: u4 (copy)
        local Attribute = p47:GetAttribute("Value");
        local v48 = Attribute == "MAX" and math.max(u4.balance, 0);

        if not v48 then
            local v49 = tonumber(Attribute);
            local math_max_ret = math.max(u4.balance, 0);
            v48 = math.min(v49, math_max_ret);
        end;

        return v48;
    end;

    local function renderPopup() -- Line: 224
        -- upvalues: u4 (copy), Popup (copy), fmt (copy), u24 (copy)
        local amount = u4.amount;
        local math_max_ret = math.max(u4.balance, 0);
        u4.amount = math.clamp(amount, 0, math_max_ret);
        Popup.BalanceRow.BalanceText.Text = fmt(u4.balance);
        Popup.AmountBox.AmountText.Text = fmt(u4.amount);
        Popup.Confirm.Right.AmountText.Text = fmt(u4.amount);
        local v50 = u4.amount > 0;
        Popup.Confirm:SetAttribute("BaseT", v50 and 0.88 or 0.95);
        Popup.Confirm.BackgroundTransparency = Popup.Confirm:GetAttribute("BaseT");
        Popup.Confirm.Label.TextTransparency = v50 and 0 or 0.55;
        Popup.Confirm.Right.AmountText.TextTransparency = v50 and 0 or 0.55;
        Popup.Confirm.Right.Icon.ImageTransparency = v50 and 0 or 0.55;
        local v51 = nil;

        for _, v in ipairs(u24) do
            local Attribute = v:GetAttribute("Value");
            local amount2 = u4.amount;
            local Attribute2 = v:GetAttribute("Value");
            local v52 = Attribute2 == "MAX" and math.max(u4.balance, 0);

            if not v52 then
                local v53 = tonumber(Attribute2);
                local math_max_ret2 = math.max(u4.balance, 0);
                v52 = math.min(v53, math_max_ret2);
            end;

            if amount2 == v52 and (v == u4.picked or not (v51 or Attribute ~= "MAX" and u4.amount ~= tonumber(Attribute))) then
                v51 = v;
            end;
        end;

        for _, v in ipairs(u24) do
            local v54;

            if u4.amount > 0 then
                v54 = v == v51;
            else
                v54 = false;
            end;

            v.SelStroke.Enabled = v54;
            local v55 = v54 and 0.76 or 0.92;
            v:SetAttribute("BaseT", v55);
            v.BackgroundTransparency = v55;
        end;
    end;

    local function render(p56) -- Line: 249
        -- upvalues: Panel (copy), u4 (copy), Popup (copy), renderFill (copy), renderMilestones (copy), renderPopup (copy)
        Panel.Title.Text = u4.testing and "HELP POWER THE TREE (TEST)" or "HELP POWER THE TREE";
        Popup.Title.Text = u4.testing and "DONATE (TEST)" or "DONATE";
        renderFill(p56);
        renderMilestones();
        renderPopup();
    end;

    local UDim2_fromScale_ret = UDim2.fromScale(0.5, 0.5);

    local function showGroup(u57, p58) -- Line: 259
        -- upvalues: u25 (ref), UDim2_fromScale_ret (copy), tween (copy), Quint (copy), Out (copy), Quad (copy), In (copy)
        local Scale = u57.Scale;

        if not p58 then
            local v59 = tween(u57, 0.14, Quad, In, {
                GroupTransparency = 1,
                Position = UDim2_fromScale_ret + UDim2.fromOffset(0, u25 * 6)
            });
            tween(Scale, 0.14, Quad, In, {
                Scale = u25 * 0.96
            });

            if v59 then
                v59.Completed:Once(function(p60) -- Line: 272
                    -- upvalues: u57 (copy)
                    if p60 == Enum.PlaybackState.Completed then
                        u57.Visible = false;
                    end;
                end);

                return;
            end;

            u57.Visible = false;

            return;
        end;

        u57.Visible = true;
        u57.GroupTransparency = 1;
        Scale.Scale = u25 * 0.94;
        u57.Position = UDim2_fromScale_ret + UDim2.fromOffset(0, u25 * 8);
        tween(u57, 0.2, Quint, Out, {
            GroupTransparency = 0,
            Position = UDim2_fromScale_ret
        });
        tween(Scale, 0.2, Quint, Out, {
            Scale = u25
        });
    end;

    local function showDim(p61) -- Line: 281
        -- upvalues: Dim (copy), tween (copy), Quad (copy), Out (copy), In (copy)
        if p61 then
            Dim.Visible = true;
            Dim.BackgroundTransparency = 1;
            tween(Dim, 0.16, Quad, Out, {
                BackgroundTransparency = 0.38
            });

            return;
        end;

        local v62 = tween(Dim, 0.14, Quad, In, {
            BackgroundTransparency = 1
        });

        if v62 then
            v62.Completed:Once(function(p63) -- Line: 289
                -- upvalues: Dim (ref)
                if p63 == Enum.PlaybackState.Completed then
                    Dim.Visible = false;
                end;
            end);

            return;
        end;

        Dim.Visible = false;
    end;

    local u64 = false;
    local u65 = false;
    local u66 = nil;

    local function openPopup() -- Line: 301
        -- upvalues: u65 (ref), u64 (ref), u4 (copy), renderPopup (copy), Dim (copy), tween (copy), Quad (copy), Out (copy), Popup (copy), u25 (ref), UDim2_fromScale_ret (copy), Quint (copy)
        if u65 or not u64 then
            return;
        end;

        u65 = true;
        u4.picked = nil;

        if u4.amount <= 0 then
            local math_max_ret = math.max(u4.balance, 0);
            u4.amount = math.min(100, math_max_ret);
        end;

        renderPopup();
        Dim.Visible = true;
        Dim.BackgroundTransparency = 1;
        tween(Dim, 0.16, Quad, Out, {
            BackgroundTransparency = 0.38
        });
        local v67 = Popup;
        local Scale = v67.Scale;
        v67.Visible = true;
        v67.GroupTransparency = 1;
        Scale.Scale = u25 * 0.94;
        v67.Position = UDim2_fromScale_ret + UDim2.fromOffset(0, u25 * 8);
        tween(v67, 0.2, Quint, Out, {
            GroupTransparency = 0,
            Position = UDim2_fromScale_ret
        });
        tween(Scale, 0.2, Quint, Out, {
            Scale = u25
        });
    end;

    local function closePopup() -- Line: 311
        -- upvalues: u65 (ref), u66 (ref), tween (copy), Dim (copy), Quad (copy), In (copy), showGroup (copy), Popup (copy)
        if not u65 then
            return;
        end;

        u65 = false;

        if u66 then
            u66.stop();
        end;

        local v68 = tween(Dim, 0.14, Quad, In, {
            BackgroundTransparency = 1
        });

        if v68 then
            v68.Completed:Once(function(p69) -- Line: 289
                -- upvalues: Dim (ref)
                if p69 == Enum.PlaybackState.Completed then
                    Dim.Visible = false;
                end;
            end);
        else
            Dim.Visible = false;
        end;

        showGroup(Popup, false);
    end;

    local function openPanel() -- Line: 319
        -- upvalues: u64 (ref), Panel (copy), u4 (copy), Popup (copy), renderFill (copy), renderMilestones (copy), renderPopup (copy), u25 (ref), UDim2_fromScale_ret (copy), tween (copy), Quint (copy), Out (copy)
        if u64 then
            return;
        end;

        u64 = true;
        Panel.Title.Text = u4.testing and "HELP POWER THE TREE (TEST)" or "HELP POWER THE TREE";
        Popup.Title.Text = u4.testing and "DONATE (TEST)" or "DONATE";
        renderFill(false);
        renderMilestones();
        renderPopup();
        local v70 = Panel;
        local Scale = v70.Scale;
        v70.Visible = true;
        v70.GroupTransparency = 1;
        Scale.Scale = u25 * 0.94;
        v70.Position = UDim2_fromScale_ret + UDim2.fromOffset(0, u25 * 8);
        tween(v70, 0.2, Quint, Out, {
            GroupTransparency = 0,
            Position = UDim2_fromScale_ret
        });
        tween(Scale, 0.2, Quint, Out, {
            Scale = u25
        });
    end;

    local function closePanel() -- Line: 326
        -- upvalues: u64 (ref), u65 (ref), u66 (ref), tween (copy), Dim (copy), Quad (copy), In (copy), showGroup (copy), Popup (copy), Panel (copy)
        if not u64 then
            return;
        end;

        u64 = false;

        if u65 then
            u65 = false;

            if u66 then
                u66.stop();
            end;

            local v71 = tween(Dim, 0.14, Quad, In, {
                BackgroundTransparency = 1
            });

            if v71 then
                v71.Completed:Once(function(p72) -- Line: 289
                    -- upvalues: Dim (ref)
                    if p72 == Enum.PlaybackState.Completed then
                        Dim.Visible = false;
                    end;
                end);
            else
                Dim.Visible = false;
            end;

            showGroup(Popup, false);
        end;

        showGroup(Panel, false);
    end;

    local Client = require(ReplicatedStorage:WaitForChild("ChristmasShop"):WaitForChild("Client"));
    local Menu = require(ReplicatedStorage.ChristmasShop:WaitForChild("Config")).Menu;

    local function onPanel() -- Line: 336
        -- upvalues: u64 (ref), u65 (ref)
        return u64 and not u65;
    end;

    local function onPopup() -- Line: 337
        -- upvalues: u65 (ref)
        return u65;
    end;

    local ImageTransparency = Milestones.Milestone1.Box.ClaimGlow.ImageTransparency;
    local u73 = {};
    local u74 = {};

    local function setWhiteGlow(p75, p76) -- Line: 385
        local math_min_ret2 = math.min(1 - p76, 0.99);
        p75.Bow.Glow.ImageTransparency = math_min_ret2;
        p75.Bow.Glow.Pulse.Scale = 1 + 0.04 * p76 / 0.55;
        p75.Ribbon.GlowLeft.ImageTransparency = math_min_ret2;
        p75.Ribbon.GlowRight.ImageTransparency = math_min_ret2;
    end;

    local function showHover(u77) -- Line: 393
        -- upvalues: Milestones (copy), u37 (copy), u73 (copy), tween (copy), Quad (copy), Out (copy), u74 (copy), RunService (ref), u64 (ref), u65 (ref), showHover (copy), GuiService (ref)
        local Claim2 = Milestones["Milestone" .. u77].Box.Claim;

        if u37[u77] then
            return;
        end;

        if u73[u77] then
            tween(Claim2.Bow.Pop, 0.15, Quad, Out, {
                Scale = 1.18
            });
        else
            tween(Claim2.Bow.Pop, 0.12, Quad, Out, {
                Scale = 1
            });
        end;

        if not u73[u77] or u74[u77] then
            return;
        end;

        u74[u77] = true;
        task.spawn(function() -- Line: 404
            -- upvalues: RunService (ref), u73 (ref), u77 (copy), u64 (ref), u65 (ref), Claim2 (copy), showHover (ref), u37 (ref), GuiService (ref), u74 (ref)
            local v78 = 0;
            local v79 = 0;

            while true do
                local v80 = RunService.RenderStepped:Wait();

                if u73[u77] and not (u64 and (not u65 and Claim2.Visible)) then
                    u73[u77] = nil;
                    showHover(u77);
                end;

                local v81 = u73[u77] and not u37[u77];
                local v82;

                if v81 then
                    v82 = v80;
                else
                    v82 = -v80;
                end;

                v78 = math.clamp(v78 + v82 / 0.15, 0, 1);
                v79 = v79 + v80;
                local success, result = pcall(function() -- Line: 81
                    -- upvalues: GuiService (ref)
                    return GuiService.ReducedMotionEnabled;
                end);

                if success then
                    success = result == true;
                end;

                local v83 = success and 1 or math.cos(v79 / 2 * 2 * 3.141592653589793) * 0.5 + 0.5;
                local v84 = Claim2;
                local v85 = v78 * (v83 * 0.30000000000000004 + 0.25);
                local math_min_ret2 = math.min(1 - v85, 0.99);
                v84.Bow.Glow.ImageTransparency = math_min_ret2;
                v84.Bow.Glow.Pulse.Scale = 1 + 0.04 * v85 / 0.55;
                v84.Ribbon.GlowLeft.ImageTransparency = math_min_ret2;
                v84.Ribbon.GlowRight.ImageTransparency = math_min_ret2;

                if v78 <= 0 and not v81 then
                    u74[u77] = nil;

                    return;
                end;
            end;
        end);
    end;

    local function setHovering(p86, p87) -- Line: 422
        -- upvalues: u73 (copy), u65 (ref), showHover (copy)
        u73[p86] = p87 and not u65 or nil;
        showHover(p86);
    end;

    local function showClaimed(p88) -- Line: 427
        -- upvalues: Milestones (copy), u4 (copy), Goals (copy), script_Parent (copy), u2 (ref), tween (copy), Quint (copy), Out (copy)
        local Box = Milestones["Milestone" .. p88].Box;
        local v89 = u4.total >= Goals[p88] and (script_Parent:GetAttribute("Icon" .. p88) or u4.claimed[p88] and u4.icons[p88]);
        Milestones["Milestone" .. p88].Box.Reward.Image = v89 or u2[p88];
        Box.Claimed.Visible = true;
        Box.Claimed.Pop.Scale = 1.35;
        Box.Claimed.TextTransparency = 1;
        tween(Box.Claimed.Pop, 0.26, Quint, Out, {
            Scale = 1
        });
        tween(Box.Claimed, 0.26, Quint, Out, {
            TextTransparency = 0
        });
    end;

    local math_random_ret = math.random(1, 2);
    local u90 = {};

    local function hookButton(u91, u92, u93) -- Line: 339
        -- upvalues: tween (copy), Quad (copy), Out (copy), Client (copy), Menu (copy)
        local PressScale = u91:FindFirstChild("PressScale");

        if u91:GetAttribute("BaseT") == nil then
            u91:SetAttribute("BaseT", u91.BackgroundTransparency);
        end;

        local BackgroundColor3 = u91.BackgroundColor3;
        local u94 = u91.BackgroundTransparency < 0.05;

        local function hover(p95) -- Line: 345
            -- upvalues: u91 (copy), u94 (copy), tween (ref), Quad (ref), Out (ref), BackgroundColor3 (copy)
            local Attribute = u91:GetAttribute("BaseT");

            if Attribute >= 0.99 then
                return;
            end;

            if u94 then
                tween(u91, 0.12, Quad, Out, {
                    BackgroundColor3 = p95 and BackgroundColor3:Lerp(Color3.new(1, 1, 1), 0.15) or BackgroundColor3
                });

                return;
            end;

            local v96 = {};

            if p95 then
                Attribute = math.max(Attribute - 0.06, 0) or Attribute;
            end;

            v96.BackgroundTransparency = Attribute;
            tween(u91, 0.12, Quad, Out, v96);
        end;

        local function press(p97) -- Line: 354
            -- upvalues: PressScale (copy), tween (ref), Quad (ref), Out (ref)
            if PressScale then
                tween(PressScale, 0.09, Quad, Out, {
                    Scale = p97 and 0.94 or 1
                });
            end;
        end;

        u91.MouseEnter:Connect(function() -- Line: 358
            -- upvalues: hover (copy)
            hover(true);
        end);
        u91.MouseLeave:Connect(function() -- Line: 359
            -- upvalues: hover (copy), PressScale (copy), tween (ref), Quad (ref), Out (ref)
            hover(false);

            if PressScale then
                tween(PressScale, 0.09, Quad, Out, {
                    Scale = 1
                });
            end;
        end);
        u91.MouseButton1Down:Connect(function() -- Line: 360
            -- upvalues: PressScale (copy), tween (ref), Quad (ref), Out (ref)
            if PressScale then
                tween(PressScale, 0.09, Quad, Out, {
                    Scale = 0.94
                });
            end;
        end);
        u91.MouseButton1Up:Connect(function() -- Line: 361
            -- upvalues: PressScale (copy), tween (ref), Quad (ref), Out (ref)
            if PressScale then
                tween(PressScale, 0.09, Quad, Out, {
                    Scale = 1
                });
            end;
        end);

        if u93 then
            Client.hoverSound(u91, u93);
        end;

        u91.Activated:Connect(function() -- Line: 363
            -- upvalues: u93 (copy), Client (ref), Menu (ref), u92 (copy)
            if u93 and u93() then
                Client.sound(Menu.Click);
            end;

            u92();
        end);
    end;

    for i, v in ipairs({ 4612384643, 95806542857011 }) do
        local Sound = Instance.new("Sound");
        Sound.Name = "Claim" .. i;
        Sound.SoundId = "rbxassetid://" .. v;
        Sound.Volume = 0.6;
        Sound.Parent = TreeDonationGui;
        u90[i] = Sound;
    end;

    local function playClaim(u98) -- Line: 447
        -- upvalues: math_random_ret (ref), u90 (copy), Milestones (copy), GuiService (ref), tween (copy), Quad (copy), Out (copy), showClaimed (copy), RunService (ref), ImageTransparency (copy)
        math_random_ret = math_random_ret % #u90 + 1;
        local v99 = u90[math_random_ret];

        if not v99.IsLoaded then
            v99 = u90[1];
        end;

        v99.TimePosition = 0;
        v99:Play();
        local v100 = Milestones["Milestone" .. u98];
        local Box = v100.Box;
        local Claim2 = v100.Box.Claim;
        local success, result = pcall(function() -- Line: 81
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled;
        end);

        if success then
            success = result == true;
        end;

        if success then
            Claim2.Bow.Pop.Scale = 1;

            return;
        end;

        local Bow = Claim2.Bow;
        local StripLeft = Claim2.Ribbon.StripLeft;
        local StripRight = Claim2.Ribbon.StripRight;
        local Position = Bow.Position;
        local Position2 = StripLeft.Position;
        local Position3 = StripRight.Position;
        local Transparency = Claim2.Edge.Transparency;
        local ZIndex = v100.ZIndex;
        v100.ZIndex = ZIndex + 1;
        tween(Bow.Pop, 0.1, Quad, Out, {
            Scale = 1.18
        });
        tween(StripLeft, 0.22, Quad, Out, {
            Position = Position2 - UDim2.fromOffset(52, 0)
        });
        tween(StripRight, 0.22, Quad, Out, {
            Position = Position3 + UDim2.fromOffset(52, 0)
        });
        Box.Flash.UIStroke.Transparency = 0;
        v100.BoxGlow.ImageTransparency = 0.45;
        tween(Box.Flash.UIStroke, 0.7, Quad, Out, {
            Transparency = 1
        });
        tween(v100.BoxGlow, 0.7, Quad, Out, {
            ImageTransparency = 1
        });
        task.delay(0.154, function() -- Line: 473
            -- upvalues: tween (ref), Claim2 (copy), Quad (ref), Out (ref), Box (copy), showClaimed (ref), u98 (copy)
            tween(Claim2, 0.12, Quad, Out, {
                BackgroundTransparency = 1
            });
            tween(Claim2.Edge, 0.12, Quad, Out, {
                Transparency = 1
            });
            tween(Box.ClaimGlow, 0.12, Quad, Out, {
                ImageTransparency = 1
            });
            showClaimed(u98);
        end);
        local v101 = math.random() < 0.5 and -1 or 1;
        local os_clock_ret = os.clock();
        local v102;

        repeat
            local v103 = (os.clock() - os_clock_ret) / 0.32;
            v102 = math.min(v103, 1);
            Bow.Position = Position + UDim2.fromOffset(v101 * 10 * v102, math.sin(v102 * 3.141592653589793 * 0.7) * -22);
            Bow.Rotation = v101 * 10 * v102;
            Bow.Picture.ImageTransparency = math.clamp((v102 - 0.4) / 0.6, 0, 1);
            RunService.RenderStepped:Wait();
        until v102 >= 1;

        local ClaimGlow = Box.ClaimGlow;
        Claim2.Visible = false;
        ClaimGlow.Visible = false;
        local Edge = Claim2.Edge;
        local ClaimGlow2 = Box.ClaimGlow;
        Claim2.BackgroundTransparency = 0;
        Edge.Transparency = Transparency;
        ClaimGlow2.ImageTransparency = ImageTransparency;
        local Picture = Bow.Picture;
        local Pop = Bow.Pop;
        Bow.Position = Position;
        Bow.Rotation = 0;
        Picture.ImageTransparency = 0;
        Pop.Scale = 1;
        StripLeft.Position = Position2;
        StripRight.Position = Position3;
        v100.ZIndex = ZIndex;
    end;

    local function playUnlock(p104) -- Line: 497
        -- upvalues: Milestones (copy), tween (copy), Out (copy), Quad (copy), ImageTransparency (copy), GuiService (ref)
        local v105 = Milestones["Milestone" .. p104];
        local PressScale = v105.Box.Claim:FindFirstChild("PressScale");

        if PressScale then
            PressScale.Scale = 0.6;
            tween(PressScale, 0.35, Enum.EasingStyle.Back, Out, {
                Scale = 1
            });
        end;

        v105.Box.ClaimGlow.ImageTransparency = 1;
        tween(v105.Box.ClaimGlow, 0.35, Quad, Out, {
            ImageTransparency = ImageTransparency
        });
        local success, result = pcall(function() -- Line: 81
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled;
        end);

        if success then
            success = result == true;
        end;

        if not success then
            v105.Box.Flash.UIStroke.Transparency = 0;
            v105.BoxGlow.ImageTransparency = 0.3;
            tween(v105.Box.Flash.UIStroke, 0.9, Quad, Out, {
                Transparency = 1
            });
            tween(v105.BoxGlow, 0.9, Quad, Out, {
                ImageTransparency = 1
            });
        end;
    end;

    local function showGot(p106, p107) -- Line: 514
        -- upvalues: ReplicatedStorage (ref), u4 (copy)
        local Fishing = ReplicatedStorage:FindFirstChild("Fishing");

        if Fishing and (p107 and u4.icons[p106]) then
            require(Fishing.CatchPopup).show("Christmas", {
                Title = "YOU GOT",
                Name = string.upper(p107),
                Icon = u4.icons[p106]
            });
        end;
    end;

    for i = 1, #Goals do
        local Claim2 = Milestones["Milestone" .. i].Box.Claim;
        hookButton(Claim2, function() -- Line: 523
            -- upvalues: u37 (copy), i (copy), u4 (copy), Goals (copy), tween (copy), Claim2 (copy), Quad (copy), Out (copy), Claim (copy), u64 (ref), u65 (ref), u66 (ref), Dim (copy), In (copy), showGroup (copy), Popup (copy), Panel (copy), showGot (copy), playClaim (copy), u73 (copy), renderMilestones (copy), showHover (copy)
            if u37[i] or (u4.claimed[i] or u4.total < Goals[i]) then
                return;
            end;

            u37[i] = true;
            tween(Claim2.Bow.Pop, 0.06, Quad, Out, {
                Scale = 0.95
            });
            local v108 = i;
            local v109, v110, v111, v112 = pcall(Claim.InvokeServer, Claim, v108);
            local v113;

            if v109 and v110 == true then
                u4.icons[v108] = v111;
                v113 = true;
            else
                v113 = false;
                v112 = nil;
            end;

            if v113 then
                u4.claimed[i] = true;

                if u64 then
                    u64 = false;

                    if u65 then
                        u65 = false;

                        if u66 then
                            u66.stop();
                        end;

                        local v114 = tween(Dim, 0.14, Quad, In, {
                            BackgroundTransparency = 1
                        });

                        if v114 then
                            v114.Completed:Once(function(p115) -- Line: 289
                                -- upvalues: Dim (ref)
                                if p115 == Enum.PlaybackState.Completed then
                                    Dim.Visible = false;
                                end;
                            end);
                        else
                            Dim.Visible = false;
                        end;

                        showGroup(Popup, false);
                    end;

                    showGroup(Panel, false);
                end;

                task.delay(0.15, showGot, i, v112);
                playClaim(i);
                u73[i] = nil;
            end;

            u37[i] = nil;
            renderMilestones();

            if not v113 then
                showHover(i);
            end;
        end, function() -- Line: 538
            -- upvalues: u64 (ref), u65 (ref), u37 (copy), i (copy), u4 (copy), Goals (copy)
            return u64 and not u65 and not (u37[i] or u4.claimed[i]) and u4.total >= Goals[i];
        end);
        Claim2.MouseEnter:Connect(function() -- Line: 541
            -- upvalues: i (copy), u73 (copy), u65 (ref), showHover (copy)
            local v116 = i;
            u73[v116] = not u65 or nil;
            showHover(v116);
        end);
        Claim2.MouseLeave:Connect(function() -- Line: 542
            -- upvalues: i (copy), u73 (copy), showHover (copy)
            local v117 = i;
            u73[v117] = nil;
            showHover(v117);
        end);
        Claim2.Bow.Glow.ImageTransparency = 0.99;
        Claim2.Bow.Glow.Pulse.Scale = 1;
        Claim2.Ribbon.GlowLeft.ImageTransparency = 0.99;
        Claim2.Ribbon.GlowRight.ImageTransparency = 0.99;
        local _ = i;
    end;

    task.spawn(function() -- Line: 545
        -- upvalues: Milestones (copy), ContentProvider (ref)
        local Claim2 = Milestones.Milestone1.Box.Claim;
        ContentProvider:PreloadAsync({
            Claim2.Bow.Picture,
            Claim2.Bow.Glow,
            Claim2.Ribbon.StripLeft,
            Claim2.Ribbon.StripRight,
            Claim2.Ribbon.GlowLeft,
            Claim2.Ribbon.GlowRight
        });
    end);

    local function setAmount(p118, p119) -- Line: 550
        -- upvalues: u4 (copy), renderPopup (copy)
        u4.picked = p119;
        local math_max_ret = math.max(u4.balance, 0);
        u4.amount = math.clamp(p118, 0, math_max_ret);
        renderPopup();
    end;

    hookButton(Panel.DonateButton, openPopup, onPanel);
    hookButton(Popup.Close, closePopup, onPopup);
    hookButton(Popup.Minus, function() -- Line: 558
        -- upvalues: u4 (copy), renderPopup (copy)
        local v120 = u4.amount - 10;
        u4.picked = nil;
        local math_max_ret = math.max(u4.balance, 0);
        u4.amount = math.clamp(v120, 0, math_max_ret);
        renderPopup();
    end, onPopup);
    hookButton(Popup.Plus, function() -- Line: 559
        -- upvalues: u4 (copy), renderPopup (copy)
        local v121 = u4.amount + 10;
        u4.picked = nil;
        local math_max_ret = math.max(u4.balance, 0);
        u4.amount = math.clamp(v121, 0, math_max_ret);
        renderPopup();
    end, onPopup);

    for _, v in ipairs(u24) do
        hookButton(v, function() -- Line: 561
            -- upvalues: v (copy), u4 (copy), renderPopup (copy)
            local Attribute = v:GetAttribute("Value");
            local v122 = Attribute == "MAX" and math.max(u4.balance, 0);

            if not v122 then
                local v123 = tonumber(Attribute);
                local math_max_ret = math.max(u4.balance, 0);
                v122 = math.min(v123, math_max_ret);
            end;

            u4.picked = v;
            local math_max_ret = math.max(u4.balance, 0);
            u4.amount = math.clamp(v122, 0, math_max_ret);
            renderPopup();
        end, onPopup);
    end;

    local u124 = false;

    local function canDonate() -- Line: 566
        -- upvalues: u65 (ref), u124 (ref), u4 (copy)
        local v125 = u65 and not u124;

        if v125 then
            if u4.amount > 0 then
                v125 = u4.amount <= math.max(u4.balance, 0);
            else
                v125 = false;
            end;
        end;

        return v125;
    end;

    local function donate() -- Line: 569
        -- upvalues: u65 (ref), u124 (ref), u4 (copy), Donate (copy), u66 (ref), tween (copy), Dim (copy), Quad (copy), In (copy), showGroup (copy), Popup (copy)
        local v126 = u65 and not u124;

        if v126 then
            if u4.amount > 0 then
                v126 = u4.amount <= math.max(u4.balance, 0);
            else
                v126 = false;
            end;
        end;

        if not v126 then
            return;
        end;

        u124 = true;
        local success, result = pcall(Donate.InvokeServer, Donate, u4.amount);

        if success then
            success = result == true;
        end;

        u124 = false;

        if success then
            if not u65 then
                return;
            end;

            u65 = false;

            if u66 then
                u66.stop();
            end;

            local v127 = tween(Dim, 0.14, Quad, In, {
                BackgroundTransparency = 1
            });

            if v127 then
                v127.Completed:Once(function(p128) -- Line: 289
                    -- upvalues: Dim (ref)
                    if p128 == Enum.PlaybackState.Completed then
                        Dim.Visible = false;
                    end;
                end);
            else
                Dim.Visible = false;
            end;

            showGroup(Popup, false);
        end;
    end;

    u66 = Client.holdButton(Popup.Confirm, Client.buildPops(Popup.BalanceRow.Icon, Popup.Scale, TreeDonationGui.DisplayOrder + 1), canDonate, donate);
    local Text = Popup.Confirm.Label.Text;
    local u129 = 0;
    hookButton(Popup.Confirm, function() -- Line: 578
        -- upvalues: u65 (ref), u124 (ref), u4 (copy), Client (copy), Menu (copy), u129 (ref), Popup (copy), Text (copy)
        local v130 = u65 and not u124;

        if v130 then
            if u4.amount > 0 then
                v130 = u4.amount <= math.max(u4.balance, 0);
            else
                v130 = false;
            end;
        end;

        if not v130 then
            return;
        end;

        Client.sound(Menu.Click);
        local os_clock_ret = os.clock();
        u129 = os_clock_ret;
        Popup.Confirm.Label.Text = "HOLD TO DONATE";
        task.delay(Menu.HintTime, function() -- Line: 584
            -- upvalues: u129 (ref), os_clock_ret (copy), Popup (ref), Text (ref)
            if u129 == os_clock_ret then
                Popup.Confirm.Label.Text = Text;
            end;
        end);
    end);
    Client.hoverSound(Popup.Confirm, canDonate);
    Dim.Activated:Connect(closePopup);

    local function insideZone(p131) -- Line: 591
        -- upvalues: CollectionService (ref), u3 (copy)
        for _, v in ipairs(CollectionService:GetTagged(u3)) do
            if v:IsA("BasePart") and v:IsDescendantOf(workspace) then
                local v132 = v.CFrame:PointToObjectSpace(p131);
                local v133 = v.Size / 2;

                if v:IsA("Part") and v.Shape == Enum.PartType.Cylinder then
                    local math_min_ret2 = math.min(v133.Y, v133.Z);

                    if math.abs(v132.X) <= v133.X and v132.Y * v132.Y + v132.Z * v132.Z <= math_min_ret2 * math_min_ret2 then
                        return true;
                    end;
                elseif math.abs(v132.X) <= v133.X and (math.abs(v132.Y) <= v133.Y and math.abs(v132.Z) <= v133.Z) then
                    return true;
                end;
            end;
        end;

        return false;
    end;

    local u134 = false;
    local OpenButton = TreeDonationGui:WaitForChild("OpenButton");
    local BackgroundTransparency = OpenButton.BackgroundTransparency;
    local TextStrokeTransparency = OpenButton.TextStrokeTransparency;
    local NumberValue = Instance.new("NumberValue");
    local u135 = false;
    local Vector2_zero = Vector2.zero;
    local u136 = 1;

    local function drawButton() -- Line: 614
        -- upvalues: NumberValue (copy), u136 (ref), OpenButton (copy), Vector2_zero (ref)
        local Value = NumberValue.Value;
        local v137 = u136 * (0.6 + 0.4 * Value);
        OpenButton.Size = UDim2.fromOffset(240 * v137, 48 * v137);
        OpenButton.TextSize = 25 * v137;
        OpenButton.Position = UDim2.fromOffset(Vector2_zero.X, Vector2_zero.Y + u136 * 16 * (1 - Value));
        OpenButton.Visible = Value > 0.01;
    end;

    NumberValue.Changed:Connect(function(p138) -- Line: 622
        -- upvalues: OpenButton (copy), BackgroundTransparency (copy), TextStrokeTransparency (copy), drawButton (copy)
        local math_clamp_ret = math.clamp(p138, 0, 1);
        OpenButton.BackgroundTransparency = 1 - (1 - BackgroundTransparency) * math_clamp_ret;
        OpenButton.TextTransparency = 1 - math_clamp_ret;
        OpenButton.TextStrokeTransparency = 1 - (1 - TextStrokeTransparency) * math_clamp_ret;
        drawButton();
    end);

    local function showButton(p139) -- Line: 629
        -- upvalues: u135 (ref), tween (copy), NumberValue (copy), Out (copy), Quad (copy), In (copy)
        if p139 == u135 then
            return;
        end;

        u135 = p139;

        if p139 then
            tween(NumberValue, 0.35, Enum.EasingStyle.Back, Out, {
                Value = 1
            });

            return;
        end;

        tween(NumberValue, 0.2, Quad, In, {
            Value = 0
        });
    end;

    local function placeButton(p140) -- Line: 638
        -- upvalues: Client (copy), TreeDonationGui (copy), u135 (ref), tween (copy), NumberValue (copy), Quad (copy), In (copy), Vector2_zero (ref), u136 (ref), drawButton (copy), Out (copy)
        local v141, v142, v143, v144 = Client.barSpot(TreeDonationGui);

        if not (p140 and v144) then
            if u135 == false then
                return;
            end;

            u135 = false;
            tween(NumberValue, 0.2, Quad, In, {
                Value = 0
            });

            return;
        end;

        local math_max_ret = math.max(v143, 0.9);
        local v145 = math_max_ret * 24;
        local v146 = v142 - 38 * v143 - v145;

        if v146 - v145 < 60 then
            v146 = v142 + 45 * v143 + v145;
        end;

        Vector2_zero = Vector2.new(v141, v146);
        u136 = math_max_ret;
        drawButton();

        if u135 == true then
            return;
        end;

        u135 = true;
        tween(NumberValue, 0.35, Enum.EasingStyle.Back, Out, {
            Value = 1
        });
    end;

    hookButton(OpenButton, function() -- Line: 654
        -- upvalues: u134 (ref), u64 (ref), Panel (copy), u4 (copy), Popup (copy), renderFill (copy), renderMilestones (copy), renderPopup (copy), u25 (ref), UDim2_fromScale_ret (copy), tween (copy), Quint (copy), Out (copy), Client (copy), TreeDonationGui (copy), u135 (ref), NumberValue (copy), Quad (copy), In (copy)
        if not u134 then
            return;
        end;

        if not u64 then
            u64 = true;
            Panel.Title.Text = u4.testing and "HELP POWER THE TREE (TEST)" or "HELP POWER THE TREE";
            Popup.Title.Text = u4.testing and "DONATE (TEST)" or "DONATE";
            renderFill(false);
            renderMilestones();
            renderPopup();
            local v147 = Panel;
            local Scale = v147.Scale;
            v147.Visible = true;
            v147.GroupTransparency = 1;
            Scale.Scale = u25 * 0.94;
            v147.Position = UDim2_fromScale_ret + UDim2.fromOffset(0, u25 * 8);
            tween(v147, 0.2, Quint, Out, {
                GroupTransparency = 0,
                Position = UDim2_fromScale_ret
            });
            tween(Scale, 0.2, Quint, Out, {
                Scale = u25
            });
        end;

        local _, _, _, _ = Client.barSpot(TreeDonationGui);

        if u135 == false then
            return;
        end;

        u135 = false;
        tween(NumberValue, 0.2, Quad, In, {
            Value = 0
        });
    end, function() -- Line: 658
        -- upvalues: u134 (ref), u135 (ref)
        return u134 and u135;
    end);
    hookButton(Panel:WaitForChild("Close"), closePanel, onPanel);
    local u148 = 0;
    RunService.Heartbeat:Connect(function(p149) -- Line: 661
        -- upvalues: u148 (ref), LocalPlayer (ref), script_Parent (copy), insideZone (copy), u134 (ref), u64 (ref), u65 (ref), u66 (ref), tween (copy), Dim (copy), Quad (copy), In (copy), showGroup (copy), Popup (copy), Panel (copy), placeButton (copy)
        u148 = u148 + p149;

        if u148 < 0.1 then
            return;
        end;

        u148 = 0;
        local Character = LocalPlayer.Character;
        local v150;

        if Character then
            v150 = Character:FindFirstChild("HumanoidRootPart");
        else
            v150 = Character;
        end;

        if Character then
            Character = Character:FindFirstChildOfClass("Humanoid");
        end;

        local v151;

        if v150 == nil or (Character == nil or (Character.Health <= 0 or script_Parent:GetAttribute("Ready") ~= true)) then
            v151 = false;
        else
            v151 = insideZone(v150.Position);
        end;

        if v151 ~= u134 then
            u134 = v151;

            if not v151 and u64 then
                u64 = false;

                if u65 then
                    u65 = false;

                    if u66 then
                        u66.stop();
                    end;

                    local v152 = tween(Dim, 0.14, Quad, In, {
                        BackgroundTransparency = 1
                    });

                    if v152 then
                        v152.Completed:Once(function(p153) -- Line: 289
                            -- upvalues: Dim (ref)
                            if p153 == Enum.PlaybackState.Completed then
                                Dim.Visible = false;
                            end;
                        end);
                    else
                        Dim.Visible = false;
                    end;

                    showGroup(Popup, false);
                end;

                showGroup(Panel, false);
            end;
        end;

        if v151 then
            v151 = not u64;
        end;

        placeButton(v151);
    end);
    script_Parent:GetAttributeChangedSignal("Total"):Connect(function() -- Line: 677
        -- upvalues: u4 (copy), readState (copy), renderFill (copy), renderPopup (copy), Goals (copy), u64 (ref), renderMilestones (copy), playUnlock (copy)
        local total2 = u4.total;
        readState();
        renderFill(total2 < u4.total);
        renderPopup();
        local u154 = {};

        for i, v in ipairs(Goals) do
            if total2 < v and v <= u4.total then
                table.insert(u154, i);
            end;
        end;

        if #u154 == 0 or not u64 then
            renderMilestones();

            return;
        end;

        task.delay(0.5, function() -- Line: 689
            -- upvalues: renderMilestones (ref), u154 (copy), playUnlock (ref)
            renderMilestones();

            for _, v in ipairs(u154) do
                playUnlock(v);
            end;
        end);
    end);

    for _, v in { "Gingerbread", "TreeTestGingerbread" } do
        LocalPlayer:GetAttributeChangedSignal(v):Connect(function() -- Line: 696
            -- upvalues: readState (copy), renderPopup (copy)
            readState();
            renderPopup();
        end);
    end;

    for _, v in { "Testing", "Rewards", "Goals" } do
        script_Parent:GetAttributeChangedSignal(v):Connect(function() -- Line: 702
            -- upvalues: readState (copy), Panel (copy), u4 (copy), Popup (copy), renderFill (copy), renderMilestones (copy), renderPopup (copy)
            readState();
            Panel.Title.Text = u4.testing and "HELP POWER THE TREE (TEST)" or "HELP POWER THE TREE";
            Popup.Title.Text = u4.testing and "DONATE (TEST)" or "DONATE";
            renderFill(false);
            renderMilestones();
            renderPopup();
        end);
    end;

    LocalPlayer:GetAttributeChangedSignal("TreeClaimed"):Connect(function() -- Line: 707
        -- upvalues: readState (copy), renderMilestones (copy)
        readState();
        renderMilestones();
    end);
    Panel.Visible = false;
    Popup.Visible = false;
    Dim.Visible = false;
    Panel.Title.Text = u4.testing and "HELP POWER THE TREE (TEST)" or "HELP POWER THE TREE";
    Popup.Title.Text = u4.testing and "DONATE (TEST)" or "DONATE";
    renderFill(false);
    renderMilestones();
    renderPopup();
end;

return v1;