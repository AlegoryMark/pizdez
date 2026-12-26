-- ModuleScript: Impl
-- Path: Players/Justice_Coder/PlayerGui/serverlist/LocalScript/Impl

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local Players = game:GetService("Players");
    local ReplicatedStorage = game:GetService("ReplicatedStorage");
    local HttpService = game:GetService("HttpService");
    local UserInputService = game:GetService("UserInputService");
    local TeleportService = game:GetService("TeleportService");
    local TweenService = game:GetService("TweenService");
    local ogclick = p1:FindFirstChild("ogclick");

    local function playClickSfx() -- Line: 10
        -- upvalues: ogclick (copy)
        if ogclick then
            ogclick:Play();
        end;
    end;

    local LocalPlayer = Players.LocalPlayer;
    LocalPlayer:GetMouse();
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
    local v2 = {
        ["United States"] = "US",
        Canada = "CA",
        Mexico = "MX",
        Brazil = "BR",
        ["United Kingdom"] = "GB",
        Germany = "DE",
        France = "FR",
        Poland = "PL",
        Spain = "ES",
        Netherlands = "NL",
        Sweden = "SE",
        Italy = "IT",
        Finland = "FI",
        Turkey = "TR",
        Ireland = "IE",
        Norway = "NO",
        Denmark = "DK",
        Russia = "RU",
        Japan = "JP",
        Singapore = "SG",
        Australia = "AU",
        India = "IN",
        ["Hong Kong"] = "HK",
        ["South Korea"] = "KR",
        Philippines = "PH",
        Vietnam = "VN",
        Thailand = "TH",
        Indonesia = "ID",
        China = "CN",
        Taiwan = "TW"
    };
    local utf8_char_ret = utf8.char(127760);
    local u3 = {};
    local u4 = {};
    local u5 = {};
    local u6 = 0;
    local u7 = {};
    local u8 = {};
    local u9 = {};
    local u10 = 0;
    local u11 = 0;

    for i, v in pairs(v2) do
        local string_upper_ret = string.upper((tostring(v)));
        u3[i] = string_upper_ret;
        u4[string_upper_ret] = i;
        u5[string.lower(i)] = i;
    end;

    local u12 = {
        us = "United States",
        usa = "United States",
        ["u.s."] = "United States",
        ["united states of america"] = "United States",
        uk = "United Kingdom",
        ["great britain"] = "United Kingdom",
        england = "United Kingdom",
        korea = "South Korea",
        ["republic of korea"] = "South Korea"
    };

    local function trimregiontoken(p13) -- Line: 77
        return type(p13) ~= "string" and "" or p13:gsub("^%s+", ""):gsub("%s+$", "");
    end;

    local function flagfromcountrycode(p14) -- Line: 84
        -- upvalues: utf8_char_ret (copy)
        local string_upper_ret = string.upper(type(p14) ~= "string" and "" or p14:gsub("^%s+", ""):gsub("%s+$", ""));

        if #string_upper_ret ~= 2 then
            return utf8_char_ret;
        end;

        local string_byte_ret = string.byte(string_upper_ret, 1);
        local string_byte_ret2 = string.byte(string_upper_ret, 2);

        if not (string_byte_ret and string_byte_ret2) then
            return utf8_char_ret;
        end;

        if string_byte_ret < 65 or (string_byte_ret > 90 or (string_byte_ret2 < 65 or string_byte_ret2 > 90)) then
            return utf8_char_ret;
        end;

        return utf8.char(string_byte_ret + 127397, string_byte_ret2 + 127397);
    end;

    local function normalizecountry(p15) -- Line: 100
        -- upvalues: u4 (copy), u3 (copy), u5 (copy), u12 (copy), normalizecountry (copy)
        local v16 = tostring(p15 or "");
        local v17 = type(v16) ~= "string" and "" or v16:gsub("^%s+", ""):gsub("%s+$", "");

        if v17 == "" then
            return nil, nil;
        end;

        local string_upper_ret = string.upper(v17);

        if u4[string_upper_ret] then
            return u4[string_upper_ret], string_upper_ret;
        end;

        if u3[v17] then
            return v17, u3[v17];
        end;

        local string_lower_ret = string.lower(v17);
        local v18 = u5[string_lower_ret];

        if v18 then
            return v18, u3[v18];
        end;

        local v19 = u12[string_lower_ret];

        if v19 and u3[v19] then
            return v19, u3[v19];
        end;

        local v20 = v17:match(".*,%s*(.+)$");

        if v20 and v20 ~= v17 then
            local v21, v22 = normalizecountry(v20);

            if v21 then
                return v21, v22;
            end;
        end;

        local v23 = string.upper(v17):match("^([A-Z][A-Z])[%s%-%_/]");

        if v23 and u4[v23] then
            return u4[v23], v23;
        end;

        if string.find(string_lower_ret, "united states", 1, true) then
            return "United States", "US";
        end;

        if string.find(string_lower_ret, "united kingdom", 1, true) or string.find(string_lower_ret, "great britain", 1, true) then
            return "United Kingdom", "GB";
        end;

        if string.find(string_lower_ret, "south korea", 1, true) or string.find(string_lower_ret, "korea", 1, true) then
            return "South Korea", "KR";
        end;

        return nil, nil;
    end;

    local u24 = {};
    local v25 = { {
            Name = "NOT FULL",
            Id = "NotFull",
            Default = false
        } };

    local function resolveserverregiondisplay(p26) -- Line: 152
        -- upvalues: normalizecountry (copy), flagfromcountrycode (copy), utf8_char_ret (copy)
        local v27 = tostring(p26 and (p26.region or "") or "");
        local v28 = type(v27) ~= "string" and "" or v27:gsub("^%s+", ""):gsub("%s+$", "");
        local v29 = tostring(p26 and (p26.country or (p26.countryName or p26.country_code or (p26.countryCode or ""))) or "");
        local v30, v31 = normalizecountry(type(v29) ~= "string" and "" or v29:gsub("^%s+", ""):gsub("%s+$", ""));

        if not v30 then
            v30, v31 = normalizecountry(v28);
        end;

        return v30 or ((v28 == "" or not v28) and "Unknown" or v28), v30 or ((v28 == "" or not v28) and "Unknown" or v28), v31 and flagfromcountrycode(v31) or utf8_char_ret;
    end;

    for i, v in pairs({
        NA = { "United States", "Canada", "Mexico" },
        SA = { "Brazil" },
        EU = { "United Kingdom", "Germany", "France", "Poland", "Spain", "Netherlands", "Sweden", "Italy", "Finland", "Turkey", "Ireland", "Norway", "Denmark", "Russia" },
        ASIA = { "Japan", "Singapore", "India", "Hong Kong", "South Korea", "Philippines", "Vietnam", "Thailand", "Indonesia", "China", "Taiwan" },
        OCE = { "Australia" }
    }) do
        local v32 = i;

        for _, v3 in ipairs(v) do
            u24[v3] = v32;
        end;
    end;

    local u33 = {
        NA = {
            NA = 0,
            SA = 120,
            EU = 100,
            ASIA = 180,
            OCE = 220
        },
        SA = {
            NA = 120,
            SA = 0,
            EU = 180,
            ASIA = 300,
            OCE = 300
        },
        EU = {
            NA = 100,
            SA = 180,
            EU = 0,
            ASIA = 160,
            OCE = 280
        },
        ASIA = {
            NA = 180,
            SA = 300,
            EU = 160,
            ASIA = 0,
            OCE = 130
        },
        OCE = {
            NA = 220,
            SA = 300,
            EU = 280,
            ASIA = 130,
            OCE = 0
        }
    };
    local Serverlist = p1.Parent.Serverlist;
    local Bg = Serverlist.Bg;
    local Buttons = Serverlist.Buttons;
    local SearchBarFrame = Serverlist.SearchBarFrame;
    local PageFrame = Serverlist.PageFrame;
    local FilterFrame = Bg.FilterFrame;
    local _ = Bg.FriendJoin.FriendScroller;
    local sortby = FilterFrame.sortby;
    local countryscroller = sortby.Parent.countryscroller;
    local u34 = false;
    local u35 = {
        openMode = nil,
        tweentime = 0.1,
        scrollerlodefault = 50,
        arrowclosed = 90,
        arrowopen = -90,
        tween = nil,
        version = 0,
        countriesArrow = nil,
        sortby = sortby,
        countriesBtn = FilterFrame:FindFirstChild("countries"),
        scroller = countryscroller,
        openSize = countryscroller.Size,
        closedSize = UDim2.new(countryscroller.Size.X.Scale, countryscroller.Size.X.Offset, 0, 0),
        sortitems = {
            players = true,
            uptime = true,
            kills = true,
            minkills = true,
            maxkills = true,
            tagbox = true
        },
        sortbyArrow = sortby:FindFirstChild("ImageButton"),
        arrowTweens = {}
    };
    local v36 = u35.countriesBtn and u35.countriesBtn:FindFirstChild("ImageButton");
    u35.countriesArrow = v36;
    local v37 = {};

    for _, child in ipairs(FilterFrame:GetChildren()) do
        if child:IsA("GuiObject") and child ~= countryscroller then
            table.insert(v37, child);
        end;
    end;

    table.sort(v37, function(p38, p39) -- Line: 239
        if p38.LayoutOrder == p39.LayoutOrder then
            return p38.Name < p39.Name;
        end;

        return p38.LayoutOrder < p39.LayoutOrder;
    end);

    for i, v in ipairs(v37) do
        v.LayoutOrder = i * 10;
    end;

    countryscroller.LayoutOrder = u35.scrollerlodefault;
    countryscroller.Visible = false;
    countryscroller.Size = u35.closedSize;

    if u35.sortbyArrow then
        u35.sortbyArrow.Rotation = u35.arrowclosed;
    end;

    if u35.countriesArrow then
        u35.countriesArrow.Rotation = u35.arrowclosed;
    end;

    local u40 = {};

    local function lockHiddenGuiObject(u41) -- Line: 256
        if not u41 then
            return;
        end;

        u41.Visible = false;
        pcall(function() -- Line: 259
            -- upvalues: u41 (copy)
            u41.Active = false;
        end);
        pcall(function() -- Line: 260
            -- upvalues: u41 (copy)
            u41.Selectable = false;
        end);

        if u41:IsA("GuiButton") then
            u41.AutoButtonColor = false;
        end;
    end;

    local function keepGuiObjectHidden(u42) -- Line: 266
        -- upvalues: lockHiddenGuiObject (copy), u40 (copy)
        lockHiddenGuiObject(u42);

        if not u42 then
            return;
        end;

        if u40[u42] then
            return;
        end;

        u40[u42] = true;
        u42:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 271
            -- upvalues: u42 (copy), lockHiddenGuiObject (ref)
            if u42.Visible then
                lockHiddenGuiObject(u42);
            end;
        end);
    end;

    keepGuiObjectHidden(FilterFrame:FindFirstChild("friendsonly"));
    local u43 = countryscroller:IsA("ScrollingFrame") and (countryscroller:FindFirstChildOfClass("UIListLayout") or countryscroller:FindFirstChildOfClass("UIGridLayout"));

    if u43 then
        countryscroller.CanvasSize = UDim2.new(0, 0, 0, u43.AbsoluteContentSize.Y);
        u43:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() -- Line: 284, Name: syncCanvas
            -- upvalues: countryscroller (copy), u43 (copy)
            countryscroller.CanvasSize = UDim2.new(0, 0, 0, u43.AbsoluteContentSize.Y);
        end);
    end;

    function u35.tweenArrow(p44, p45) -- Line: 292
        -- upvalues: u35 (copy), TweenService (copy)
        if not p44 then
            return;
        end;

        if u35.arrowTweens[p44] then
            u35.arrowTweens[p44]:Cancel();
        end;

        u35.arrowTweens[p44] = TweenService:Create(p44, TweenInfo.new(u35.tweentime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Rotation = p45
        });
        u35.arrowTweens[p44]:Play();
    end;

    function u35.applyContents(p46) -- Line: 303
        -- upvalues: countryscroller (copy), u35 (copy)
        for _, child in ipairs(countryscroller:GetChildren()) do
            if child:IsA("GuiObject") then
                if u35.sortitems[child.Name] then
                    child.Visible = p46 == "sort";
                else
                    child.Visible = p46 == "country";
                end;
            end;
        end;
    end;

    u35.reorderCountriesBySelection = nil;

    function u35.setMode(p47) -- Line: 317
        -- upvalues: u35 (copy), u34 (ref), countryscroller (copy), TweenService (copy)
        if p47 == u35.openMode then
            return;
        end;

        local openMode = u35.openMode;
        u35.openMode = p47;
        u34 = p47 ~= nil;
        local v48 = u35;
        v48.version = v48.version + 1;
        local version = u35.version;

        if u35.tween then
            u35.tween:Cancel();
            u35.tween = nil;
        end;

        u35.tweenArrow(u35.sortbyArrow, p47 == "sort" and u35.arrowopen or u35.arrowclosed);
        u35.tweenArrow(u35.countriesArrow, p47 == "country" and u35.arrowopen or u35.arrowclosed);

        if p47 then
            u35.applyContents(p47);

            if p47 == "country" and u35.reorderCountriesBySelection then
                u35.reorderCountriesBySelection();
            end;

            local v49 = countryscroller:FindFirstChildOfClass("UIListLayout");

            if v49 then
                v49.Padding = p47 == "country" and UDim.new(0.003, 0) or UDim.new(0.01, 0);
            end;

            local v50 = p47 == "sort" and u35.sortby or u35.countriesBtn;

            if v50 then
                countryscroller.LayoutOrder = v50.LayoutOrder + 1;
            end;

            countryscroller.Visible = true;

            if openMode ~= nil then
                return;
            end;
        end;

        local v51 = p47 and u35.openSize or u35.closedSize;
        u35.tween = TweenService:Create(countryscroller, TweenInfo.new(u35.tweentime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = v51
        });
        u35.tween:Play();

        if not p47 then
            u35.tween.Completed:Connect(function(p52) -- Line: 364
                -- upvalues: version (copy), u35 (ref), countryscroller (ref)
                if p52 ~= Enum.PlaybackState.Completed then
                    return;
                end;

                if version ~= u35.version then
                    return;
                end;

                if not u35.openMode then
                    countryscroller.Visible = false;
                end;
            end);
        end;
    end;

    local function setCountryDropdown(p53) -- Line: 372
        -- upvalues: u35 (copy)
        if p53 then
            u35.setMode(u35.openMode or "country");

            return;
        end;

        u35.setMode(nil);
    end;

    sortby.InputBegan:Connect(function(p54) -- Line: 380
        -- upvalues: ogclick (copy), u35 (copy)
        if p54.UserInputType ~= Enum.UserInputType.MouseButton1 and p54.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        if ogclick then
            ogclick:Play();
        end;

        if u35.openMode == "sort" then
            u35.setMode(nil);

            return;
        end;

        u35.setMode("sort");
    end);

    if u35.countriesBtn then
        u35.countriesBtn.InputBegan:Connect(function(p55) -- Line: 392
            -- upvalues: ogclick (copy), u35 (copy)
            if p55.UserInputType ~= Enum.UserInputType.MouseButton1 and p55.UserInputType ~= Enum.UserInputType.Touch then
                return;
            end;

            if ogclick then
                ogclick:Play();
            end;

            if u35.openMode == "country" then
                u35.setMode(nil);

                return;
            end;

            u35.setMode("country");
        end);
    end;

    local u56 = { "players", "uptime", "kills" };
    local u57 = {
        ANY = -90,
        HIGH = 0,
        LOW = -180
    };
    local u58 = {
        players = "ANY",
        uptime = "ANY",
        kills = "ANY"
    };
    local u59 = {};

    local function applyarrowrotation(p60, p61, p62) -- Line: 425
        -- upvalues: countryscroller (copy), u59 (copy), u57 (copy), TweenService (copy)
        local v63 = countryscroller:FindFirstChild(p60);

        if not v63 then
            return;
        end;

        local Arrow = v63:FindFirstChild("Arrow");

        if not Arrow then
            return;
        end;

        if u59[p60] then
            u59[p60]:Cancel();
            u59[p60] = nil;
        end;

        local v64 = u57[p61] or -90;

        if not p62 then
            Arrow.Rotation = v64;

            return;
        end;

        u59[p60] = TweenService:Create(Arrow, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Rotation = v64
        });
        u59[p60]:Play();
    end;

    local function applyvaltext(p65, p66) -- Line: 444
        -- upvalues: countryscroller (copy)
        local v67 = countryscroller:FindFirstChild(p65);

        if not v67 then
            return;
        end;

        local v68 = v67:FindFirstChild("val") or v67:FindFirstChild("Val") or (v67:FindFirstChild("ValText") or v67:FindFirstChild("value"));

        if not v68 then
            for _, descendant in ipairs(v67:GetDescendants()) do
                if descendant:IsA("TextLabel") then
                    v68 = descendant;
                    break;
                end;
            end;
        end;

        if v68 and (v68:IsA("TextLabel") or (v68:IsA("TextButton") or v68:IsA("TextBox"))) then
            v68.Text = p66;
        end;
    end;

    local function setsortstate(p69, p70, p71) -- Line: 463
        -- upvalues: u58 (copy), applyarrowrotation (copy), applyvaltext (copy)
        u58[p69] = p70;
        applyarrowrotation(p69, p70, p71 ~= false);
        applyvaltext(p69, p70);
    end;

    local u72 = {
        ANY = "HIGH",
        HIGH = "LOW",
        LOW = "ANY"
    };
    local u73 = {};
    local u74 = 0;
    local u75 = nil;
    local u76 = nil;
    local u77 = {
        kills = 1,
        players = 2,
        uptime = 3
    };
    local v78 = {
        players = "players",
        uptime = "uptime",
        kills = "avgKills"
    };
    local u79 = {
        players = "ANY",
        uptime = "ANY",
        kills = "ANY"
    };
    local u80 = {};

    for _, v in ipairs(u56) do
        u58[v] = "ANY";
        local v81 = countryscroller:FindFirstChild(v);
        local v82 = v81 and v81:FindFirstChild("Arrow");

        if v82 then
            if u59[v] then
                u59[v]:Cancel();
                u59[v] = nil;
            end;

            v82.Rotation = u57.ANY or -90;
        end;

        applyvaltext(v, "ANY");
    end;

    for _, v in ipairs(u56) do
        local v83 = countryscroller:FindFirstChild(v);

        if v83 then
            v83.InputBegan:Connect(function(p84) -- Line: 476
                -- upvalues: ogclick (copy), u72 (copy), u58 (copy), v (copy), applyarrowrotation (copy), applyvaltext (copy)
                if p84.UserInputType ~= Enum.UserInputType.MouseButton1 and p84.UserInputType ~= Enum.UserInputType.Touch then
                    return;
                end;

                if ogclick then
                    ogclick:Play();
                end;

                local v85 = u72[u58[v]] or "HIGH";
                local v86 = v;
                u58[v86] = v85;
                applyarrowrotation(v86, v85, true);
                applyvaltext(v86, v85);
            end);
        end;
    end;

    local function wirekillbox(p87, u88, p89) -- Line: 488
        -- upvalues: countryscroller (copy), ogclick (copy)
        local v90 = nil;

        for _, v in ipairs(p87) do
            v90 = countryscroller:FindFirstChild(v);

            if v90 then
                break;
            end;
        end;

        if not v90 then
            return;
        end;

        local u91 = v90:FindFirstChildWhichIsA("TextBox");

        if not u91 then
            return;
        end;

        pcall(function() -- Line: 501
            -- upvalues: u91 (copy)
            u91.ClearTextOnFocus = false;
        end);
        v90.InputBegan:Connect(function(p92) -- Line: 503
            -- upvalues: ogclick (ref), u91 (copy)
            if p92.UserInputType == Enum.UserInputType.MouseButton1 or p92.UserInputType == Enum.UserInputType.Touch then
                if ogclick then
                    ogclick:Play();
                end;

                u91:CaptureFocus();
            end;
        end);
        u91.FocusLost:Connect(function() -- Line: 511
            -- upvalues: u91 (copy), u88 (copy)
            local string_gsub_ret = string.gsub(tostring(u91.Text or ""), "%s", "");

            if string_gsub_ret == "" then
                u91.Text = "";
                u88(nil);

                return;
            end;

            local v93 = tonumber(string_gsub_ret);

            if not v93 or v93 < 0 then
                u91.Text = "";
                u88(nil);

                return;
            end;

            local math_floor_ret = math.floor(v93);
            u91.Text = tostring(math_floor_ret);
            u88(math_floor_ret);
        end);
    end;

    wirekillbox({ "minkills", "minKills", "MinKills", "min_kills" }, function(p94) -- Line: 589
        -- upvalues: u75 (ref)
        u75 = p94;
    end, "min-kills");
    wirekillbox({ "maxkills", "maxKills", "MaxKills", "max_kills" }, function(p95) -- Line: 591
        -- upvalues: u76 (ref)
        u76 = p95;
    end, "max-kills");
    (function(p96) -- Line: 530, Name: wiretagsbox
        -- upvalues: countryscroller (copy), sortby (copy), FilterFrame (copy), ogclick (copy), u73 (ref), u74 (ref)
        local v97 = nil;

        for _, v in ipairs({ countryscroller, sortby, FilterFrame }) do
            if v then
                local v98 = v;

                for _, v3 in ipairs(p96) do
                    local v99 = v98:FindFirstChild(v3, true);

                    if v99 then
                        v97 = v99;
                        break;
                    end;
                end;
            end;

            if v97 then
                break;
            end;
        end;

        if not v97 then
            return;
        end;

        local u100;

        if v97:IsA("TextBox") then
            u100 = v97;
        else
            u100 = v97:FindFirstChildWhichIsA("TextBox", true);
        end;

        if not u100 then
            return;
        end;

        pcall(function() -- Line: 555
            -- upvalues: u100 (ref)
            u100.ClearTextOnFocus = false;
        end);

        if v97 ~= u100 then
            v97.InputBegan:Connect(function(p101) -- Line: 558
                -- upvalues: ogclick (ref), u100 (ref)
                if p101.UserInputType == Enum.UserInputType.MouseButton1 or p101.UserInputType == Enum.UserInputType.Touch then
                    if ogclick then
                        ogclick:Play();
                    end;

                    u100:CaptureFocus();
                end;
            end);
        end;

        u100.FocusLost:Connect(function() -- Line: 567
            -- upvalues: u73 (ref), u74 (ref), u100 (ref)
            u73 = {};
            u74 = 0;
            local v102 = tostring(u100.Text or "");

            for i in string.gmatch(v102, "[^,%s]+") do
                local v103 = string.lower((tostring(i or ""))):gsub("[^a-z0-9-]", "");

                if #v103 > 20 then
                    v103 = string.sub(v103, 1, 20);
                end;

                if v103 ~= "" and not u73[v103] then
                    u73[v103] = true;
                    u74 = u74 + 1;
                end;
            end;

            local v104 = {};

            for i in pairs(u73) do
                table.insert(v104, i);
            end;

            table.sort(v104);
            u100.Text = table.concat(v104, ", ");
        end);
    end)({ "tagbox", "tagsbox", "tagBox", "tagsBox", "TagBox", "TagsBox", "tag_box", "tags_box", "tags", "tag" });

    local function normalizetagtoken(p105) -- Line: 595
        local v106 = string.lower((tostring(p105 or ""))):gsub("[^a-z0-9-]", "");

        if #v106 > 20 then
            v106 = string.sub(v106, 1, 20);
        end;

        return v106;
    end;

    function shared.serverlistAddTagFilter(p107) -- Line: 602
        -- upvalues: u73 (ref), u74 (ref)
        local v108 = string.lower((tostring(p107 or ""))):gsub("[^a-z0-9-]", "");

        if #v108 > 20 then
            v108 = string.sub(v108, 1, 20);
        end;

        if v108 == "" then
            return false;
        end;

        if u73[v108] then
            return false;
        end;

        u73[v108] = true;
        u74 = u74 + 1;

        return true;
    end;

    function shared.serverlistRemoveTagFilter(p109) -- Line: 611
        -- upvalues: u73 (ref), u74 (ref)
        local v110 = string.lower((tostring(p109 or ""))):gsub("[^a-z0-9-]", "");

        if #v110 > 20 then
            v110 = string.sub(v110, 1, 20);
        end;

        if v110 == "" or not u73[v110] then
            return false;
        end;

        u73[v110] = nil;
        u74 = u74 - 1;

        return true;
    end;

    function shared.serverlistToggleTagFilter(p111) -- Line: 619
        -- upvalues: u73 (ref), u74 (ref)
        local v112 = string.lower((tostring(p111 or ""))):gsub("[^a-z0-9-]", "");

        if #v112 > 20 then
            v112 = string.sub(v112, 1, 20);
        end;

        if v112 == "" then
            return false;
        end;

        if u73[v112] then
            u73[v112] = nil;
            u74 = u74 - 1;

            return false;
        end;

        u73[v112] = true;
        u74 = u74 + 1;

        return true;
    end;

    function shared.serverlistGetPendingTagFilters() -- Line: 633
        -- upvalues: u73 (ref)
        local v113 = {};

        for i in pairs(u73) do
            table.insert(v113, i);
        end;

        return v113;
    end;

    local u114 = {
        tweentime = 0.15,
        keys = { "hidefull", "hastag", "haspass" },
        defaults = {
            hidefull = false,
            hastag = true,
            haspass = true
        },
        pending = {
            hidefull = false,
            hastag = true,
            haspass = true
        },
        applied = {
            hidefull = false,
            hastag = true,
            haspass = true
        },
        buttons = {},
        origColor = {},
        tweens = {},
        oncolor = Color3.fromRGB(232, 232, 232)
    };

    function u114.setVisual(p115, p116) -- Line: 652
        -- upvalues: u114 (copy), TweenService (copy)
        local v117 = u114.buttons[p115];

        if not v117 then
            return;
        end;

        if u114.tweens[p115] then
            u114.tweens[p115]:Cancel();
        end;

        local v118 = p116 and u114.oncolor or u114.origColor[p115];

        if not v118 then
            return;
        end;

        u114.tweens[p115] = TweenService:Create(v117, TweenInfo.new(u114.tweentime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundColor3 = v118
        });
        u114.tweens[p115]:Play();
    end;

    for _, v in ipairs(u114.keys) do
        local v119 = FilterFrame:FindFirstChild(v);

        if v119 then
            u114.buttons[v] = v119;
            u114.origColor[v] = v119.BackgroundColor3;

            if u114.defaults[v] then
                v119.BackgroundColor3 = u114.oncolor;
            end;

            v119.InputBegan:Connect(function(p120) -- Line: 674
                -- upvalues: ogclick (copy), u114 (copy), v (copy)
                if p120.UserInputType ~= Enum.UserInputType.MouseButton1 and p120.UserInputType ~= Enum.UserInputType.Touch then
                    return;
                end;

                if ogclick then
                    ogclick:Play();
                end;

                u114.pending[v] = not u114.pending[v];
                u114.setVisual(v, u114.pending[v]);
            end);
        end;
    end;

    local function filterschangedsinceapply() -- Line: 684
        -- upvalues: u75 (ref), u76 (ref), u56 (copy), u58 (copy), u79 (copy), u74 (ref), u73 (ref), u80 (copy), u114 (copy)
        if u75 ~= nil then
            return true;
        end;

        if u76 ~= nil then
            return true;
        end;

        for _, v in ipairs(u56) do
            if u58[v] ~= u79[v] then
                return true;
            end;
        end;

        if u74 ~= 0 then
            return true;
        end;

        for i in pairs(u73) do
            if not u80[i] then
                return true;
            end;
        end;

        for _, v in ipairs(u114.keys) do
            if u114.pending[v] ~= u114.applied[v] then
                return true;
            end;
        end;

        return false;
    end;

    shared.serverlistsortandfilter = {
        getAppliedSort = function() -- Line: 703, Name: getAppliedSort
            -- upvalues: u79 (copy)
            return u79;
        end,

        getAppliedMinKills = function() -- Line: 704, Name: getAppliedMinKills
            return nil;
        end,

        getAppliedMaxKills = function() -- Line: 705, Name: getAppliedMaxKills
            return nil;
        end,

        priority = u77,
        fieldByKey = v78
    };
    local u121 = nil;
    local CustomServers = Bg.CustomServers;
    local ServerName = CustomServers.ServerName;
    local instanceServer = CustomServers:FindFirstChild("instanceServer");
    local DestroyServer = CustomServers.DestroyServer;
    local Joinable = CustomServers.ButtonHolder:WaitForChild("Joinable");
    local Friends = CustomServers.ButtonHolder:FindFirstChild("Friends");
    keepGuiObjectHidden(Friends);
    local Color3_fromRGB_ret = Color3.fromRGB(115, 255, 159);
    local Color3_fromRGB_ret2 = Color3.fromRGB(255, 87, 95);

    local function setvaltogglevisual(p122, p123) -- Line: 724
        -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
        if not p122 then
            return;
        end;

        local val = p122:FindFirstChild("val");

        if not val then
            return;
        end;

        val.Text = p123 and "TRUE" or "FALSE";
        val.TextColor3 = p123 and Color3_fromRGB_ret or Color3_fromRGB_ret2;
    end;

    CustomServers:WaitForChild("instanceServer");
    local ServerTemplate = CustomServers:FindFirstChild("ServerTemplate");

    if ServerTemplate then
        ServerTemplate.Visible = false;
    end;

    if ServerTemplate then
        ServerTemplate:FindFirstChild("RealButton");
    end;

    local u124 = {
        valdefaulttext = "NONE",
        PendingPasswordChange = nil,
        tagHandle = nil,
        pwHandle = nil,
        bannerHandle = nil,
        applyLocked = false,
        applyVersion = 0,
        applyIdleText = nil,
        tagButton = CustomServers.ButtonHolder:FindFirstChild("tag") or CustomServers.ButtonHolder:FindFirstChild("Tag"),
        passwordButton = CustomServers.ButtonHolder:FindFirstChild("password") or CustomServers.ButtonHolder:FindFirstChild("Password"),
        bannerButton = CustomServers.ButtonHolder:FindFirstChild("banner") or CustomServers.ButtonHolder:FindFirstChild("Banner"),
        applyButton = CustomServers:FindFirstChild("Applyserver"),
        valdefaultcolor = Color3.fromRGB(180, 180, 180),
        valsetcolor = Color3.fromRGB(115, 255, 159),
        LastApplied = {
            Name = "",
            ListServer = true,
            FriendsAllowed = false,
            Tag = "",
            HasPassword = false,
            Banner = ""
        }
    };
    local u125 = {};

    local function wiredropdownsearchbox(u126, u127) -- Line: 777
        -- upvalues: u6 (ref), u35 (copy), u125 (copy)
        if not u126 then
            return;
        end;

        u126:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 779
            -- upvalues: u6 (ref), u126 (copy), u35 (ref), u127 (copy), u125 (ref)
            u6 = u6 + 1;
            local u128 = u6;
            local u129 = tostring(u126.Text or "");

            if #u129 >= 1 and u35.openMode ~= u127 then
                u35.setMode(u127);
            end;

            if u127 == "country" then
                task.delay(0.15, function() -- Line: 789
                    -- upvalues: u128 (copy), u6 (ref), u129 (copy), u125 (ref)
                    if u128 ~= u6 then
                        return;
                    end;

                    local string_lower_ret = string.lower(u129);

                    for i, v in pairs(u125) do
                        local string_lower_ret2 = string.lower(i);
                        v.Visible = string_lower_ret == "" and true or string.find(string_lower_ret2, string_lower_ret, 1, true) ~= nil;
                    end;
                end);
            end;
        end);
    end;

    local Searchbox = sortby:FindFirstChild("Searchbox");

    if Searchbox then
        local u130 = "sort";
        Searchbox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 779
            -- upvalues: u6 (ref), Searchbox (copy), u35 (copy), u130 (copy), u125 (copy)
            u6 = u6 + 1;
            local u131 = u6;
            local u132 = tostring(Searchbox.Text or "");

            if #u132 >= 1 and u35.openMode ~= u130 then
                u35.setMode(u130);
            end;

            if u130 == "country" then
                task.delay(0.15, function() -- Line: 789
                    -- upvalues: u131 (copy), u6 (ref), u132 (copy), u125 (ref)
                    if u131 ~= u6 then
                        return;
                    end;

                    local string_lower_ret = string.lower(u132);

                    for i, v in pairs(u125) do
                        local string_lower_ret2 = string.lower(i);
                        v.Visible = string_lower_ret == "" and true or string.find(string_lower_ret2, string_lower_ret, 1, true) ~= nil;
                    end;
                end);
            end;
        end);
    end;

    local u133 = u35.countriesBtn and u35.countriesBtn:FindFirstChild("Searchbox");

    if u133 then
        local u134 = "country";
        u133:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 779
            -- upvalues: u6 (ref), u133 (copy), u35 (copy), u134 (copy), u125 (copy)
            u6 = u6 + 1;
            local u135 = u6;
            local u136 = tostring(u133.Text or "");

            if #u136 >= 1 and u35.openMode ~= u134 then
                u35.setMode(u134);
            end;

            if u134 == "country" then
                task.delay(0.15, function() -- Line: 789
                    -- upvalues: u135 (copy), u6 (ref), u136 (copy), u125 (ref)
                    if u135 ~= u6 then
                        return;
                    end;

                    local string_lower_ret = string.lower(u136);

                    for i, v in pairs(u125) do
                        local string_lower_ret2 = string.lower(i);
                        v.Visible = string_lower_ret == "" and true or string.find(string_lower_ret2, string_lower_ret, 1, true) ~= nil;
                    end;
                end);
            end;
        end);
    end;

    local MainScroller = Bg.MainScroller;
    local ServerTemplate2 = p1.ServerTemplate;
    local FilterButton = Bg.FilterButton;
    local Searchbox2 = SearchBarFrame.Searchbox;
    local u137 = Buttons:FindFirstChild("activeservers") or SearchBarFrame:FindFirstChild("activeservers");
    local pageamount = Buttons:FindFirstChild("pageamount");
    local u138 = PageFrame:FindFirstChild("Page#");
    local Refresh = PageFrame.Parent.Refresh;
    local _ = p1.FriendTemplate;
    local Ranked = ReplicatedStorage:WaitForChild("Ranked");
    local GetServerBrowserData = Ranked:WaitForChild("GetServerBrowserData");
    local u139 = {
        Countries = {}
    };
    local u140 = 1;
    local u141 = "Server List";
    local u142 = "NA";
    local u143 = "Unknown";
    local u144 = false;
    local u145 = nil;
    local u146 = 0;
    local u147 = false;
    local u148 = 0;
    local u149 = {
        Name = "",
        ListServer = true,
        FriendsAllowed = false,
        IsOwner = false,
        Tag = "",
        Banner = ""
    };

    local function normalizebannerinput(p150) -- Line: 847
        local v151 = tostring(p150 or ""):gsub("%s+", "");

        if v151 == "" then
            return "";
        end;

        local v152 = v151:match("^rbxassetid://(%d+)$");

        if v152 then
            return "rbxassetid://" .. v152;
        end;

        local v153 = v151:match("[?&]id=(%d+)");

        if v153 then
            return "rbxassetid://" .. v153;
        end;

        return not v151:match("^%d+$") and "" or "rbxassetid://" .. v151;
    end;

    local u154 = false;
    local u155 = 0;
    local u156 = 0;
    local u157 = 0;
    local u158 = {};
    local u159 = {};
    local u160 = nil;

    local function refreshfriendsset() -- Line: 871
        -- upvalues: u160 (ref), u159 (ref)
        local v161 = shared and shared.friends;

        if v161 == u160 then
            return;
        end;

        u160 = v161;
        u159 = {};

        if typeof(v161) == "table" then
            for _, v in ipairs(v161) do
                local v162 = tonumber(v);

                if v162 then
                    u159[v162] = true;
                end;
            end;
        end;
    end;

    for _, v in ipairs(v25) do
        u139[v.Id] = v.Default;
    end;

    local RefreshServer = CustomServers:WaitForChild("RefreshServer");
    local u163 = "Server List";
    local u164 = nil;
    local u165 = nil;

    local function applyTabFrameVisibility(p166) -- Line: 894
        -- upvalues: u9 (copy)
        local v167 = false;

        for i, v in pairs(u9) do
            local v168 = i == p166;
            local v169 = v;

            for i2 = #v, 1, -1 do
                local v170 = v169[i2];
                local v171;

                if v170 and v170.Parent then
                    v170.Visible = v168;

                    if v168 then
                        v171 = i2;
                        v167 = true;
                    else
                        v171 = i2;
                    end;
                else
                    table.remove(v169, i2);
                    v171 = i2;
                end;
            end;
        end;

        return v167;
    end;

    local loading = Bg:FindFirstChild("loading");
    local u172;

    if loading then
        u172 = loading:FindFirstChildOfClass("TextLabel");
    else
        u172 = loading;
    end;

    local u173 = {};

    if loading then
        for _, child in ipairs(loading:GetChildren()) do
            if (child:IsA("Frame") or child:IsA("ImageLabel")) and child ~= u172 then
                table.insert(u173, child);
            end;
        end;

        table.sort(u173, function(p174, p175) -- Line: 921
            return tostring(p174.Name) < tostring(p175.Name);
        end);
    end;

    local Color3_fromRGB_ret3 = Color3.fromRGB(82, 137, 255);
    local u176 = loading and (loading.BackgroundTransparency or 1) or 1;
    local u177 = u172 and (u172.TextTransparency or 0) or 0;
    local u178 = {};
    local u179 = {};
    local u180 = {};
    local u181 = {};
    local u182 = { "rbxassetid://97631984908199", "rbxassetid://108687700865434", "rbxassetid://76172048519874" };

    for _, v in ipairs(u173) do
        u178[v] = v.Size;
        u179[v] = v.BackgroundColor3;
        u180[v] = v.Position;
        u181[v] = v.BackgroundTransparency;
    end;

    if loading then
        loading.Visible = false;
    end;

    local u183 = {
        searchBox = nil,
        joinBtn = nil,
        closeBtn = nil,
        joinIdleText = nil,
        joinIdleColor = nil,
        callback = nil,
        locked = false,
        version = 0,
        hiddenSiblings = nil,
        fadeTween = nil
    };
    local v184;

    if loading then
        v184 = loading:FindFirstChild("PASSframe");
    end;

    u183.frame = v184;
    u183.GREEN = Color3.fromRGB(115, 255, 159);
    u183.RED = Color3.fromRGB(255, 87, 95);

    if u183.frame then
        local SearchBarFrame2 = u183.frame:FindFirstChild("SearchBarFrame");

        if SearchBarFrame2 and (SearchBarFrame2:FindFirstChild("SearchBox") and SearchBarFrame2.SearchBox:IsA("TextBox")) then
            u183.searchBox = SearchBarFrame2.SearchBox;
        else
            for _, descendant in ipairs(u183.frame:GetDescendants()) do
                if descendant:IsA("TextBox") then
                    u183.searchBox = descendant;
                    break;
                end;
            end;
        end;

        u183.joinBtn = u183.frame:FindFirstChild("join");
        u183.closeBtn = u183.frame:FindFirstChild("close");
        u183.frame.Visible = false;

        if u183.searchBox then
            pcall(function() -- Line: 980
                -- upvalues: u183 (copy)
                u183.searchBox.ClearTextOnFocus = false;
            end);
        end;

        if u183.joinBtn then
            u183.joinIdleText = (u183.joinBtn:FindFirstChild("TemplateText") or u183.joinBtn).Text;
            u183.joinIdleColor = (u183.joinBtn:FindFirstChild("TemplateText") or u183.joinBtn).TextColor3;
        end;
    end;

    function u183.setJoinText(p185, p186) -- Line: 988
        -- upvalues: u183 (copy)
        if not u183.joinBtn then
            return;
        end;

        local v187 = u183.joinBtn:FindFirstChild("TemplateText") or u183.joinBtn;
        v187.Text = p185;

        if p186 then
            v187.TextColor3 = p186;
        end;
    end;

    function u183.show(p188) -- Line: 995
        -- upvalues: u183 (copy), loading (copy), TweenService (copy)
        if not (u183.frame and loading) then
            return;
        end;

        u183.activePhase = true;
        local v189 = u183;
        v189.version = v189.version + 1;
        u183.callback = p188;
        u183.locked = false;
        u183.setJoinText(u183.joinIdleText or "JOIN", u183.joinIdleColor);

        if u183.joinBtn and u183.joinBtn:IsA("GuiButton") then
            u183.joinBtn.Active = true;
        end;

        if u183.searchBox then
            u183.searchBox.Text = "";
        end;

        u183.hiddenSiblings = {};

        for _, child in ipairs(loading:GetChildren()) do
            if child:IsA("GuiObject") and child ~= u183.frame then
                u183.hiddenSiblings[child] = child.Visible;
                child.Visible = false;
            end;
        end;

        loading.Visible = true;
        u183.frame.Visible = true;
        TweenService:Create(loading, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 0
        }):Play();

        if u183.searchBox then
            pcall(function() -- Line: 1022
                -- upvalues: u183 (ref)
                u183.searchBox:CaptureFocus();
            end);
        end;
    end;

    function u183.hide() -- Line: 1026
        -- upvalues: u183 (copy), loading (copy), TweenService (copy)
        local v190 = u183;
        v190.version = v190.version + 1;
        local version = u183.version;
        u183.callback = nil;
        u183.locked = false;

        if u183.frame then
            u183.frame.Visible = false;
        end;

        if u183.fadeTween then
            u183.fadeTween:Cancel();
            u183.fadeTween = nil;
        end;

        if not loading then
            u183.activePhase = false;

            return;
        end;

        u183.fadeTween = TweenService:Create(loading, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            BackgroundTransparency = 1
        });
        u183.fadeTween:Play();
        u183.fadeTween.Completed:Connect(function(p191) -- Line: 1047
            -- upvalues: version (copy), u183 (ref), loading (ref)
            if version ~= u183.version then
                return;
            end;

            if p191 ~= Enum.PlaybackState.Completed then
                return;
            end;

            for _, child in ipairs(loading:GetChildren()) do
                if child:IsA("GuiObject") and child ~= u183.frame then
                    child.Visible = true;
                end;
            end;

            loading.Visible = false;
            loading.BackgroundTransparency = 1;
            u183.activePhase = false;
        end);
    end;

    if u183.joinBtn then
        u183.joinBtn.Activated:Connect(function() -- Line: 1063
            -- upvalues: u183 (copy)
            if u183.locked or not u183.callback then
                return;
            end;

            u183.locked = true;

            if u183.joinBtn:IsA("GuiButton") then
                u183.joinBtn.Active = false;
            end;

            local version = u183.version;
            task.spawn(function() -- Line: 1069
                -- upvalues: u183 (ref), version (copy)
                local v192 = 0;

                while u183.version == version and u183.locked do
                    v192 = (v192 + 1) % 3;
                    u183.setJoinText("CHECKING" .. string.rep(" .", v192), u183.joinIdleColor);
                    task.wait(0.3);
                end;
            end);
            local u193 = u183.searchBox and tostring(u183.searchBox.Text or "") or "";
            local callback = u183.callback;
            task.spawn(function() -- Line: 1080
                -- upvalues: callback (copy), u193 (copy)
                pcall(callback, u193);
            end);
        end);
    end;

    if u183.closeBtn then
        u183.closeBtn.Activated:Connect(function() -- Line: 1087
            -- upvalues: u183 (copy)
            u183.hide();
        end);
    end;

    function shared.serverlistPasswordPrompt(p194, p195) -- Line: 1090
        -- upvalues: u183 (copy)
        if typeof(p195) == "function" then
            u183.show(p195);
        end;
    end;

    function shared.serverlistJoinFeedback(u196) -- Line: 1094
        -- upvalues: u183 (copy), loading (copy)
        if not u196 then
            return;
        end;

        if not u183.callback then
            return;
        end;

        local version = u183.version;

        if u196.ok then
            u183.setJoinText("SUCCESS", u183.GREEN);
            local v197 = u183;
            v197.version = v197.version + 1;
            task.delay(0.6, function() -- Line: 1105
                -- upvalues: version (copy), u183 (ref), loading (ref), u196 (copy)
                if version + 1 ~= u183.version then
                    return;
                end;

                if u183.frame then
                    u183.frame.Visible = false;
                end;

                u183.callback = nil;
                u183.locked = false;
                u183.activePhase = false;

                if u183.hiddenSiblings and loading then
                    for _, child in ipairs(loading:GetChildren()) do
                        if u183.hiddenSiblings[child] ~= nil then
                            child.Visible = u183.hiddenSiblings[child];
                        end;
                    end;

                    u183.hiddenSiblings = nil;
                end;

                if not (u196.queued or (u196.closed or typeof(shared.serverlistfliptoteleporting) ~= "function")) then
                    shared.serverlistfliptoteleporting();
                end;
            end);

            return;
        end;

        local string_lower_ret = string.lower((tostring(u196.error or "")));
        local v198 = (string.find(string_lower_ret, "password", 1, true) or (string.find(string_lower_ret, "wrong", 1, true) or string_lower_ret == "empty-password")) and "WRONG" or "FAILED";
        u183.setJoinText(v198, u183.RED);
        local v199 = u183;
        v199.version = v199.version + 1;
        local version2 = u183.version;
        task.delay(1.2, function() -- Line: 1140
            -- upvalues: version2 (copy), u183 (ref)
            if version2 ~= u183.version then
                return;
            end;

            u183.setJoinText(u183.joinIdleText or "JOIN", u183.joinIdleColor);
            u183.locked = false;

            if u183.joinBtn and u183.joinBtn:IsA("GuiButton") then
                u183.joinBtn.Active = true;
            end;
        end);
    end;

    local u200 = {};
    local u201 = false;
    local u202 = "LOADING";
    local u203 = false;
    local u204 = {
        gen = 0,
        lastSfx = 0
    };
    local u205 = nil;
    local u206 = 0;
    local u207 = 0;
    local u208 = true;

    local function cancelloadingfades() -- Line: 1168
        -- upvalues: u200 (ref)
        for _, v in ipairs(u200) do
            v:Cancel();
        end;

        u200 = {};
    end;

    local function runtween(p209, p210, p211) -- Line: 1175
        -- upvalues: TweenService (copy), u200 (ref)
        local v212 = TweenService:Create(p209, p210, p211);
        v212:Play();
        table.insert(u200, v212);

        return v212;
    end;

    local function setsquarestate(p213, p214) -- Line: 1182
        -- upvalues: u178 (copy), u180 (copy), Color3_fromRGB_ret3 (copy), u179 (copy), TweenService (copy)
        local v215 = u178[p213] or p213.Size;
        local v216 = u180[p213] or p213.Position;
        local v217 = p214 and Color3_fromRGB_ret3 or (u179[p213] or p213.BackgroundColor3);
        local v218;

        if p214 then
            v218 = UDim2.new(v215.X.Scale * 1.25, v215.X.Offset * 1.25, v215.Y.Scale * 1.25, v215.Y.Offset * 1.25);
            local X = p213.AnchorPoint.X;
            local Y = p213.AnchorPoint.Y;
            v216 = UDim2.new(v216.X.Scale + -(v215.X.Scale * 0.25 / 2) * (1 - 2 * X), v216.X.Offset + -(v215.X.Offset * 0.25 / 2) * (1 - 2 * X), v216.Y.Scale + -(v215.Y.Scale * 0.25 / 2) * (1 - 2 * Y), v216.Y.Offset + -(v215.Y.Offset * 0.25 / 2) * (1 - 2 * Y));
        else
            v218 = v215;
        end;

        TweenService:Create(p213, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundColor3 = v217,
            Size = v218,
            Position = v216
        }):Play();
    end;

    local function SetLoading(p219) -- Line: 1216
        -- upvalues: u183 (copy), u154 (ref), loading (copy), u206 (ref), u205 (ref), MainScroller (copy), CustomServers (copy), u207 (ref), cancelloadingfades (copy), u172 (copy), u173 (copy), u176 (copy), TweenService (copy), u200 (ref), u177 (copy), u181 (copy), u203 (ref), u204 (copy), setsquarestate (copy), u182 (copy), u201 (ref), u202 (ref), u208 (ref), u178 (copy), u179 (copy), u180 (copy)
        if u183 and u183.activePhase then
            return;
        end;

        u154 = p219;

        if not loading then
            return;
        end;

        u206 = u206 + 1;
        local u220 = u206;

        if p219 then
            if not u205 then
                u205 = {
                    mainScroller = MainScroller.Visible,
                    customServersFrame = CustomServers.Visible
                };
                MainScroller.Visible = false;
                CustomServers.Visible = false;
            end;

            u207 = tick();
            cancelloadingfades();
            loading.Visible = true;
            loading.BackgroundTransparency = 1;

            if u172 then
                u172.TextTransparency = 1;
            end;

            for _, v in ipairs(u173) do
                v.BackgroundTransparency = 1;
            end;

            local TweenInfo_new_ret = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
            local v221 = TweenService:Create(loading, TweenInfo_new_ret, {
                BackgroundTransparency = u176
            });
            v221:Play();
            table.insert(u200, v221);

            if u172 then
                local v222 = TweenService:Create(u172, TweenInfo_new_ret, {
                    TextTransparency = u177
                });
                v222:Play();
                table.insert(u200, v222);
            end;

            for _, v in ipairs(u173) do
                local v223 = TweenService:Create(v, TweenInfo_new_ret, {
                    BackgroundTransparency = u181[v] or 0
                });
                v223:Play();
                table.insert(u200, v223);
            end;

            if #u173 > 0 and not u203 then
                u203 = true;
                local v224 = u204;
                v224.gen = v224.gen + 1;
                local gen = u204.gen;
                task.spawn(function() -- Line: 1255
                    -- upvalues: u203 (ref), u204 (ref), gen (copy), u173 (ref), setsquarestate (ref), u182 (ref)
                    local v225 = 1;
                    local v226 = true;

                    while u203 and u204.gen == gen do
                        for i, v in ipairs(u173) do
                            setsquarestate(v, i == v225);
                        end;

                        if not (v226 or (not shared or typeof(shared.sfx) ~= "function")) then
                            local v227 = tick();

                            if v227 - u204.lastSfx > 0.18 then
                                u204.lastSfx = v227;
                                local u228 = u182[(v225 - 1) % #u182 + 1];
                                pcall(function() -- Line: 1269
                                    -- upvalues: u228 (copy)
                                    shared.sfx({
                                        Volume = 0.35,
                                        SoundId = u228,
                                        Parent = workspace
                                    }):Play();
                                end);
                            end;
                        end;

                        v225 = v225 % #u173 + 1;
                        task.wait(0.35);
                        v226 = false;
                    end;
                end);
            end;

            if u172 and not u201 then
                u201 = true;
                task.spawn(function() -- Line: 1287
                    -- upvalues: u201 (ref), u172 (ref), u202 (ref)
                    local v229 = 0;

                    while u201 do
                        if u172.Parent then
                            u172.Text = u202 .. string.rep(".", v229);
                        end;

                        v229 = (v229 + 1) % 4;
                        task.wait(0.3);
                    end;
                end);
            end;
        else
            if u208 then
                local v230 = tick() - u207;

                if v230 < 1 then
                    task.wait(1 - v230);

                    if u220 ~= u206 then
                        return;
                    end;
                end;

                u208 = false;
            end;

            u201 = false;
            u203 = false;
            local v231 = u204;
            v231.gen = v231.gen + 1;
            u202 = "LOADING";

            if u205 then
                MainScroller.Visible = u205.mainScroller;
                CustomServers.Visible = u205.customServersFrame;
                u205 = nil;
            end;

            cancelloadingfades();
            local TweenInfo_new_ret = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
            local v232 = TweenService:Create(loading, TweenInfo_new_ret, {
                BackgroundTransparency = 1
            });
            v232:Play();
            table.insert(u200, v232);

            if u172 then
                local v233 = TweenService:Create(u172, TweenInfo_new_ret, {
                    TextTransparency = 1
                });
                v233:Play();
                table.insert(u200, v233);
            end;

            for _, v in ipairs(u173) do
                local v234 = TweenService:Create(v, TweenInfo_new_ret, {
                    BackgroundTransparency = 1
                });
                v234:Play();
                table.insert(u200, v234);
            end;

            task.delay(0.12, function() -- Line: 1329
                -- upvalues: u220 (copy), u206 (ref), loading (ref), u173 (ref), u178 (ref), u179 (ref), u180 (ref)
                if u220 ~= u206 then
                    return;
                end;

                loading.Visible = false;

                for _, v in ipairs(u173) do
                    v.Size = u178[v] or v.Size;
                    v.BackgroundColor3 = u179[v] or v.BackgroundColor3;
                    v.Position = u180[v] or v.Position;
                end;
            end);
        end;
    end;

    u183.setloading = SetLoading;

    function shared.serverlistfliptoteleporting() -- Line: 1344
        -- upvalues: u202 (ref), SetLoading (copy), u206 (ref), LocalPlayer (copy)
        u202 = "JOINING";
        SetLoading(true);
        local u235 = u206;
        task.delay(20, function() -- Line: 1348
            -- upvalues: u235 (copy), u206 (ref), LocalPlayer (ref), SetLoading (ref)
            if u235 ~= u206 then
                return;
            end;

            if LocalPlayer:GetAttribute("Teleporting") then
                LocalPlayer:SetAttribute("Teleporting", nil);
            end;

            SetLoading(false);
        end);
    end;

    TeleportService.TeleportInitFailed:Connect(function(p236, p237, p238) -- Line: 1357
        -- upvalues: LocalPlayer (copy), u183 (copy), SetLoading (copy)
        if p236 ~= LocalPlayer then
            return;
        end;

        if LocalPlayer:GetAttribute("Teleporting") then
            LocalPlayer:SetAttribute("Teleporting", nil);
        end;

        if u183 and u183.activePhase then
            if typeof(shared.serverlistJoinFeedback) == "function" then
                pcall(shared.serverlistJoinFeedback, {
                    ok = false,
                    error = "teleport-failed"
                });
            end;
        else
            SetLoading(false);
        end;
    end);

    local function SetupCategoryButton(p239, u240) -- Line: 1373
        -- upvalues: Buttons (copy), u154 (ref), u147 (ref), u163 (ref), u183 (copy), ogclick (copy), u7 (copy), u140 (ref), u157 (ref), FilterFrame (copy), MainScroller (copy), CustomServers (copy), PageFrame (copy), FilterButton (copy), Refresh (copy), SearchBarFrame (copy), u141 (ref), applyTabFrameVisibility (copy), u137 (copy), u138 (copy), u165 (ref), u155 (ref), u156 (ref), u164 (ref)
        if typeof(p239) == "string" then
            p239 = Buttons:FindFirstChild(p239);
        end;

        if not p239 then
            return;
        end;

        p239.MouseButton1Click:Connect(function() -- Line: 1383
            -- upvalues: u154 (ref), u147 (ref), u163 (ref), u240 (copy), u183 (ref), ogclick (ref), u7 (ref), u140 (ref), u157 (ref), FilterFrame (ref), MainScroller (ref), CustomServers (ref), PageFrame (ref), FilterButton (ref), Refresh (ref), SearchBarFrame (ref), u141 (ref), applyTabFrameVisibility (ref), u137 (ref), u138 (ref), u165 (ref), u155 (ref), u156 (ref), u164 (ref)
            if u154 or u147 then
                return;
            end;

            if u163 == u240 then
                return;
            end;

            if u183 and u183.callback ~= nil then
                u183.hide();
            end;

            if ogclick then
                ogclick:Play();
            end;

            if u163 then
                u7[u163] = u7[u163] or {};
                u7[u163].page = u140;
                u7[u163].totalCount = u157;
            end;

            FilterFrame.Visible = false;

            if u240 ~= "Custom Servers" then
                if u240 == "Custom Serverlist" then
                    u163 = "Custom Serverlist";
                    u141 = "Custom Servers";
                    MainScroller.Visible = true;
                    CustomServers.Visible = false;
                    PageFrame.Visible = true;
                    FilterButton.Visible = true;
                    Refresh.Visible = true;

                    if SearchBarFrame and SearchBarFrame:FindFirstChild("TextLabel") then
                        SearchBarFrame.TextLabel.Text = "CUSTOM SERVERS";
                    end;

                    local v241 = applyTabFrameVisibility("Custom Serverlist");
                    local v242 = u7["Custom Serverlist"];

                    if not v241 then
                        u140 = 1;

                        if u138 then
                            u138.Text = "";
                        end;

                        u155 = u155 + 1;
                        u154 = false;
                        u156 = 0;
                        u164(true);

                        return;
                    end;

                    if v242 then
                        u140 = v242.page or 1;
                        u157 = v242.totalCount or 0;

                        if u137 then
                            u137.Text = "ACTIVE: " .. u157;
                        end;

                        if u138 then
                            u138.Text = u140 > 1 and tostring(u140) or "";
                        end;

                        u165(u157, u140);

                        return;
                    end;
                elseif u240 == "Server List" then
                    u163 = "Server List";
                    u141 = "Server List";
                    MainScroller.Visible = true;
                    CustomServers.Visible = false;
                    PageFrame.Visible = true;
                    FilterButton.Visible = true;
                    Refresh.Visible = true;

                    if SearchBarFrame and SearchBarFrame:FindFirstChild("TextLabel") then
                        SearchBarFrame.TextLabel.Text = "SERVER LIST";
                    end;

                    local v243 = applyTabFrameVisibility("Server List");
                    local v244 = u7["Server List"];

                    if v243 then
                        if v244 then
                            u140 = v244.page or 1;
                            u157 = v244.totalCount or 0;

                            if u137 then
                                u137.Text = "ACTIVE: " .. u157;
                            end;

                            if u138 then
                                u138.Text = u140 > 1 and tostring(u140) or "";
                            end;

                            u165(u157, u140);

                            return;
                        end;
                    else
                        u140 = 1;

                        if u138 then
                            u138.Text = "";
                        end;

                        u155 = u155 + 1;
                        u154 = false;
                        u156 = 0;
                        u164(true);
                    end;
                end;

                return;
            end;

            u163 = "Custom Servers";
            MainScroller.Visible = false;
            CustomServers.Visible = true;
            PageFrame.Visible = false;
            FilterButton.Visible = false;
            Refresh.Visible = false;

            if SearchBarFrame and SearchBarFrame:FindFirstChild("TextLabel") then
                SearchBarFrame.TextLabel.Text = "CUSTOM SERVERS";
            end;

            CheckIfOwner();
        end);
    end;

    local function UpdateFilterVisual(p245, p246) -- Line: 1492
        local On = p245:FindFirstChild("On");

        if On then
            On.Visible = p246;
            On.ImageTransparency = p246 and 0 or 1;
        end;
    end;

    local u247 = {
        selectedtransparency = 0.5,
        tweentime = 0.2,
        origColor = nil,
        origTransparency = nil,
        selectionCounter = 0,
        selectedcolor = Color3.fromRGB(217, 217, 217),
        tweens = {},
        selectionOrder = {}
    };

    local function tweencountryselected(p248, p249) -- Line: 1511
        -- upvalues: u247 (copy), TweenService (copy)
        if u247.tweens[p248] then
            u247.tweens[p248]:Cancel();
        end;

        local v250 = p249 and u247.selectedcolor or u247.origColor;
        local v251 = p249 and u247.selectedtransparency or u247.origTransparency;
        u247.tweens[p248] = TweenService:Create(p248, TweenInfo.new(u247.tweentime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundColor3 = v250,
            BackgroundTransparency = v251
        });
        u247.tweens[p248]:Play();
    end;

    for i, v in pairs(v2) do
        local u252 = p1.CountryTemplate:Clone();
        u252.Parent = countryscroller;
        local TemplateText = u252:FindFirstChild("TemplateText");

        if TemplateText then
            TemplateText.Text = flagfromcountrycode(v) .. " " .. i;
        end;

        u252.Name = i;
        local Size = u252.Size;
        u252.Size = UDim2.new(Size.X.Scale, Size.X.Offset, 0, Size.Y.Offset > 0 and Size.Y.Offset or 32);
        u125[i] = u252;

        if u247.origColor == nil then
            u247.origColor = u252.BackgroundColor3;
            u247.origTransparency = u252.BackgroundTransparency;
        end;

        local On = u252:FindFirstChild("On");

        if On then
            On.Visible = false;
        end;

        local ImageLabel = u252:FindFirstChild("ImageLabel");

        if ImageLabel then
            ImageLabel.Visible = false;
        end;

        u252.Activated:Connect(function() -- Line: 1551
            -- upvalues: ogclick (copy), u139 (copy), i (copy), u247 (copy), tweencountryselected (copy), u252 (copy)
            if ogclick then
                ogclick:Play();
            end;

            if u139.Countries[i] then
                u139.Countries[i] = nil;
                u247.selectionOrder[i] = nil;
                tweencountryselected(u252, false);

                return;
            end;

            u139.Countries[i] = true;
            local v253 = u247;
            v253.selectionCounter = v253.selectionCounter + 1;
            u247.selectionOrder[i] = u247.selectionCounter;
            tweencountryselected(u252, true);
        end);
    end;

    function u35.reorderCountriesBySelection() -- Line: 1569
        -- upvalues: u125 (copy), u139 (copy), u247 (copy)
        local v254 = 0;

        for i, v in pairs(u125) do
            if u139.Countries[i] then
                v.LayoutOrder = u247.selectionOrder[i] or 0;
            else
                v254 = v254 + 1;
                v.LayoutOrder = v254 + 10000;
            end;
        end;
    end;

    local function formatUptime(p255) -- Line: 1584
        if not p255 then
            return "0m";
        end;

        local v256 = tonumber(p255);
        local math_floor_ret = math.floor(v256 / 86400);
        local math_floor_ret2 = math.floor(v256 % 86400 / 3600);
        local math_floor_ret3 = math.floor(v256 % 3600 / 60);

        if math_floor_ret > 0 then
            return string.format("%dd %dh", math_floor_ret, math_floor_ret2);
        end;

        if math_floor_ret2 > 0 then
            return string.format("%dh %dm", math_floor_ret2, math_floor_ret3);
        end;

        return string.format("%dm", math_floor_ret3);
    end;

    local function getMacroRegion(p257) -- Line: 1595
        -- upvalues: normalizecountry (copy), u24 (copy)
        local v258 = select(1, normalizecountry(p257)) or p257;

        if v258 and u24[v258] then
            return u24[v258];
        end;

        local v259 = tostring(v258 or "");
        local string_upper_ret = string.upper(v259);

        return (string_upper_ret == "NA" or string_upper_ret == "NORTH AMERICA") and "NA" or ((string_upper_ret == "SA" or string_upper_ret == "SOUTH AMERICA") and "SA" or ((string_upper_ret == "EU" or string_upper_ret == "EUROPE") and "EU" or ((string_upper_ret == "ASIA" or string_upper_ret == "APAC") and "ASIA" or ((string_upper_ret == "OCE" or string_upper_ret == "OCEANIA") and "OCE" or (string.find(v259, "United States") and "NA" or (string.find(v259, "Asia") and "ASIA" or (string.find(v259, "Europe") and "EU" or "NA")))))));
    end;

    local function estimatePing(p260) -- Line: 1614
        -- upvalues: normalizecountry (copy), u143 (ref), u11 (ref), getMacroRegion (copy), u33 (copy)
        if not p260 or p260 == "Unknown" then
            return "???", Color3.fromRGB(150, 150, 150);
        end;

        local v261 = select(1, normalizecountry(u143)) or u143;
        local v262 = select(1, normalizecountry(p260)) or p260;

        if v262 == v261 then
            return u11, Color3.fromRGB(85, 255, 127);
        end;

        local v263 = getMacroRegion(v262);
        local v264 = getMacroRegion(v261);
        local v265 = u11 + (u33[v264] and u33[v264][v263] or 200);
        local Color3_fromRGB_ret4 = Color3.fromRGB(85, 255, 127);

        if v265 > 100 then
            Color3_fromRGB_ret4 = Color3.fromRGB(255, 255, 127);
        end;

        if v265 > 180 then
            Color3_fromRGB_ret4 = Color3.fromRGB(255, 85, 85);
        end;

        return v265, Color3_fromRGB_ret4;
    end;

    local function RefreshLocalRegion() -- Line: 1633
        -- upvalues: LocalPlayer (copy), normalizecountry (copy), u143 (ref), u142 (ref), getMacroRegion (copy)
        local v266 = workspace:GetAttribute("ServerRegion") or LocalPlayer:GetAttribute("ServerRegion") or "United States";
        local v267 = select(1, normalizecountry(v266)) or tostring(v266);
        u143 = v267;
        u142 = getMacroRegion(v267);
    end;

    u165 = function(p268, p269) -- Line: 1640
        -- upvalues: pageamount (copy), PageFrame (copy)
        local math_ceil_ret = math.ceil(p268 / 60);
        local v270 = math_ceil_ret < 1 and 1 or math_ceil_ret;

        if pageamount then
            pageamount.Text = "PAGES : " .. v270;
        end;

        local v271 = {};

        if v270 <= 9 then
            for i = 1, 9 do
                local v272;

                if i <= v270 then
                    v271[i] = i;
                    v272 = i;
                else
                    v271[i] = nil;
                    v272 = i;
                end;
            end;
        else
            v271[1] = 1;
            v271[9] = v270;
            local math_max_ret = math.max(2, p269 - 3);
            local math_min_ret = math.min(v270 - 1, p269 + 3);
            local v273 = math_max_ret == 2 and 8 or math_min_ret;

            if v273 == v270 - 1 then
                math_max_ret = v270 - 7;
            end;

            local v274 = 2;

            for i = math_max_ret, v273 do
                v271[v274] = i;
                v274 = v274 + 1;
                local _ = i;
            end;
        end;

        for i = 1, 9 do
            local v275 = PageFrame:FindFirstChild("Page" .. i);
            local v276;

            if v275 then
                local v277 = v271[i];

                if v277 then
                    v275.Visible = true;
                    v275.Text = tostring(v277);
                    local v278 = v277 == p269;

                    if v278 then
                        v275.TextColor3 = Color3.new(1, 1, 1);
                        v275.TextTransparency = 0;
                    else
                        v275.TextColor3 = Color3.fromRGB(150, 150, 150);
                        v275.TextTransparency = 0.3;
                    end;

                    local v279 = v275:FindFirstChildOfClass("UIStroke");

                    if v279 then
                        v279.Enabled = v278;
                    end;

                    local v280 = v275:FindFirstChild("Selected") or (v275:FindFirstChild("Highlight") or v275:FindFirstChild("ActiveIndicator"));

                    if v280 then
                        v280.Visible = v278;
                    end;

                    v275.TextStrokeTransparency = v278 and 0 or 1;
                    v276 = i;
                else
                    v275.Visible = false;
                    v276 = i;
                end;
            else
                v276 = i;
            end;
        end;
    end;

    local function JoinServer(u281, u282, u283, u284, u285, u286) -- Line: 1700
        -- upvalues: LocalPlayer (copy), u202 (ref), SetLoading (copy), Ranked (copy)
        if LocalPlayer:GetAttribute("Teleporting") then
            return;
        end;

        local v287 = u284 == nil;

        if v287 then
            u202 = "JOINING";
            SetLoading(true);
        end;

        local CustomServerHandler = Ranked:WaitForChild("CustomServerHandler");
        local success, result = pcall(function() -- Line: 1715
            -- upvalues: CustomServerHandler (copy), u281 (copy), u282 (copy), u283 (copy), u284 (copy), u285 (copy), u286 (copy)
            return CustomServerHandler:InvokeServer({
                Action = "JoinServer",
                JobId = u281,
                ServerCode = u282,
                JoinCode = u283,
                Password = u284,
                ServerName = u285,
                Full = u286 == true
            });
        end);

        if success then
            if typeof(result) == "table" then
                success = result.ok == true;
            else
                success = false;
            end;
        end;

        local v288;

        if success then
            v288 = result.queued == true;
        else
            v288 = success;
        end;

        if v287 then
            SetLoading(false);
        end;

        if success then
            if typeof(shared.serverlistgui) == "function" then
                pcall(shared.serverlistgui, false);
            end;
        elseif u284 == nil then
            local v289 = typeof(result) == "table" and (result.error or "Join failed") or "Join failed";

            if typeof(shared.createNotification) == "function" then
                local shared_createNotification = shared.createNotification;
                local v290 = {
                    Title = "SERVER",
                    Duration = 3,
                    Text = tostring(v289)
                };
                pcall(shared_createNotification, v290);
            end;
        end;

        if success then
            if typeof(shared.serverlistJoinFeedback) == "function" then
                pcall(shared.serverlistJoinFeedback, {
                    ok = true,
                    closed = true,
                    jobId = u281,
                    serverCode = u282,
                    joinCode = u283,
                    queued = v288
                });
            end;
        else
            LocalPlayer:SetAttribute("Teleporting", nil);

            if typeof(shared.serverlistJoinFeedback) == "function" then
                pcall(shared.serverlistJoinFeedback, {
                    ok = false,
                    jobId = u281,
                    serverCode = u282,
                    joinCode = u283,
                    error = result and result.error or "join-failed"
                });
            end;
        end;
    end;

    local function requestpasswordthenjoin(u291, u292, u293, u294, u295) -- Line: 1775
        -- upvalues: JoinServer (copy)
        if typeof(shared.serverlistPasswordPrompt) == "function" then
            local u296 = {
                jobId = u291,
                serverCode = u292,
                joinCode = u293,
                serverName = u294
            };
            local success, _ = pcall(function() -- Line: 1783
                -- upvalues: u296 (copy), JoinServer (ref), u291 (copy), u292 (copy), u293 (copy), u294 (copy), u295 (copy)
                shared.serverlistPasswordPrompt(u296, function(p297) -- Line: 1784
                    -- upvalues: JoinServer (ref), u291 (ref), u292 (ref), u293 (ref), u294 (ref), u295 (ref)
                    if p297 == nil or p297 == "" then
                        if typeof(shared.serverlistJoinFeedback) == "function" then
                            pcall(shared.serverlistJoinFeedback, {
                                ok = false,
                                error = "empty-password"
                            });
                        end;

                        return;
                    end;

                    JoinServer(u291, u292, u293, p297, u294, u295);
                end);
            end);

            if not success then
            end;
        end;
    end;

    local u298 = {};
    UserInputService.InputBegan:Connect(function(p299) -- Line: 1807
        -- upvalues: u298 (copy)
        if p299.UserInputType == Enum.UserInputType.MouseButton1 or p299.UserInputType == Enum.UserInputType.Touch then
            u298[p299] = p299.Position;
        end;
    end);
    UserInputService.InputEnded:Connect(function(p300, p301) -- Line: 1814
        -- upvalues: u298 (copy), Serverlist (copy), u183 (copy), PlayerGui (copy), u158 (copy), LocalPlayer (copy), ogclick (copy), requestpasswordthenjoin (copy), JoinServer (copy)
        if p300.UserInputType ~= Enum.UserInputType.MouseButton1 and p300.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        local v302 = u298[p300];
        u298[p300] = nil;

        if not v302 then
            return;
        end;

        if not Serverlist.Visible then
            return;
        end;

        local v303 = p300.Position.X - v302.X;
        local v304 = p300.Position.Y - v302.Y;

        if v303 * v303 + v304 * v304 > 100 then
            return;
        end;

        if u183 and u183.callback ~= nil then
            return;
        end;

        local Position = p300.Position;
        local GuiObjectsAtPosition = PlayerGui:GetGuiObjectsAtPosition(Position.X, Position.Y);
        local _ = false;

        for _, v in ipairs(GuiObjectsAtPosition) do
            local Attribute = v:GetAttribute("SLServerId");

            if Attribute then
                if Attribute == game.JobId then
                    return;
                end;

                local v305 = tick();

                if v305 - (u158[LocalPlayer.UserId] or 0) < 2.5 then
                    return;
                end;

                u158[LocalPlayer.UserId] = v305;

                if ogclick then
                    ogclick:Play();
                end;

                local v306 = v:GetAttribute("SLServerCode") or "";
                local v307 = v:GetAttribute("SLServerJoinCode") or "";
                local v308 = v:GetAttribute("SLServerHasPassword") == true;
                local v309 = v:GetAttribute("SLServerName") or "";
                local v310 = v:GetAttribute("SLServerFull") == true;

                if v308 then
                    requestpasswordthenjoin(Attribute, v306, v307, v309, v310);

                    return;
                end;

                JoinServer(Attribute, v306, v307, nil, v309, v310);

                return;
            end;
        end;
    end);
    local u311 = false;
    local u312 = 0;

    local function nextcreateuiversion() -- Line: 1873
        -- upvalues: u312 (ref), u144 (ref), u146 (ref)
        u312 = u312 + 1;
        u144 = false;
        u146 = u146 + 1;

        return u312;
    end;

    local function iscreateuiversionactive(p313) -- Line: 1880
        -- upvalues: u312 (ref)
        return u312 == p313;
    end;

    local function isteleportflowactive() -- Line: 1884
        -- upvalues: LocalPlayer (copy)
        return LocalPlayer:GetAttribute("Teleporting") == true and true or LocalPlayer:GetAttribute("CreatingServer") == true;
    end;

    local function getcreateidletext() -- Line: 1888
        -- upvalues: u149 (copy)
        return u149 and u149.IsOwner and "[APPLY CHANGES]" or "[CREATE SERVER]";
    end;

    local function setcreateidlestate() -- Line: 1895
        -- upvalues: instanceServer (copy), u149 (copy), LocalPlayer (copy)
        instanceServer.Text = u149 and u149.IsOwner and "[APPLY CHANGES]" or "[CREATE SERVER]";
        instanceServer.TextColor3 = Color3.fromRGB(255, 255, 255);
        instanceServer.Active = LocalPlayer:GetAttribute("Teleporting") ~= true and LocalPlayer:GetAttribute("CreatingServer") ~= true;
    end;

    local function SetButtonState(p314) -- Line: 1901
        -- upvalues: u312 (ref), u144 (ref), u146 (ref), u147 (ref), u311 (ref), instanceServer (copy), LocalPlayer (copy), u149 (copy)
        u312 = u312 + 1;
        u144 = false;
        u146 = u146 + 1;
        local u315 = u312;
        u147 = true;
        u311 = true;
        instanceServer.Active = false;
        u144 = true;

        if p314 == "CREATING" then
            instanceServer.Text = "Creating server";
            instanceServer.TextColor3 = Color3.fromRGB(200, 200, 200);
            task.spawn(function() -- Line: 1912
                -- upvalues: u144 (ref), u315 (copy), u312 (ref), instanceServer (ref)
                local v316 = 0;

                while u144 and u312 == u315 do
                    v316 = v316 % 3 + 1;
                    instanceServer.Text = "Creating server" .. string.rep(".", v316);
                    task.wait(0.3);
                end;
            end);

            return;
        end;

        if p314 == "APPLYING" then
            instanceServer.Text = "Applying changes";
            instanceServer.TextColor3 = Color3.fromRGB(200, 200, 200);
            task.spawn(function() -- Line: 1925
                -- upvalues: u144 (ref), u315 (copy), u312 (ref), instanceServer (ref)
                local v317 = 0;

                while u144 and u312 == u315 do
                    v317 = v317 % 3 + 1;
                    instanceServer.Text = "Applying changes" .. string.rep(".", v317);
                    task.wait(0.3);
                end;
            end);

            return;
        end;

        if p314 == "TELEPORTING" then
            instanceServer.Text = "Teleporting";
            instanceServer.TextColor3 = Color3.fromRGB(85, 255, 127);
            task.spawn(function() -- Line: 1938
                -- upvalues: u144 (ref), u315 (copy), u312 (ref), instanceServer (ref)
                local v318 = 0;

                while u144 and u312 == u315 do
                    v318 = v318 % 3 + 1;
                    instanceServer.Text = "Teleporting" .. string.rep(".", v318);
                    task.wait(0.3);
                end;
            end);

            return;
        end;

        if p314 ~= "FAILED" then
            if p314 == "SUCCESS" then
                u144 = false;
                instanceServer.Text = "Success!";
                instanceServer.TextColor3 = Color3.fromRGB(85, 255, 127);
                task.delay(1.5, function() -- Line: 1970
                    -- upvalues: u315 (copy), u312 (ref), u147 (ref), u311 (ref), LocalPlayer (ref), instanceServer (ref), u149 (ref)
                    if u312 ~= u315 then
                        return;
                    end;

                    u147 = false;
                    u311 = false;

                    if LocalPlayer:GetAttribute("Teleporting") == true and true or LocalPlayer:GetAttribute("CreatingServer") == true then
                        instanceServer.Active = false;

                        return;
                    end;

                    instanceServer.Text = u149 and u149.IsOwner and "[APPLY CHANGES]" or "[CREATE SERVER]";
                    instanceServer.TextColor3 = Color3.fromRGB(255, 255, 255);
                    instanceServer.Active = LocalPlayer:GetAttribute("Teleporting") ~= true and LocalPlayer:GetAttribute("CreatingServer") ~= true;
                end);
            end;

            return;
        end;

        u144 = false;
        instanceServer.Text = "Failed";
        instanceServer.TextColor3 = Color3.fromRGB(255, 85, 85);
        task.delay(2, function() -- Line: 1952
            -- upvalues: u315 (copy), u312 (ref), u147 (ref), u311 (ref), LocalPlayer (ref), instanceServer (ref), u149 (ref)
            if u312 ~= u315 then
                return;
            end;

            u147 = false;
            u311 = false;

            if LocalPlayer:GetAttribute("Teleporting") == true and true or LocalPlayer:GetAttribute("CreatingServer") == true then
                instanceServer.Active = false;

                return;
            end;

            instanceServer.Text = u149 and u149.IsOwner and "[APPLY CHANGES]" or "[CREATE SERVER]";
            instanceServer.TextColor3 = Color3.fromRGB(255, 255, 255);
            instanceServer.Active = LocalPlayer:GetAttribute("Teleporting") ~= true and LocalPlayer:GetAttribute("CreatingServer") ~= true;
        end);
    end;

    local function PopulateMyServerRow() -- Line: 1985
        -- upvalues: ServerTemplate (copy), LocalPlayer (copy), HttpService (copy), Players (copy), resolveserverregiondisplay (copy), estimatePing (copy), formatUptime (copy)
        if not ServerTemplate then
            return;
        end;

        local RealButton = ServerTemplate:FindFirstChild("RealButton");

        if not RealButton then
            return;
        end;

        local v319 = workspace:GetAttribute("CustomServerOwnerId") == LocalPlayer.UserId;
        local v320 = nil;
        local v321;

        if v319 then
            v321 = v320;
        else
            local Attribute = LocalPlayer:GetAttribute("CustomServerData");

            if Attribute then
                local v322;
                v322, v321 = pcall(function() -- Line: 1995
                    -- upvalues: HttpService (ref), Attribute (copy)
                    return HttpService:JSONDecode(Attribute);
                end);

                if v322 and v321 then
                    if not v321.ownsServer then
                        v321 = v320;
                    end;
                else
                    v321 = v320;
                end;
            else
                v321 = v320;
            end;
        end;

        local v323 = v319 and workspace:GetAttribute("ServerName") or (v321 and (v321.serverName or "My Server") or "My Server");
        local v324 = v319 and workspace:GetAttribute("ServerJoinCode") or (v321 and (v321.joinCode or "????") or "????");
        local v325;

        if v319 and workspace:GetAttribute("ServerHasPassword") == true then
            v325 = true;
        elseif v321 then
            v325 = v321.hasPassword == true;
        else
            v325 = v321;
        end;

        local v326 = "";

        if v319 then
            local Attribute = workspace:GetAttribute("ServerTags");

            if typeof(Attribute) == "string" and Attribute ~= "" then
                local success, result = pcall(function() -- Line: 2013
                    -- upvalues: HttpService (ref), Attribute (copy)
                    return HttpService:JSONDecode(Attribute);
                end);

                if success and (typeof(result) == "table" and result[1]) then
                    v326 = tostring(result[1]);
                end;
            end;
        elseif v321 and (typeof(v321.tags) == "table" and v321.tags[1]) then
            v326 = tostring(v321.tags[1]);
        end;

        local v327 = v319 and #Players:GetPlayers() or (v321 and (v321.playerCount or 0) or 0);
        local MaxPlayers = Players.MaxPlayers;
        local v328 = v319 and workspace:GetAttribute("ServerRegion") or "Unknown";
        local v329, v330, v331 = resolveserverregiondisplay({
            country = v328,
            city = v319 and workspace:GetAttribute("ServerCity") or "",
            region = v328
        });
        local _, _ = estimatePing(v330);
        RealButton.ServerName.Text = v323;
        local v332;

        if v319 then
            local v333 = workspace:GetAttribute("ServerBanner") or "";
            v332 = tostring(v333) or (v321 and tostring(v321.banner or "") or "");
        else
            v332 = v321 and tostring(v321.banner or "") or "";
        end;

        if v332 == "" then
            RealButton.Image = ({ "rbxassetid://133795601107199", "rbxassetid://117169709077351", "rbxassetid://139669726267144", "rbxassetid://93030332650834", "rbxassetid://89030584766632" })[math.random(1, 5)];
        else
            RealButton.Image = v332;
        end;

        if RealButton:FindFirstChild("activeplayers") then
            RealButton.activeplayers.Text = v327 .. "/" .. MaxPlayers;
        end;

        RealButton.ServerRegion.Text = v329 .. " " .. v331;

        if RealButton:FindFirstChild("averagekills") then
            RealButton.averagekills.Text = "0";
        end;

        if RealButton:FindFirstChild("serveridholder") and RealButton.serveridholder:FindFirstChild("serverid") then
            if v325 then
                v324 = v324 .. " 🔒" or v324;
            end;

            RealButton.serveridholder.serverid.Text = v324;
        end;

        local tager = RealButton:FindFirstChild("tager");

        if tager then
            local v334 = v326 ~= "";
            tager.Visible = v334;

            if v334 then
                local v335 = tager:FindFirstChild("tag") or (tager:FindFirstChild("Tag") or tager:FindFirstChild("TextLabel"));

                if not v335 then
                    for _, descendant in ipairs(tager:GetDescendants()) do
                        if descendant:IsA("TextLabel") then
                            v335 = descendant;
                            break;
                        end;
                    end;
                end;

                if v335 then
                    v335.Text = v326;
                end;
            end;
        end;

        if RealButton:FindFirstChild("Currentserver") then
            RealButton.Currentserver.Visible = v319;
        end;

        if RealButton:FindFirstChild("ServerAge") then
            RealButton.ServerAge.RichText = false;
            RealButton.ServerAge.Text = v319 and formatUptime((math.floor(workspace.DistributedGameTime or 0))) or "—";
        end;

        if RealButton:FindFirstChild("countryflag") then
            RealButton.countryflag.Transparency = 1;
        end;

        local passwordIcon = RealButton:FindFirstChild("passwordIcon");

        if passwordIcon then
            passwordIcon.Visible = v325;
        end;

        RealButton:SetAttribute("SLServerId", nil);
        RealButton:SetAttribute("SLServerCode", nil);
        RealButton:SetAttribute("SLServerJoinCode", nil);
        RealButton:SetAttribute("SLServerHasPassword", nil);
        ServerTemplate.Visible = true;
    end;

    local function HideMyServerRow() -- Line: 2107
        -- upvalues: ServerTemplate (copy)
        if ServerTemplate then
            ServerTemplate.Visible = false;
        end;
    end;

    function CheckIfOwner()
        -- upvalues: LocalPlayer (copy), u149 (copy), instanceServer (copy), ServerName (copy), DestroyServer (copy), RefreshServer (copy), Joinable (copy), keepGuiObjectHidden (copy), Friends (copy), u124 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), HttpService (copy), PopulateMyServerRow (copy), ServerTemplate (copy)
        local Attribute = workspace:GetAttribute("CustomServerOwnerId");
        local v336 = Attribute == LocalPlayer.UserId;
        tostring(game.PrivateServerId or "");
        local _ = game.PrivateServerOwnerId;

        if not (Attribute ~= nil and v336) then
            local Attribute2 = LocalPlayer:GetAttribute("CustomServerData");

            if not Attribute2 then
                u149.IsOwner = false;
                u149.IsRemoteOwner = false;
                instanceServer.Text = "[CREATE SERVER]";
                instanceServer.Visible = true;
                instanceServer.Active = true;
                DestroyServer.Visible = false;
                RefreshServer.Visible = false;

                if Joinable then
                    Joinable.Visible = true;
                end;

                keepGuiObjectHidden(Friends);

                if u124.applyButton then
                    u124.applyButton.Visible = false;
                end;

                if u124.tagButton then
                    u124.tagButton.Visible = true;
                end;

                if u124.passwordButton then
                    u124.passwordButton.Visible = true;
                end;

                if u124.bannerButton then
                    u124.bannerButton.Visible = true;
                end;

                if ServerName then
                    ServerName.Visible = true;
                end;

                if ServerTemplate then
                    ServerTemplate.Visible = false;
                end;

                return false;
            end;

            local success, result = pcall(function() -- Line: 2207
                -- upvalues: HttpService (ref), Attribute2 (copy)
                return HttpService:JSONDecode(Attribute2);
            end);

            if not (success and (result and result.ownsServer)) then
                u149.IsOwner = false;
                u149.IsRemoteOwner = false;
                instanceServer.Text = "[CREATE SERVER]";
                instanceServer.Visible = true;
                instanceServer.Active = true;
                DestroyServer.Visible = false;
                RefreshServer.Visible = false;

                if Joinable then
                    Joinable.Visible = true;
                end;

                keepGuiObjectHidden(Friends);

                if u124.applyButton then
                    u124.applyButton.Visible = false;
                end;

                if u124.tagButton then
                    u124.tagButton.Visible = true;
                end;

                if u124.passwordButton then
                    u124.passwordButton.Visible = true;
                end;

                if u124.bannerButton then
                    u124.bannerButton.Visible = true;
                end;

                if ServerName then
                    ServerName.Visible = true;
                end;

                if ServerTemplate then
                    ServerTemplate.Visible = false;
                end;

                u149.Tag = "";
                u149.Banner = "";
                u124.PendingPasswordChange = nil;
                u124.LastApplied.Name = "";
                u124.LastApplied.ListServer = true;
                u124.LastApplied.FriendsAllowed = false;
                u124.LastApplied.Tag = "";
                u124.LastApplied.Banner = "";
                u124.LastApplied.HasPassword = false;

                if u124.tagHandle then
                    u124.tagHandle.setValue("");
                end;

                if u124.bannerHandle then
                    u124.bannerHandle.setValue("");
                end;

                if u124.pwHandle then
                    u124.pwHandle.setValue("");
                end;

                local v337 = ServerName.Searchbox or ServerName;
                v337.Text = "";
                v337.TextEditable = true;
                v337.PlaceholderText = "Enter Server Name";

                return false;
            end;

            u149.IsOwner = true;
            u149.IsRemoteOwner = true;
            u149.JoinCode = result.joinCode or "";
            u149.Name = result.serverName or "";
            u149.ListServer = result.isListed ~= false;
            u149.FriendsAllowed = false;
            instanceServer.Visible = false;
            instanceServer.Active = false;
            RefreshServer.Visible = false;
            RefreshServer.Active = false;
            DestroyServer.Visible = true;
            DestroyServer.Active = true;

            if Joinable then
                Joinable.Visible = false;
            end;

            keepGuiObjectHidden(Friends);

            if u124.applyButton then
                u124.applyButton.Visible = false;
            end;

            if u124.tagButton then
                u124.tagButton.Visible = false;
            end;

            if u124.passwordButton then
                u124.passwordButton.Visible = false;
            end;

            if u124.bannerButton then
                u124.bannerButton.Visible = false;
            end;

            if ServerName then
                ServerName.Visible = false;
            end;

            local v338 = result.hasPassword == true;
            local v339 = (typeof(result.tags) ~= "table" or not result.tags[1]) and "" or tostring(result.tags[1]);
            local v340 = tostring(result.banner or "");
            u149.Tag = v339;
            u149.Banner = v340;
            u124.PendingPasswordChange = nil;
            u124.LastApplied.Name = result.serverName or "";
            u124.LastApplied.ListServer = result.isListed ~= false;
            u124.LastApplied.FriendsAllowed = false;
            u124.LastApplied.Tag = v339;
            u124.LastApplied.Banner = v340;
            u124.LastApplied.HasPassword = v338;

            if u124.tagHandle then
                u124.tagHandle.setValue(v339, v339 ~= "");
            end;

            if u124.bannerHandle then
                u124.bannerHandle.setValue(v340, v340 ~= "");
            end;

            if u124.pwHandle then
                u124.pwHandle.setValue(v338 and "SET" or "", v338);
            end;

            PopulateMyServerRow();

            return true;
        end;

        u149.IsOwner = true;
        u149.IsRemoteOwner = false;
        local v341 = workspace:GetAttribute("ServerJoinCode") or "LOADING";
        local v342 = workspace:GetAttribute("ServerName") or "";
        instanceServer.Visible = false;
        instanceServer.Active = false;

        if ServerName then
            ServerName.Visible = false;
        end;

        DestroyServer.Visible = true;
        DestroyServer.Active = true;
        RefreshServer.Visible = true;
        RefreshServer.Active = true;

        if Joinable then
            Joinable.Visible = true;
        end;

        keepGuiObjectHidden(Friends);

        if u124.applyButton then
            u124.applyButton.Visible = true;
        end;

        if u124.tagButton then
            u124.tagButton.Visible = true;
        end;

        if u124.passwordButton then
            u124.passwordButton.Visible = true;
        end;

        if u124.bannerButton then
            u124.bannerButton.Visible = true;
        end;

        u149.JoinCode = v341;
        local v343 = ServerName.Searchbox or ServerName;
        v343.Text = v342;
        v343.TextEditable = true;
        v343.PlaceholderText = v342;
        u149.Name = v342;
        local Attribute2 = workspace:GetAttribute("ServerListed");
        local v344 = Joinable;
        local v345 = Attribute2 ~= false;
        local v346 = v344 and v344:FindFirstChild("val");

        if v346 then
            v346.Text = v345 and "TRUE" or "FALSE";
            v346.TextColor3 = v345 and Color3_fromRGB_ret or Color3_fromRGB_ret2;
        end;

        local v347 = Friends;
        local v348 = v347 and v347:FindFirstChild("val");

        if v348 then
            v348.Text = "FALSE";
            v348.TextColor3 = Color3_fromRGB_ret2;
        end;

        u149.ListServer = Attribute2 ~= false;
        u149.FriendsAllowed = false;
        local v349 = workspace:GetAttribute("ServerHasPassword") == true;
        local Attribute3 = workspace:GetAttribute("ServerTags");
        local v350 = "";

        if typeof(Attribute3) == "string" and Attribute3 ~= "" then
            local success, result = pcall(function() -- Line: 2161
                -- upvalues: HttpService (ref), Attribute3 (copy)
                return HttpService:JSONDecode(Attribute3);
            end);

            if success and (typeof(result) == "table" and result[1]) then
                v350 = tostring(result[1]);
            end;
        end;

        local v351 = workspace:GetAttribute("ServerBanner") or "";
        local v352 = tostring(v351);
        u149.Tag = v350;
        u149.Banner = v352;
        u124.PendingPasswordChange = nil;
        u124.LastApplied.Name = v342;
        u124.LastApplied.ListServer = Attribute2 ~= false;
        u124.LastApplied.FriendsAllowed = false;
        u124.LastApplied.Tag = v350;
        u124.LastApplied.Banner = v352;
        u124.LastApplied.HasPassword = v349;

        if u124.tagHandle then
            u124.tagHandle.setValue(v350, v350 ~= "");
        end;

        if u124.bannerHandle then
            u124.bannerHandle.setValue(v352, v352 ~= "");
        end;

        if u124.pwHandle then
            u124.pwHandle.setValue(v349 and "SET" or "", v349);
        end;

        PopulateMyServerRow();

        return true;
    end;

    instanceServer.Activated:Connect(function() -- Line: 2297
        -- upvalues: u311 (ref), u147 (ref), u149 (copy), LocalPlayer (copy), u183 (copy), ogclick (copy), Ranked (copy), ServerName (copy), u148 (ref), u312 (ref), u144 (ref), u146 (ref), instanceServer (copy), u124 (copy), normalizebannerinput (copy)
        if u311 then
            return;
        end;

        if u147 then
            return;
        end;

        if u149.IsRemoteOwner == true then
            return;
        end;

        local Attribute = workspace:GetAttribute("CustomServerOwnerId");

        if Attribute and Attribute ~= LocalPlayer.UserId then
            return;
        end;

        if u183 and u183.callback ~= nil then
            u183.hide();
        end;

        if ogclick then
            ogclick:Play();
        end;

        local CustomServerHandler = Ranked:WaitForChild("CustomServerHandler");
        local v353 = ServerName.Searchbox or ServerName;
        local Text = v353.Text;

        if u149.IsOwner then
            if tick() - u148 < 5 then
                u312 = u312 + 1;
                u144 = false;
                u146 = u146 + 1;
                local u354 = u312;
                instanceServer.Active = false;
                u311 = true;
                u147 = false;
                local v355 = 5 - (tick() - u148);
                local math_ceil_ret = math.ceil(v355);
                instanceServer.Text = "Wait " .. math_ceil_ret .. "s";
                instanceServer.TextColor3 = Color3.fromRGB(255, 200, 100);
                task.delay(math_ceil_ret, function() -- Line: 2327
                    -- upvalues: u354 (copy), u312 (ref), LocalPlayer (ref), instanceServer (ref), u311 (ref), u147 (ref), u149 (ref)
                    if u312 ~= u354 then
                        return;
                    end;

                    if LocalPlayer:GetAttribute("Teleporting") == true and true or LocalPlayer:GetAttribute("CreatingServer") == true then
                        instanceServer.Active = false;

                        return;
                    end;

                    instanceServer.Active = true;
                    u311 = false;
                    u147 = false;
                    instanceServer.Text = u149 and u149.IsOwner and "[APPLY CHANGES]" or "[CREATE SERVER]";
                    instanceServer.TextColor3 = Color3.fromRGB(255, 255, 255);
                    instanceServer.Active = LocalPlayer:GetAttribute("Teleporting") ~= true and LocalPlayer:GetAttribute("CreatingServer") ~= true;
                end);

                return;
            end;

            u311 = true;
            u147 = true;
            u312 = u312 + 1;
            u144 = false;
            u146 = u146 + 1;
            local u356 = u312;
            u147 = true;
            u311 = true;
            instanceServer.Active = false;
            u144 = true;
            instanceServer.Text = "Applying changes";
            instanceServer.TextColor3 = Color3.fromRGB(200, 200, 200);
            task.spawn(function() -- Line: 1925
                -- upvalues: u144 (ref), u356 (copy), u312 (ref), instanceServer (ref)
                local v357 = 0;

                while u144 and u312 == u356 do
                    v357 = v357 % 3 + 1;
                    instanceServer.Text = "Applying changes" .. string.rep(".", v357);
                    task.wait(0.3);
                end;
            end);
            local success, result = pcall(function() -- Line: 2348
                -- upvalues: CustomServerHandler (copy), Text (copy), u149 (ref)
                return CustomServerHandler:InvokeServer({
                    Action = "UpdateServer",
                    FriendsOnly = false,
                    ServerName = Text,
                    IsListed = u149.ListServer
                });
            end);

            if success and (result and result.ok) then
                u312 = u312 + 1;
                u144 = false;
                u146 = u146 + 1;
                local u358 = u312;
                u147 = true;
                u311 = true;
                instanceServer.Active = false;
                u144 = true;
                u144 = false;
                instanceServer.Text = "Success!";
                instanceServer.TextColor3 = Color3.fromRGB(85, 255, 127);
                task.delay(1.5, function() -- Line: 1970
                    -- upvalues: u358 (copy), u312 (ref), u147 (ref), u311 (ref), LocalPlayer (ref), instanceServer (ref), u149 (ref)
                    if u312 ~= u358 then
                        return;
                    end;

                    u147 = false;
                    u311 = false;

                    if LocalPlayer:GetAttribute("Teleporting") == true and true or LocalPlayer:GetAttribute("CreatingServer") == true then
                        instanceServer.Active = false;

                        return;
                    end;

                    instanceServer.Text = u149 and u149.IsOwner and "[APPLY CHANGES]" or "[CREATE SERVER]";
                    instanceServer.TextColor3 = Color3.fromRGB(255, 255, 255);
                    instanceServer.Active = LocalPlayer:GetAttribute("Teleporting") ~= true and LocalPlayer:GetAttribute("CreatingServer") ~= true;
                end);
                u149.Name = Text;
                v353.PlaceholderText = Text;
            else
                u312 = u312 + 1;
                u144 = false;
                u146 = u146 + 1;
                local u359 = u312;
                instanceServer.Text = result and result.error or "Failed to update";
                instanceServer.TextColor3 = Color3.fromRGB(255, 85, 85);
                task.delay(2, function() -- Line: 2366
                    -- upvalues: u359 (copy), u312 (ref), u311 (ref), u147 (ref), LocalPlayer (ref), instanceServer (ref), u149 (ref)
                    if u312 ~= u359 then
                        return;
                    end;

                    u311 = false;
                    u147 = false;

                    if LocalPlayer:GetAttribute("Teleporting") == true and true or LocalPlayer:GetAttribute("CreatingServer") == true then
                        instanceServer.Active = false;

                        return;
                    end;

                    instanceServer.Active = true;
                    instanceServer.Text = u149 and u149.IsOwner and "[APPLY CHANGES]" or "[CREATE SERVER]";
                    instanceServer.TextColor3 = Color3.fromRGB(255, 255, 255);
                    instanceServer.Active = LocalPlayer:GetAttribute("Teleporting") ~= true and LocalPlayer:GetAttribute("CreatingServer") ~= true;
                end);
            end;

            u148 = tick();

            return;
        end;

        if Text == "" or Text:match("^%s*$") then
            u312 = u312 + 1;
            u144 = false;
            u146 = u146 + 1;
            local u360 = u312;
            instanceServer.Text = "Enter a server name";
            instanceServer.TextColor3 = Color3.fromRGB(255, 200, 100);
            task.delay(2, function() -- Line: 2387
                -- upvalues: u360 (copy), u312 (ref), LocalPlayer (ref), instanceServer (ref), u149 (ref)
                if u312 ~= u360 then
                    return;
                end;

                if LocalPlayer:GetAttribute("Teleporting") == true and true or LocalPlayer:GetAttribute("CreatingServer") == true then
                    instanceServer.Active = false;

                    return;
                end;

                instanceServer.Text = u149 and u149.IsOwner and "[APPLY CHANGES]" or "[CREATE SERVER]";
                instanceServer.TextColor3 = Color3.fromRGB(255, 255, 255);
                instanceServer.Active = LocalPlayer:GetAttribute("Teleporting") ~= true and LocalPlayer:GetAttribute("CreatingServer") ~= true;
            end);

            return;
        end;

        u311 = true;
        u147 = true;
        LocalPlayer:SetAttribute("CreatingServer", true);
        u312 = u312 + 1;
        u144 = false;
        u146 = u146 + 1;
        instanceServer.Text = "WAITING...";
        instanceServer.TextColor3 = Color3.fromRGB(200, 200, 200);
        instanceServer.Active = false;

        if u124.tagHandle then
            u124.tagHandle.collapse();
        end;

        if u124.pwHandle then
            u124.pwHandle.collapse();
        end;

        if u124.bannerHandle then
            u124.bannerHandle.collapse();
        end;

        local v361 = u149.Tag or "";
        local u362 = v361 == "" and {} or ({ v361 } or {});
        local PendingPasswordChange = u124.PendingPasswordChange;

        if typeof(PendingPasswordChange) ~= "string" or PendingPasswordChange == "" then
            PendingPasswordChange = nil;
        end;

        local u363 = normalizebannerinput(u149.Banner or "");
        local success, result = pcall(function() -- Line: 2421
            -- upvalues: CustomServerHandler (copy), Text (copy), u149 (ref), u362 (copy), PendingPasswordChange (ref), u363 (copy)
            local v364 = {
                Action = "CreateServer",
                FriendsOnly = false,
                ServerName = Text,
                IsListed = u149.ListServer,
                Tags = u362,
                Password = PendingPasswordChange
            };
            local v365;

            if u363 == "" then
                v365 = nil;
            else
                v365 = u363 or nil;
            end;

            v364.Banner = v365;

            return CustomServerHandler:InvokeServer(v364);
        end);

        if not (success and (result and result.ok)) then
            u312 = u312 + 1;
            u144 = false;
            u146 = u146 + 1;
            local u366 = u312;
            instanceServer.Text = result and result.error or "Failed to create server";
            instanceServer.TextColor3 = Color3.fromRGB(255, 85, 85);
            u311 = false;
            u147 = false;
            LocalPlayer:SetAttribute("CreatingServer", nil);
            instanceServer.Active = true;
            task.delay(3, function() -- Line: 2443
                -- upvalues: u366 (copy), u312 (ref), LocalPlayer (ref), instanceServer (ref), u149 (ref)
                if u312 ~= u366 then
                    return;
                end;

                if LocalPlayer:GetAttribute("Teleporting") == true and true or LocalPlayer:GetAttribute("CreatingServer") == true then
                    instanceServer.Active = false;

                    return;
                end;

                instanceServer.Text = u149 and u149.IsOwner and "[APPLY CHANGES]" or "[CREATE SERVER]";
                instanceServer.TextColor3 = Color3.fromRGB(255, 255, 255);
                instanceServer.Active = LocalPlayer:GetAttribute("Teleporting") ~= true and LocalPlayer:GetAttribute("CreatingServer") ~= true;
            end);
        end;
    end);

    local function onrep(p367) -- Line: 2459
        -- upvalues: u312 (ref), u144 (ref), u146 (ref), u147 (ref), u311 (ref), instanceServer (copy), LocalPlayer (copy), u149 (copy)
        if not p367 or type(p367) ~= "table" then
            return;
        end;

        local Effect = p367.Effect;

        if Effect ~= "CustomServerTeleporting" then
            if Effect == "CustomServerCreationFailed" then
                u312 = u312 + 1;
                u144 = false;
                u146 = u146 + 1;
                local u368 = u312;
                instanceServer.Text = "FAILED: " .. (p367.Reason or "Unknown error");
                instanceServer.TextColor3 = Color3.fromRGB(255, 85, 85);
                u311 = false;
                u147 = false;
                LocalPlayer:SetAttribute("CreatingServer", nil);
                instanceServer.Active = true;
                task.delay(3, function() -- Line: 2485
                    -- upvalues: u368 (copy), u312 (ref), LocalPlayer (ref), instanceServer (ref), u149 (ref)
                    if u312 ~= u368 then
                        return;
                    end;

                    if LocalPlayer:GetAttribute("Teleporting") == true and true or LocalPlayer:GetAttribute("CreatingServer") == true then
                        instanceServer.Active = false;

                        return;
                    end;

                    instanceServer.Text = u149 and u149.IsOwner and "[APPLY CHANGES]" or "[CREATE SERVER]";
                    instanceServer.TextColor3 = Color3.fromRGB(255, 255, 255);
                    instanceServer.Active = LocalPlayer:GetAttribute("Teleporting") ~= true and LocalPlayer:GetAttribute("CreatingServer") ~= true;
                end);
            end;

            return;
        end;

        u312 = u312 + 1;
        u144 = false;
        u146 = u146 + 1;
        u147 = true;
        u311 = true;
        instanceServer.Text = "TELEPORTING...";
        instanceServer.TextColor3 = Color3.fromRGB(85, 255, 127);
        instanceServer.Active = false;
    end;

    game.ReplicatedStorage:WaitForChild("Replication").OnClientEvent:Connect(onrep);
    Joinable.Activated:Connect(function() -- Line: 2499
        -- upvalues: ogclick (copy), u149 (copy), Joinable (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
        if ogclick then
            ogclick:Play();
        end;

        u149.ListServer = not u149.ListServer;
        local v369 = Joinable;
        local ListServer = u149.ListServer;

        if not v369 then
            return;
        end;

        local val = v369:FindFirstChild("val");

        if not val then
            return;
        end;

        val.Text = ListServer and "TRUE" or "FALSE";
        val.TextColor3 = ListServer and Color3_fromRGB_ret or Color3_fromRGB_ret2;
    end);
    setvaltogglevisual(Joinable, true);
    setvaltogglevisual(Friends, false);
    (function(p370, p371) -- Line: 2508
        if not p370 then
            return;
        end;

        if p370:IsA("TextButton") or p370:IsA("TextLabel") then
            p370.Text = p371;

            return;
        end;

        for _, child in ipairs(p370:GetChildren()) do
            if child.Name ~= "val" and (child:IsA("TextLabel") or child:IsA("TextButton")) then
                child.Text = p371;

                return;
            end;
        end;
    end)(Joinable, "LISTED");
    CustomServers.Visible = false;
    u149.Tag = "";

    local function wireValTextboxToggle(p372, p373) -- Line: 2527
        -- upvalues: u124 (copy), ogclick (copy)
        if not p372 then
            return nil;
        end;

        local u374 = p372:FindFirstChildWhichIsA("TextBox");

        if not u374 then
            return nil;
        end;

        local u376 = p373.onCommit or function(p375) -- Line: 2533
        end;
        pcall(function() -- Line: 2535
            -- upvalues: u374 (copy)
            u374.ClearTextOnFocus = false;
        end);
        u374.PlaceholderText = u124.valdefaulttext;
        u374.PlaceholderColor3 = u124.valdefaultcolor;
        u374.Text = "";
        u374.TextColor3 = u124.valdefaultcolor;
        local u377 = {
            value = "",
            applied = false
        };

        local function paintColor() -- Line: 2543
            -- upvalues: u377 (copy), u374 (copy), u124 (ref)
            if u377.value == nil or u377.value == "" then
                u374.TextColor3 = u124.valdefaultcolor;

                return;
            end;

            u374.TextColor3 = u377.applied and u124.valsetcolor or u124.valdefaultcolor;
        end;

        local function commitFromBox() -- Line: 2554
            -- upvalues: u374 (copy), u377 (copy), u124 (ref), u376 (copy)
            local v378 = string.gsub(tostring(u374.Text or ""), "^%s+", ""):gsub("%s+$", "");

            if v378 ~= u377.value then
                u377.applied = false;
            end;

            u377.value = v378;
            u374.Text = v378;

            if u377.value == nil or u377.value == "" then
                u374.TextColor3 = u124.valdefaultcolor;
            else
                u374.TextColor3 = u377.applied and u124.valsetcolor or u124.valdefaultcolor;
            end;

            u376(v378);
        end;

        p372.InputBegan:Connect(function(p379) -- Line: 2565
            -- upvalues: ogclick (ref), u374 (copy)
            if p379.UserInputType ~= Enum.UserInputType.MouseButton1 and p379.UserInputType ~= Enum.UserInputType.Touch then
                return;
            end;

            if ogclick then
                ogclick:Play();
            end;

            u374:CaptureFocus();
        end);
        u374.FocusLost:Connect(function(p380) -- Line: 2572
            -- upvalues: commitFromBox (copy)
            commitFromBox();
        end);

        return {
            setValue = function(p381, p382) -- Line: 2577, Name: setValue
                -- upvalues: u377 (copy), u374 (copy), u124 (ref)
                u377.value = p381 or "";
                u377.applied = p382 == true;
                u374.Text = u377.value;

                if u377.value == nil or u377.value == "" then
                    u374.TextColor3 = u124.valdefaultcolor;

                    return;
                end;

                u374.TextColor3 = u377.applied and u124.valsetcolor or u124.valdefaultcolor;
            end,

            getValue = function() -- Line: 2583, Name: getValue
                -- upvalues: u377 (copy)
                return u377.value or "";
            end,

            collapse = function() -- Line: 2585, Name: collapse
                -- upvalues: u374 (copy), commitFromBox (copy)
                pcall(function() -- Line: 2586
                    -- upvalues: u374 (ref)
                    u374:ReleaseFocus();
                end);
                commitFromBox();
            end,

            markApplied = function() -- Line: 2589, Name: markApplied
                -- upvalues: u377 (copy), u374 (copy), u124 (ref)
                if u377.value == nil or u377.value == "" then
                    u377.applied = false;
                else
                    u377.applied = true;
                end;

                if u377.value == nil or u377.value == "" then
                    u374.TextColor3 = u124.valdefaultcolor;

                    return;
                end;

                u374.TextColor3 = u377.applied and u124.valsetcolor or u124.valdefaultcolor;
            end
        };
    end;

    u124.tagHandle = wireValTextboxToggle(u124.tagButton, {
        onCommit = function(p383) -- Line: 2601, Name: onCommit
            -- upvalues: u149 (copy)
            u149.Tag = p383;
        end
    });
    u124.pwHandle = wireValTextboxToggle(u124.passwordButton, {
        onCommit = function(p384) -- Line: 2608, Name: onCommit
            -- upvalues: u124 (copy)
            u124.PendingPasswordChange = p384;
        end
    });
    u124.bannerHandle = wireValTextboxToggle(u124.bannerButton, {
        onCommit = function(p385) -- Line: 2614, Name: onCommit
            -- upvalues: u149 (copy)
            u149.Banner = p385;
        end
    });
    local u386 = u124.passwordButton and u124.passwordButton:FindFirstChildWhichIsA("TextBox");

    if u386 then
        pcall(function() -- Line: 2621
            -- upvalues: u386 (copy)
            u386.TextHidden = true;
        end);
    end;

    local v387 = u124.applyButton and u124.applyButton:FindFirstChild("TemplateText");
    u124.applyTextLabel = v387;

    if u124.applyButton and u124.applyTextLabel then
        u124.applyIdleText = u124.applyTextLabel.Text;
        local Color3_fromRGB_ret4 = Color3.fromRGB(115, 255, 159);
        local Color3_fromRGB_ret5 = Color3.fromRGB(255, 87, 95);
        u124.applyIdleColor = u124.applyTextLabel.TextColor3;

        function u124.setApplyText(p388, p389) -- Line: 2632
            -- upvalues: u124 (copy)
            if p389 ~= u124.applyVersion then
                return;
            end;

            u124.applyTextLabel.Text = p388;
        end;

        function u124.tweenApplyColor(p390, p391) -- Line: 2637
            -- upvalues: u124 (copy), TweenService (copy)
            if p391 ~= u124.applyVersion then
                return;
            end;

            TweenService:Create(u124.applyTextLabel, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                TextColor3 = p390
            }):Play();
        end;

        function u124.settingsDiffer() -- Line: 2646
            -- upvalues: u149 (copy), u124 (copy)
            local v392 = u149;
            local LastApplied = u124.LastApplied;

            return v392.Name ~= LastApplied.Name and true or (v392.ListServer ~= LastApplied.ListServer and true or (v392.FriendsAllowed ~= LastApplied.FriendsAllowed and true or ((v392.Tag or "") ~= (LastApplied.Tag or "") and true or ((v392.Banner or "") ~= (LastApplied.Banner or "") and true or u124.PendingPasswordChange ~= nil))));
        end;

        function u124.animateApplying(u393) -- Line: 2658
            -- upvalues: u124 (copy)
            task.spawn(function() -- Line: 2659
                -- upvalues: u124 (ref), u393 (copy)
                local v394 = 0;

                while u124.applyVersion == u393 and u124.applyLocked do
                    v394 = (v394 + 1) % 4;
                    u124.setApplyText("APPLYING" .. string.rep(" .", v394), u393);
                    task.wait(0.3);
                end;
            end);
        end;

        function u124.finishWithMessage(p395, p396, p397, p398) -- Line: 2669
            -- upvalues: u124 (copy)
            if p395 ~= u124.applyVersion then
                return;
            end;

            local v399 = u124;
            v399.applyVersion = v399.applyVersion + 1;
            local applyVersion = u124.applyVersion;
            u124.setApplyText(p396, applyVersion);

            if p398 then
                u124.tweenApplyColor(p398, applyVersion);
            end;

            task.delay(p397 or 1, function() -- Line: 2675
                -- upvalues: applyVersion (copy), u124 (ref)
                if applyVersion ~= u124.applyVersion then
                    return;
                end;

                u124.setApplyText(u124.applyIdleText or "APPLY CHANGES", applyVersion);
                u124.tweenApplyColor(u124.applyIdleColor, applyVersion);
                u124.applyLocked = false;

                if u124.applyButton:IsA("GuiButton") then
                    u124.applyButton.Active = true;
                end;
            end);
        end;

        function u124.finishApplied(p400) -- Line: 2686
            -- upvalues: u124 (copy), Color3_fromRGB_ret4 (copy)
            u124.finishWithMessage(p400, "APPLIED!", 1, Color3_fromRGB_ret4);
        end;

        function u124.finishFailed(p401, p402) -- Line: 2689
            -- upvalues: u124 (copy), Color3_fromRGB_ret5 (copy)
            u124.finishWithMessage(p401, p402 or "FAILED", 1.5, Color3_fromRGB_ret5);
        end;

        u124.lastAppliedAt = (-1 / 0);
        u124.applyButton.Activated:Connect(function() -- Line: 2696
            -- upvalues: ogclick (copy), u124 (copy), u149 (copy), Color3_fromRGB_ret5 (copy), normalizebannerinput (copy), Ranked (copy), PopulateMyServerRow (copy)
            if ogclick then
                ogclick:Play();
            end;

            if u124.applyLocked then
                return;
            end;

            if u149.IsRemoteOwner == true then
                return;
            end;

            if u124.tagHandle then
                u124.tagHandle.collapse();
            end;

            if u124.pwHandle then
                u124.pwHandle.collapse();
            end;

            if u124.bannerHandle then
                u124.bannerHandle.collapse();
            end;

            local v403 = u124;
            v403.applyVersion = v403.applyVersion + 1;
            local applyVersion = u124.applyVersion;
            u124.applyLocked = true;

            if u124.applyButton:IsA("GuiButton") then
                u124.applyButton.Active = false;
            end;

            local v404 = 30 - (tick() - u124.lastAppliedAt);

            if v404 > 0 then
                u124.finishWithMessage(applyVersion, "COOLDOWN : " .. math.ceil(v404), math.min(2, v404), Color3_fromRGB_ret5);

                return;
            end;

            if not u124.settingsDiffer() then
                u124.finishWithMessage(applyVersion, "NO CHANGES", 1.2, Color3.fromRGB(255, 200, 100));

                return;
            end;

            local v405 = u149.Tag or "";
            local v406 = normalizebannerinput(u149.Banner or "");
            local u407 = {
                FriendsOnly = false,
                Name = u149.Name,
                Listed = u149.ListServer,
                Tag = v405,
                TagsArray = v405 == "" and {} or ({ v405 } or {}),
                Banner = v406,
                PwChange = u124.PendingPasswordChange
            };
            u124.animateApplying(applyVersion);
            task.spawn(function() -- Line: 2738
                -- upvalues: Ranked (ref), u407 (copy), applyVersion (copy), u124 (ref), PopulateMyServerRow (ref)
                local CustomServerHandler = Ranked:WaitForChild("CustomServerHandler");
                local success, result = pcall(function() -- Line: 2741
                    -- upvalues: CustomServerHandler (copy), u407 (ref)
                    return CustomServerHandler:InvokeServer({
                        Action = "UpdateServer",
                        ServerName = u407.Name,
                        IsListed = u407.Listed,
                        FriendsOnly = u407.FriendsOnly,
                        Tags = u407.TagsArray,
                        Banner = u407.Banner
                    });
                end);

                if applyVersion ~= u124.applyVersion then
                    return;
                end;

                if not (success and (result and result.ok)) then
                    u124.finishFailed(applyVersion, "FAILED");

                    return;
                end;

                if u407.PwChange ~= nil then
                    local success2, result2 = pcall(function() -- Line: 2759
                        -- upvalues: CustomServerHandler (copy), u407 (ref)
                        return CustomServerHandler:InvokeServer({
                            Action = "SetPassword",
                            Password = u407.PwChange
                        });
                    end);

                    if applyVersion ~= u124.applyVersion then
                        return;
                    end;

                    if not (success2 and (result2 and result2.ok)) then
                        u124.finishFailed(applyVersion, "PW FAILED");

                        return;
                    end;

                    u124.LastApplied.HasPassword = u407.PwChange ~= "";
                    u124.PendingPasswordChange = nil;
                end;

                u124.LastApplied.Name = u407.Name;
                u124.LastApplied.ListServer = u407.Listed;
                u124.LastApplied.FriendsAllowed = u407.FriendsOnly;
                u124.LastApplied.Tag = u407.Tag;
                u124.LastApplied.Banner = u407.Banner or "";
                u124.lastAppliedAt = tick();
                PopulateMyServerRow();

                if u124.tagHandle then
                    u124.tagHandle.markApplied();
                end;

                if u124.bannerHandle then
                    u124.bannerHandle.markApplied();
                end;

                if u407.PwChange ~= nil and u124.pwHandle then
                    u124.pwHandle.markApplied();
                end;

                u124.finishApplied(applyVersion);
            end);
        end);
    end;

    u164 = function(u408, u409) -- Line: 2796
        -- upvalues: u154 (ref), u10 (ref), SetLoading (copy), u156 (ref), u155 (ref), u139 (copy), u163 (ref), u56 (copy), u58 (copy), u77 (copy), u73 (ref), u114 (copy), u75 (ref), u76 (ref), u140 (ref), Searchbox2 (copy), GetServerBrowserData (copy), u9 (copy), u8 (copy), MainScroller (copy), u157 (ref), u137 (copy), u138 (copy), u165 (ref), refreshfriendsset (copy), LocalPlayer (copy), u159 (ref), ServerTemplate2 (copy), resolveserverregiondisplay (copy), estimatePing (copy), Players (copy), u74 (ref), formatUptime (copy)
        if u154 then
            return;
        end;

        local v410 = tick() - u10;
        local u411 = v410 >= 1.75 and 0 or 1.75 - v410;
        SetLoading(true);
        u156 = tick();
        u155 = u155 + 1;
        local u412 = u155;
        task.spawn(function() -- Line: 2812
            -- upvalues: u411 (ref), u412 (copy), u155 (ref), u139 (ref), u163 (ref), u56 (ref), u58 (ref), u77 (ref), u73 (ref), u114 (ref), u75 (ref), u76 (ref), u140 (ref), Searchbox2 (ref), GetServerBrowserData (ref), u10 (ref), SetLoading (ref), u408 (copy), u409 (copy), u9 (ref), u8 (ref), MainScroller (ref), u157 (ref), u137 (ref), u138 (ref), u165 (ref), refreshfriendsset (ref), LocalPlayer (ref), u159 (ref), ServerTemplate2 (ref), resolveserverregiondisplay (ref), estimatePing (ref), Players (ref), u74 (ref), formatUptime (ref)
            if u411 > 0 then
                task.wait(u411);

                if u412 ~= u155 then
                    return;
                end;
            end;

            local v413 = {};
            local v414 = "GLOBAL";

            for i, _ in pairs(u139.Countries) do
                table.insert(v413, i);
            end;

            if #v413 == 1 then
                v414 = v413[1];
            end;

            local v415;

            if u163 == "Custom Serverlist" then
                v415 = "Custom Servers";
            else
                local _ = u163 == "Server List";
                v415 = "Server List";
            end;

            local v416 = {};
            local v417 = {};

            for _, v in ipairs(u56) do
                if u58[v] ~= "ANY" then
                    table.insert(v416, v);
                end;
            end;

            table.sort(v416, function(p418, p419) -- Line: 2845
                -- upvalues: u77 (ref)
                return (u77[p418] or 99) < (u77[p419] or 99);
            end);

            for _, v in ipairs(v416) do
                local v420 = {
                    By = v,
                    Dir = string.lower(u58[v])
                };
                table.insert(v417, v420);
            end;

            local v421 = {};

            for i, _ in pairs(u73) do
                table.insert(v421, i);
            end;

            local u422 = {
                QueryV2 = true,
                limit = 60,
                Page = u140,
                Search = Searchbox2.Text,
                Category = v415,
                Region = v414,
                Filters = {
                    FriendsOnly = false,
                    Countries = u139.Countries,
                    Tags = v421,
                    HideFull = u114.pending.hidefull == true,
                    HideTagged = u114.pending.hastag == false,
                    HidePassword = u114.pending.haspass == false,
                    MinKills = u75,
                    MaxKills = u76
                },
                Sort = {
                    Keys = v417
                },
                notFull = u139.NotFull
            };
            local success, result = pcall(function() -- Line: 2881
                -- upvalues: GetServerBrowserData (ref), u422 (copy)
                return GetServerBrowserData:InvokeServer(u422);
            end);

            if u412 ~= u155 then
                return;
            end;

            if not (success and (result and result.ok)) then
                u10 = tick();
                SetLoading(false);

                return;
            end;

            if u408 and not u409 then
                local v423 = u9[u163];

                if v423 then
                    local v424 = u8[u163] or {};

                    for _, v in ipairs(v423) do
                        if v and v.Parent then
                            v.Visible = false;
                            table.insert(v424, v);
                        end;
                    end;

                    u8[u163] = v424;
                    u9[u163] = nil;
                end;

                MainScroller.CanvasPosition = Vector2.new(0, 0);
            end;

            u157 = result.total or 0;

            if u137 then
                u137.Text = "ACTIVE: " .. u157;
            end;

            local v425 = 0;
            local v426 = 0;

            for _, v in ipairs(result.servers or {}) do
                if v.hasPassword == true then
                    v426 = v426 + 1;
                end;

                if typeof(v.tags) == "table" and #v.tags > 0 then
                    v425 = v425 + 1;
                end;
            end;

            table.concat(v421, ",");
            local v427 = "";

            for i, _ in pairs(u139.Countries or {}) do
                if v427 ~= "" then
                    v427 = v427 .. ",";
                end;

                v427 = v427 .. tostring(i);
            end;

            local v428 = tonumber(result.pages) or 1;
            local math_max_ret = math.max(1, v428);

            if math_max_ret < u140 then
                u140 = math_max_ret;

                if u138 then
                    u138.Text = "";
                end;
            end;

            u165(u157, u140);
            local v429 = { "rbxassetid://133795601107199", "rbxassetid://117169709077351", "rbxassetid://139669726267144", "rbxassetid://93030332650834", "rbxassetid://89030584766632" };
            local v430 = 0;

            if not result.servers or #result.servers <= 0 then
                u10 = tick();
                SetLoading(false);

                return;
            end;

            refreshfriendsset();
            local v431 = 0;

            for _, v in ipairs(result.servers) do
                if u412 ~= u155 then
                    return;
                end;

                local v432, v433, v434, v435, v436, v437, v438, v439, v440, v441, v442, v443, v444, v445, v446, v447, v448, v449, v450, v451, v452, v453, v454, v455, v456;

                if v.friendsOnly == true then
                    local v457 = tonumber(v.vipOwnerId);

                    if not (v457 and (v457 > 0 and (v457 ~= LocalPlayer.UserId and not u159[v457]))) then
                        v430 = v430 + 1;
                        v432 = u8[u163];

                        if v432 and #v432 > 0 then
                            v433 = table.remove(v432);
                        else
                            v433 = ServerTemplate2:Clone();
                        end;

                        v434 = v433.RealButton;
                        v435 = v.name or "Unknown Server";
                        v436, v437, v438 = resolveserverregiondisplay(v);
                        v439, v440 = estimatePing(v437);
                        v434.ServerName.Text = v435;
                        v441 = tostring(v.banner or "");

                        if v441 == "" or not v441 then
                            v441 = v429[math.random(1, #v429)];
                        end;

                        v434.Image = v441;
                        v434.activeplayers.Text = (v.players or 0) .. "/" .. (v.max or Players.MaxPlayers);
                        v434.ServerRegion.Text = v436;
                        v442 = tonumber(v.queue) or 0;
                        v443 = v434:FindFirstChild("linecount");

                        if v442 > 0 then
                            if not v443 then
                                v443 = v434.activeplayers:Clone();
                                v443.Name = "linecount";
                                v443.Position = UDim2.fromScale(0.7986, 0.275);
                                v443.Size = UDim2.fromScale(0.181, 0.125);
                                v443.TextXAlignment = Enum.TextXAlignment.Center;
                                v443.TextColor3 = Color3.fromRGB(255, 214, 102);
                                v443.TextStrokeTransparency = 0;
                                v443.Parent = v434;
                            end;

                            v443.Text = v442 .. " IN LINE";
                            v443.Visible = true;
                        elseif v443 then
                            v443.Visible = false;
                        end;

                        if v434:FindFirstChild("averagekills") then
                            v434.averagekills.Text = v.avgKills or "0";
                        end;

                        if v434:FindFirstChild("serveridholder") and v434.serveridholder:FindFirstChild("serverid") then
                            v444 = v.joinCode or "????";
                            v445 = v434.serveridholder.serverid;

                            if v.hasPassword == true then
                                v444 = v444 .. " 🔒" or v444;
                            end;

                            v445.Text = v444;
                        end;

                        v446 = v434:FindFirstChild("tager");

                        if v446 then
                            v447 = v.tags;

                            if typeof(v447) == "table" then
                                v448 = #v447 > 0;
                            else
                                v448 = false;
                            end;

                            v446.Visible = v448;

                            if v448 then
                                v449 = v446:FindFirstChild("tag");

                                if v449 then
                                    v450 = nil;

                                    if u74 > 0 then
                                        v451 = v;

                                        for i, v3 in ipairs(v447) do
                                            if u73[string.lower((tostring(v3)))] then
                                                v450 = tostring(v3);
                                                break;
                                            end;
                                        end;
                                    else
                                        v451 = v;
                                    end;

                                    v449.Text = v450 or tostring(v447[1]);
                                else
                                    v451 = v;
                                end;
                            else
                                v451 = v;
                            end;
                        else
                            v451 = v;
                        end;

                        v452 = v451.id == game.JobId;

                        if v451.mode == "VIP" then
                            v453 = tonumber(v451.vipOwnerId) == LocalPlayer.UserId;
                        else
                            v453 = false;
                        end;

                        if v434:FindFirstChild("Currentserver") then
                            v434.Currentserver.Visible = v452;
                        end;

                        if v452 or v453 then
                            v433.LayoutOrder = -1000;
                            v434.LayoutOrder = -1000;
                        else
                            v433.LayoutOrder = v430;
                            v434.LayoutOrder = v430;
                        end;

                        v454 = tonumber(v451.uptime) or 0;

                        if v434:FindFirstChild("ServerAge") then
                            v455 = formatUptime(v454);

                            if v451.mode == "VIP" and (v451.vip and v451.vip ~= "") then
                                v455 = v455 .. ", <stroke color=\"#000000\" joins=\"miter\" thickness=\"1\" transparency=\"0.5\">" .. v451.vip .. "</stroke>";
                                v434.ServerAge.RichText = true;
                            else
                                v434.ServerAge.RichText = false;
                            end;

                            v434.ServerAge.Text = v455;
                        end;

                        if v434:FindFirstChild("countryflag") then
                            v434.countryflag.Transparency = 1;
                        end;

                        v434.ServerRegion.Text = v436 .. " " .. v438;
                        v456 = v434:FindFirstChild("passwordIcon");

                        if v456 then
                            v456.Visible = v451.hasPassword == true;
                        end;

                        v434:SetAttribute("SLServerId", v451.id);
                        v434:SetAttribute("SLServerCode", v451.serverCode or "");
                        v434:SetAttribute("SLServerJoinCode", v451.joinCode or "");
                        v434:SetAttribute("SLServerHasPassword", v451.hasPassword == true);
                        v434:SetAttribute("SLServerName", v435);
                        v434:SetAttribute("SLServerFull", (tonumber(v451.players) or 0) >= (tonumber(v451.max) or Players.MaxPlayers));
                        v433:SetAttribute("OwningTab", u163);
                        v433.Parent = MainScroller;
                        v433.Visible = true;
                        u9[u163] = u9[u163] or {};
                        table.insert(u9[u163], v433);
                        v431 = v431 + 1;

                        if v431 >= 20 and (v431 - 20) % 5 == 0 then
                            task.wait();

                            if u412 ~= u155 then
                                return;
                            end;
                        end;
                    end;
                else
                    v430 = v430 + 1;
                    v432 = u8[u163];

                    if v432 and #v432 > 0 then
                        v433 = table.remove(v432);
                    else
                        v433 = ServerTemplate2:Clone();
                    end;

                    v434 = v433.RealButton;
                    v435 = v.name or "Unknown Server";
                    v436, v437, v438 = resolveserverregiondisplay(v);
                    v439, v440 = estimatePing(v437);
                    v434.ServerName.Text = v435;
                    v441 = tostring(v.banner or "");

                    if v441 == "" or not v441 then
                        v441 = v429[math.random(1, #v429)];
                    end;

                    v434.Image = v441;
                    v434.activeplayers.Text = (v.players or 0) .. "/" .. (v.max or Players.MaxPlayers);
                    v434.ServerRegion.Text = v436;
                    v442 = tonumber(v.queue) or 0;
                    v443 = v434:FindFirstChild("linecount");

                    if v442 > 0 then
                        if not v443 then
                            v443 = v434.activeplayers:Clone();
                            v443.Name = "linecount";
                            v443.Position = UDim2.fromScale(0.7986, 0.275);
                            v443.Size = UDim2.fromScale(0.181, 0.125);
                            v443.TextXAlignment = Enum.TextXAlignment.Center;
                            v443.TextColor3 = Color3.fromRGB(255, 214, 102);
                            v443.TextStrokeTransparency = 0;
                            v443.Parent = v434;
                        end;

                        v443.Text = v442 .. " IN LINE";
                        v443.Visible = true;
                    elseif v443 then
                        v443.Visible = false;
                    end;

                    if v434:FindFirstChild("averagekills") then
                        v434.averagekills.Text = v.avgKills or "0";
                    end;

                    if v434:FindFirstChild("serveridholder") and v434.serveridholder:FindFirstChild("serverid") then
                        v444 = v.joinCode or "????";
                        v445 = v434.serveridholder.serverid;

                        if v.hasPassword == true then
                            v444 = v444 .. " 🔒" or v444;
                        end;

                        v445.Text = v444;
                    end;

                    v446 = v434:FindFirstChild("tager");

                    if v446 then
                        v447 = v.tags;

                        if typeof(v447) == "table" then
                            v448 = #v447 > 0;
                        else
                            v448 = false;
                        end;

                        v446.Visible = v448;

                        if v448 then
                            v449 = v446:FindFirstChild("tag");

                            if v449 then
                                v450 = nil;

                                if u74 > 0 then
                                    v451 = v;

                                    for i, v3 in ipairs(v447) do
                                        if u73[string.lower((tostring(v3)))] then
                                            v450 = tostring(v3);
                                            break;
                                        end;
                                    end;
                                else
                                    v451 = v;
                                end;

                                v449.Text = v450 or tostring(v447[1]);
                            else
                                v451 = v;
                            end;
                        else
                            v451 = v;
                        end;
                    else
                        v451 = v;
                    end;

                    v452 = v451.id == game.JobId;

                    if v451.mode == "VIP" then
                        v453 = tonumber(v451.vipOwnerId) == LocalPlayer.UserId;
                    else
                        v453 = false;
                    end;

                    if v434:FindFirstChild("Currentserver") then
                        v434.Currentserver.Visible = v452;
                    end;

                    if v452 or v453 then
                        v433.LayoutOrder = -1000;
                        v434.LayoutOrder = -1000;
                    else
                        v433.LayoutOrder = v430;
                        v434.LayoutOrder = v430;
                    end;

                    v454 = tonumber(v451.uptime) or 0;

                    if v434:FindFirstChild("ServerAge") then
                        v455 = formatUptime(v454);

                        if v451.mode == "VIP" and (v451.vip and v451.vip ~= "") then
                            v455 = v455 .. ", <stroke color=\"#000000\" joins=\"miter\" thickness=\"1\" transparency=\"0.5\">" .. v451.vip .. "</stroke>";
                            v434.ServerAge.RichText = true;
                        else
                            v434.ServerAge.RichText = false;
                        end;

                        v434.ServerAge.Text = v455;
                    end;

                    if v434:FindFirstChild("countryflag") then
                        v434.countryflag.Transparency = 1;
                    end;

                    v434.ServerRegion.Text = v436 .. " " .. v438;
                    v456 = v434:FindFirstChild("passwordIcon");

                    if v456 then
                        v456.Visible = v451.hasPassword == true;
                    end;

                    v434:SetAttribute("SLServerId", v451.id);
                    v434:SetAttribute("SLServerCode", v451.serverCode or "");
                    v434:SetAttribute("SLServerJoinCode", v451.joinCode or "");
                    v434:SetAttribute("SLServerHasPassword", v451.hasPassword == true);
                    v434:SetAttribute("SLServerName", v435);
                    v434:SetAttribute("SLServerFull", (tonumber(v451.players) or 0) >= (tonumber(v451.max) or Players.MaxPlayers));
                    v433:SetAttribute("OwningTab", u163);
                    v433.Parent = MainScroller;
                    v433.Visible = true;
                    u9[u163] = u9[u163] or {};
                    table.insert(u9[u163], v433);
                    v431 = v431 + 1;

                    if v431 >= 20 and (v431 - 20) % 5 == 0 then
                        task.wait();

                        if u412 ~= u155 then
                            return;
                        end;
                    end;
                end;
            end;

            u10 = tick();
            SetLoading(false);
        end);
    end;

    (function() -- Line: 3107
        -- upvalues: RefreshServer (copy), TweenService (copy), ogclick (copy), u149 (copy), Ranked (copy), PopulateMyServerRow (copy)
        local Color3_fromRGB_ret4 = Color3.fromRGB(115, 255, 159);
        local Color3_fromRGB_ret5 = Color3.fromRGB(255, 87, 95);
        local u458 = RefreshServer:FindFirstChild("TemplateText") or RefreshServer;
        local Text = u458.Text;
        local TextColor3 = u458.TextColor3;
        local u459 = 0;
        local u460 = false;
        local u461 = (-1 / 0);

        local function setRefreshText(p462, p463, p464) -- Line: 3118
            -- upvalues: u459 (ref), u458 (copy)
            if p464 ~= u459 then
                return;
            end;

            u458.Text = p462;

            if p463 then
                u458.TextColor3 = p463;
            end;
        end;

        local function tweenColor(p465, p466) -- Line: 3124
            -- upvalues: u459 (ref), TweenService (ref), u458 (copy)
            if p466 ~= u459 then
                return;
            end;

            TweenService:Create(u458, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                TextColor3 = p465
            }):Play();
        end;

        local function finalize(p467, p468, p469, p470) -- Line: 3133
            -- upvalues: u459 (ref), u458 (copy), tweenColor (copy), Text (copy), TextColor3 (copy), u460 (ref), RefreshServer (ref)
            if p467 ~= u459 then
                return;
            end;

            u459 = u459 + 1;
            local u471 = u459;

            if u471 == u459 then
                u458.Text = p468;

                if p469 then
                    u458.TextColor3 = p469;
                end;
            end;

            if p469 then
                tweenColor(p469, u471);
            end;

            task.delay(p470 or 1, function() -- Line: 3139
                -- upvalues: u471 (copy), u459 (ref), Text (ref), TextColor3 (ref), u458 (ref), tweenColor (ref), u460 (ref), RefreshServer (ref)
                if u471 ~= u459 then
                    return;
                end;

                local v472 = Text;
                local v473 = TextColor3;

                if u471 == u459 then
                    u458.Text = v472;

                    if v473 then
                        u458.TextColor3 = v473;
                    end;
                end;

                tweenColor(TextColor3, u471);
                u460 = false;
                RefreshServer.Active = true;
            end);
        end;

        local function animateRefreshing(u474) -- Line: 3148
            -- upvalues: u459 (ref), u460 (ref), u458 (copy)
            task.spawn(function() -- Line: 3149
                -- upvalues: u459 (ref), u474 (copy), u460 (ref), u458 (ref)
                local v475 = 0;

                while u459 == u474 and u460 do
                    v475 = (v475 + 1) % 3;
                    local v476 = "REFRESHING" .. string.rep(" .", v475);

                    if u474 == u459 then
                        u458.Text = v476;
                    end;

                    task.wait(0.3);
                end;
            end);
        end;

        RefreshServer.Activated:Connect(function() -- Line: 3160
            -- upvalues: ogclick (ref), u460 (ref), u149 (ref), u459 (ref), RefreshServer (ref), u461 (ref), finalize (copy), Color3_fromRGB_ret5 (copy), u458 (copy), Ranked (ref), PopulateMyServerRow (ref), Color3_fromRGB_ret4 (copy)
            if ogclick then
                ogclick:Play();
            end;

            if u460 then
                return;
            end;

            if u149.IsRemoteOwner == true then
                return;
            end;

            u459 = u459 + 1;
            local u477 = u459;
            u460 = true;
            RefreshServer.Active = false;
            local v478 = 500 - (tick() - u461);

            if v478 > 0 then
                finalize(u477, "COOLDOWN : " .. math.ceil(v478), Color3_fromRGB_ret5, (math.min(2, v478)));

                return;
            end;

            task.spawn(function() -- Line: 3149
                -- upvalues: u459 (ref), u477 (copy), u460 (ref), u458 (ref)
                local v479 = 0;

                while u459 == u477 and u460 do
                    v479 = (v479 + 1) % 3;
                    local v480 = "REFRESHING" .. string.rep(" .", v479);

                    if u477 == u459 then
                        u458.Text = v480;
                    end;

                    task.wait(0.3);
                end;
            end);
            task.spawn(function() -- Line: 3180
                -- upvalues: Ranked (ref), u477 (copy), u459 (ref), u461 (ref), u149 (ref), PopulateMyServerRow (ref), finalize (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret5 (ref)
                local CustomServerHandler = Ranked:WaitForChild("CustomServerHandler");
                local success, result = pcall(function() -- Line: 3182
                    -- upvalues: CustomServerHandler (copy)
                    return CustomServerHandler:InvokeServer({
                        Action = "RefreshCode"
                    });
                end);

                if u477 ~= u459 then
                    return;
                end;

                if success and (result and result.ok) then
                    u461 = tick();
                    u149.JoinCode = result.joinCode;
                    PopulateMyServerRow();
                    finalize(u477, "REFRESHED", Color3_fromRGB_ret4, 1);

                    return;
                end;

                local v481 = result and result.error or "Failed to refresh";
                local string_match = string.match;
                local v482 = tostring(v481);
                local v483 = tonumber(string_match(v482, "(%d+)"));

                if v483 then
                    finalize(u477, "COOLDOWN : " .. v483, Color3_fromRGB_ret5, 2);

                    return;
                end;

                finalize(u477, string.upper((tostring(v481))), Color3_fromRGB_ret5, 2);
            end);
        end);
    end)();
    DestroyServer.Activated:Connect(function() -- Line: 3208
        -- upvalues: ogclick (copy), u147 (ref), u311 (ref), DestroyServer (copy), u145 (ref), u144 (ref), instanceServer (copy), RefreshServer (copy), Ranked (copy), u149 (copy), LocalPlayer (copy), HttpService (copy), Joinable (copy), keepGuiObjectHidden (copy), Friends (copy), u124 (copy), ServerName (copy), ServerTemplate (copy)
        if ogclick then
            ogclick:Play();
        end;

        if u147 then
            return;
        end;

        if u311 then
            return;
        end;

        if DestroyServer.Text ~= "[CONFIRM?]" then
            DestroyServer.Text = "[CONFIRM?]";
            DestroyServer.BackgroundColor3 = Color3.fromRGB(255, 200, 0);

            if u145 then
                task.cancel(u145);
            end;

            u145 = task.delay(2, function() -- Line: 3221
                -- upvalues: DestroyServer (ref), u145 (ref)
                DestroyServer.Text = "[DELETE SERVER]";
                DestroyServer.BackgroundColor3 = Color3.fromRGB(255, 85, 85);
                u145 = nil;
            end);

            return;
        end;

        if u145 then
            task.cancel(u145);
            u145 = nil;
        end;

        DestroyServer.Text = "[DELETE SERVER]";
        DestroyServer.BackgroundColor3 = Color3.fromRGB(255, 85, 85);
        u147 = true;
        u311 = true;
        u144 = false;
        instanceServer.Visible = true;
        instanceServer.Text = "Destroying server...";
        instanceServer.TextColor3 = Color3.fromRGB(255, 200, 100);
        instanceServer.Active = false;
        DestroyServer.Active = false;
        RefreshServer.Active = false;
        local CustomServerHandler = Ranked:WaitForChild("CustomServerHandler");
        local success, result = pcall(function() -- Line: 3252
            -- upvalues: CustomServerHandler (copy)
            return CustomServerHandler:InvokeServer({
                Action = "DeleteServer"
            });
        end);

        if success and (result and result.ok) then
            if result.shuttingDown then
                instanceServer.Text = "Server shutting down...";
                instanceServer.TextColor3 = Color3.fromRGB(255, 200, 100);

                return;
            end;

            instanceServer.Text = "Server destroyed!";
            instanceServer.TextColor3 = Color3.fromRGB(85, 255, 127);
            u149.IsOwner = false;
            u149.IsRemoteOwner = false;
            LocalPlayer:SetAttribute("CustomServerData", HttpService:JSONEncode({
                ownsServer = false
            }));
            task.wait(2);

            if workspace:GetAttribute("CustomServerOwnerId") == nil then
                instanceServer.Text = "[CREATE SERVER]";
                instanceServer.TextColor3 = Color3.fromRGB(255, 255, 255);
                instanceServer.Active = true;
                DestroyServer.Visible = false;
                DestroyServer.Active = true;
                RefreshServer.Visible = false;
                RefreshServer.Active = true;

                if Joinable then
                    Joinable.Visible = true;
                end;

                keepGuiObjectHidden(Friends);

                if u124.applyButton then
                    u124.applyButton.Visible = false;
                end;

                if u124.tagButton then
                    u124.tagButton.Visible = true;
                end;

                if u124.passwordButton then
                    u124.passwordButton.Visible = true;
                end;

                if u124.bannerButton then
                    u124.bannerButton.Visible = true;
                end;

                if ServerName then
                    ServerName.Visible = true;
                end;

                if ServerTemplate then
                    ServerTemplate.Visible = false;
                end;

                local v484 = ServerName.Searchbox or ServerName;
                v484.Text = "";
                v484.TextEditable = true;
                v484.PlaceholderText = "Enter Server Name";
            end;

            u147 = false;
            u311 = false;

            return;
        end;

        local v485 = result and result.error or "Failed to destroy";
        instanceServer.Text = v485;
        instanceServer.TextColor3 = Color3.fromRGB(255, 85, 85);
        instanceServer.Active = true;
        DestroyServer.Active = true;
        RefreshServer.Active = true;
        u147 = false;
        u311 = false;

        if not (v485 == "You don\'t own a custom server") then
            task.wait(2);
            instanceServer.Text = "[APPLY CHANGES]";
            instanceServer.TextColor3 = Color3.fromRGB(255, 255, 255);

            return;
        end;

        u149.IsOwner = false;
        u149.IsRemoteOwner = false;
        LocalPlayer:SetAttribute("CustomServerData", HttpService:JSONEncode({
            ownsServer = false
        }));

        if u145 then
            task.cancel(u145);
            u145 = nil;
        end;

        task.wait(1.5);
        instanceServer.Visible = true;
        instanceServer.Active = true;
        instanceServer.Text = "[CREATE SERVER]";
        instanceServer.TextColor3 = Color3.fromRGB(255, 255, 255);
        DestroyServer.Visible = false;
        DestroyServer.Active = true;
        DestroyServer.Text = "[DELETE SERVER]";
        DestroyServer.BackgroundColor3 = Color3.fromRGB(255, 85, 85);
        RefreshServer.Visible = false;
        RefreshServer.Active = true;

        if Joinable then
            Joinable.Visible = true;
        end;

        keepGuiObjectHidden(Friends);

        if u124.applyButton then
            u124.applyButton.Visible = false;
        end;

        if u124.tagButton then
            u124.tagButton.Visible = true;
        end;

        if u124.passwordButton then
            u124.passwordButton.Visible = true;
        end;

        if u124.bannerButton then
            u124.bannerButton.Visible = true;
        end;

        if ServerName then
            ServerName.Visible = true;
        end;

        if ServerTemplate then
            ServerTemplate.Visible = false;
        end;

        local v486 = ServerName and (ServerName.Searchbox or ServerName);

        if v486 then
            v486.Text = "";
            v486.TextEditable = true;
            v486.PlaceholderText = "Enter Server Name";
        end;

        u149.Tag = "";
        u149.Banner = "";
        u124.PendingPasswordChange = nil;
        u124.LastApplied.Name = "";
        u124.LastApplied.ListServer = true;
        u124.LastApplied.FriendsAllowed = false;
        u124.LastApplied.Tag = "";
        u124.LastApplied.Banner = "";
        u124.LastApplied.HasPassword = false;

        if u124.tagHandle then
            u124.tagHandle.setValue("", false);
        end;

        if u124.bannerHandle then
            u124.bannerHandle.setValue("", false);
        end;

        if u124.pwHandle then
            u124.pwHandle.setValue("", false);
        end;

        u144 = false;
    end);
    SetupCategoryButton("serverlist", "Server List");
    SetupCategoryButton("customservers", "Custom Servers");
    SetupCategoryButton("realcustomserverlist", "Custom Serverlist");
    Searchbox2.FocusLost:Connect(function(p487) -- Line: 3387
        -- upvalues: Searchbox2 (copy), u154 (ref), u140 (ref), u138 (copy), u164 (ref)
        if p487 or Searchbox2.Text == "" then
            if u154 then
                return;
            end;

            u140 = 1;

            if u138 then
                u138.Text = "";
            end;

            u164(true);
        end;
    end);
    (function() -- Line: 3396
        -- upvalues: PageFrame (copy), ogclick (copy), u154 (ref), u140 (ref), u164 (ref)
        for i = 1, 9 do
            local u488 = PageFrame:FindFirstChild("Page" .. i);
            local v489;

            if u488 then
                u488.Activated:Connect(function() -- Line: 3400
                    -- upvalues: ogclick (ref), u154 (ref), u488 (copy), u140 (ref), u164 (ref)
                    if ogclick then
                        ogclick:Play();
                    end;

                    if u154 then
                        return;
                    end;

                    local v490 = tonumber(u488.Text);

                    if v490 then
                        u140 = v490;
                        u164(true);
                    end;
                end);
                v489 = i;
            else
                v489 = i;
            end;
        end;
    end)();

    if u138 then
        u138.FocusLost:Connect(function(p491) -- Line: 3414
            -- upvalues: u154 (ref), u138 (copy), u157 (ref), u140 (ref), u164 (ref)
            if p491 then
                if u154 then
                    return;
                end;

                local v492 = tonumber(u138.Text);
                local math_ceil_ret = math.ceil(u157 / 60);
                local v493 = math_ceil_ret < 1 and 1 or math_ceil_ret;

                if v492 then
                    local v494 = v492 < 1 and 1 or v492;

                    if v493 < v494 then
                        v494 = v493;
                    end;

                    u138.Text = tostring(v494);

                    if u140 ~= v494 then
                        u140 = v494;
                        u164(true);
                    end;
                else
                    u138.Text = "";
                end;
            end;
        end);
    end;

    (function() -- Line: 3438
        -- upvalues: Bg (copy), ogclick (copy), u158 (copy), LocalPlayer (copy), Ranked (copy), u183 (copy)
        local serveridbox = Bg.serveridbox.serveridbox;
        local JoinButton = Bg.JoinButton;
        JoinButton.Activated:Connect(function() -- Line: 3442
            -- upvalues: ogclick (ref), u158 (ref), LocalPlayer (ref), JoinButton (copy), serveridbox (copy), Ranked (ref), u183 (ref)
            if ogclick then
                ogclick:Play();
            end;

            local v495 = tick();
            local v496 = u158[LocalPlayer.UserId] or 0;

            if v495 - v496 < 2.5 then
                JoinButton.Text = "WAIT " .. math.ceil(2.5 - (v495 - v496)) .. "s";

                return;
            end;

            u158[LocalPlayer.UserId] = v495;
            local u497 = serveridbox.Text:upper():gsub("%s+", "");

            if u497 == "" or #u497 < 4 then
                JoinButton.Text = "ENTER CODE";
                task.wait(1.5);
                JoinButton.Text = "JOIN";

                return;
            end;

            JoinButton.Text = "SEARCHING...";
            JoinButton.Active = false;
            local CustomServerHandler = Ranked:WaitForChild("CustomServerHandler");
            local success, result = pcall(function() -- Line: 3467
                -- upvalues: CustomServerHandler (copy), u497 (copy)
                return CustomServerHandler:InvokeServer({
                    Action = "JoinByCode",
                    JoinCode = u497
                });
            end);

            if success and (result and result.ok) then
                JoinButton.Text = "JOINING...";

                return;
            end;

            if not result or result.error ~= "password-required" then
                JoinButton.Text = result and result.error or "NOT FOUND";
                task.wait(1.5);
                JoinButton.Text = "JOIN";
                JoinButton.Active = true;

                return;
            end;

            JoinButton.Text = "LOCKED";
            task.spawn(function() -- Line: 3481
                -- upvalues: u183 (ref), JoinButton (ref)
                while u183 and u183.callback ~= nil do
                    task.wait(0.1);
                end;

                if JoinButton.Text == "LOCKED" then
                    JoinButton.Text = "JOIN";
                    JoinButton.Active = true;
                end;
            end);

            if typeof(shared.serverlistPasswordPrompt) == "function" then
                shared.serverlistPasswordPrompt({
                    joinCode = u497
                }, function(u498) -- Line: 3489
                    -- upvalues: JoinButton (ref), CustomServerHandler (copy), u497 (copy)
                    if u498 == nil or u498 == "" then
                        if typeof(shared.serverlistJoinFeedback) == "function" then
                            pcall(shared.serverlistJoinFeedback, {
                                ok = false,
                                error = "empty-password"
                            });
                        end;

                        JoinButton.Text = "JOIN";
                        JoinButton.Active = true;

                        return;
                    end;

                    local success2, result2 = pcall(function() -- Line: 3498
                        -- upvalues: CustomServerHandler (ref), u497 (ref), u498 (copy)
                        return CustomServerHandler:InvokeServer({
                            Action = "JoinByCode",
                            JoinCode = u497,
                            Password = u498
                        });
                    end);
                    local v499;

                    if success2 then
                        if result2 then
                            v499 = result2.ok == true;
                        else
                            v499 = result2;
                        end;
                    else
                        v499 = success2;
                    end;

                    if typeof(shared.serverlistJoinFeedback) == "function" then
                        pcall(shared.serverlistJoinFeedback, {
                            ok = v499,
                            error = result2 and result2.error or (success2 and "" or "request-failed")
                        });
                    end;

                    if v499 then
                        JoinButton.Text = "JOINING...";

                        return;
                    end;

                    JoinButton.Text = "LOCKED";
                end);

                return;
            end;

            JoinButton.Text = "PASSWORD REQUIRED";
            task.wait(1.5);
            JoinButton.Text = "JOIN";
            JoinButton.Active = true;
        end);
    end)();
    Refresh.MouseButton1Click:Connect(function() -- Line: 3538
        -- upvalues: ogclick (copy), u154 (ref), u164 (ref)
        if ogclick then
            ogclick:Play();
        end;

        if u154 then
            return;
        end;

        u164(true);
    end);
    FilterButton.MouseButton1Click:Connect(function() -- Line: 3544
        -- upvalues: ogclick (copy), FilterFrame (copy)
        if ogclick then
            ogclick:Play();
        end;

        FilterFrame.Visible = not FilterFrame.Visible;
    end);
    MainScroller.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    MainScroller.CanvasSize = UDim2.new(0, 0, 0, 0);
    FilterFrame.Visible = false;
    Serverlist:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 3553
        -- upvalues: Serverlist (copy), u154 (ref), u10 (ref), u164 (ref)
        if not Serverlist.Visible then
            return;
        end;

        if u154 then
            return;
        end;

        if u10 == 0 or tick() - u10 >= 30 then
            u164(true);
        end;
    end);

    if Serverlist.Visible then
        u164(true);
    end;

    task.spawn(function() -- Line: 3564
        -- upvalues: RefreshLocalRegion (copy), LocalPlayer (copy), u11 (ref)
        local v500 = tick();

        repeat
            task.wait(0.15);
        until workspace:GetAttribute("ServerRegion") or tick() - v500 >= 4;

        RefreshLocalRegion();
        task.wait(1.5);
        local v501 = 0;

        for i = 1, 5 do
            v501 = v501 + LocalPlayer:GetNetworkPing();
            task.wait(0.1);
            local _ = i;
        end;

        u11 = math.floor(v501 / 5 * 1000);

        if u11 < 0 then
            u11 = 0;
        end;
    end);
    workspace:GetAttributeChangedSignal("ServerRegion"):Connect(function() -- Line: 3581
        -- upvalues: RefreshLocalRegion (copy)
        RefreshLocalRegion();
    end);
    LocalPlayer:GetAttributeChangedSignal("ServerRegion"):Connect(function() -- Line: 3585
        -- upvalues: RefreshLocalRegion (copy)
        RefreshLocalRegion();
    end);

    local function u502() -- Line: 3589
        -- upvalues: u154 (ref), u140 (ref), u138 (copy), u155 (ref), u164 (ref)
        if u154 then
            return;
        end;

        u140 = 1;

        if u138 then
            u138.Text = "";
        end;

        u155 = u155 + 1;
        u164(true);
    end;

    (function() -- Line: 3597
        -- upvalues: countryscroller (copy), FilterFrame (copy), sortby (copy), u35 (copy), u121 (ref), ogclick (copy), u502 (ref)
        local v503 = { "Load", "load", "LOAD", "loadButton", "loadbutton", "LoadButton" };

        for _, v in ipairs({
            countryscroller,
            FilterFrame,
            sortby,
            u35.countriesBtn
        }) do
            if v then
                local v504 = v;

                for _, v3 in ipairs(v503) do
                    local v505 = v504:FindFirstChild(v3, true);

                    if v505 then
                        u121 = v505;
                        break;
                    end;
                end;
            end;

            if u121 then
                break;
            end;
        end;

        if not u121 then
            return;
        end;

        if u121:IsA("GuiButton") then
            u121.Activated:Connect(function() -- Line: 3613
                -- upvalues: ogclick (ref), u502 (ref)
                if ogclick then
                    ogclick:Play();
                end;

                u502();
            end);

            return;
        end;

        u121.InputBegan:Connect(function(p506) -- Line: 3618
            -- upvalues: ogclick (ref), u502 (ref)
            if p506.UserInputType == Enum.UserInputType.MouseButton1 or p506.UserInputType == Enum.UserInputType.Touch then
                if ogclick then
                    ogclick:Play();
                end;

                u502();
            end;
        end);
    end)();
    task.spawn(function() -- Line: 3629
        -- upvalues: u158 (copy)
        while true do
            task.wait(60);
            local v507 = tick();

            for i, v in pairs(u158) do
                if v507 - v > 5 then
                    u158[i] = nil;
                end;
            end;
        end;
    end);

    return {
        onrep = onrep
    };
end;