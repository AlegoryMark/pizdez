-- ModuleScript: Icon
-- Path: ReplicatedStorage/Icon

-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local ContentProvider = game:GetService("ContentProvider");
local StarterGui = game:GetService("StarterGui");
local Players = game:GetService("Players");
require(script.Types);
local l_script = script;
local Reference = require(l_script.Reference);
local Object = Reference.getObject();
local v1;

if Object then
    v1 = Object.Value;
else
    v1 = Object;
end;

if v1 and v1 ~= l_script then
    return require(v1);
end;

if not Object then
    Reference.addToReplicatedStorage();
end;

local GoodSignal = require(l_script.Packages.GoodSignal);
local Janitor = require(l_script.Packages.Janitor);
local Utility = require(l_script.Utility);
local Themes = require(l_script.Features.Themes);
local Gamepad = require(l_script.Features.Gamepad);
local Overflow = require(l_script.Features.Overflow);
local u2 = {};
u2.__index = u2;
local LocalPlayer = Players.LocalPlayer;
local Themes2 = l_script.Features.Themes;
local u3 = {};
local u4 = GoodSignal.new();
local Elements = l_script.Elements;
local u5 = 0;
local u6 = {
    mobile = Enum.PreferredInput.Touch,
    desktop = Enum.PreferredInput.KeyboardAndMouse,
    console = Enum.PreferredInput.Gamepad
};
UserInputService.InputBegan:Connect(function(p7, p8) -- Line: 94
    -- upvalues: u3 (copy)
    if p8 then
        return;
    end;

    local KeyCode = p7.KeyCode;

    for _, v in pairs(u3) do
        if not v.locked and (v.bindedToggleKeys[KeyCode] and v._handleGameInput) then
            v._handleGameInput(nil, nil);
        end;
    end;
end);
UserInputService.TouchEnded:Connect(function() -- Line: 105
    -- upvalues: u3 (copy)
    for _, v in pairs(u3) do
        if v._viewingEnded then
            v._viewingEnded();
        end;
    end;
end);
u2.baseDisplayOrderChanged = GoodSignal.new();
u2.baseDisplayOrder = 2147483646;
u2.baseTheme = require(Themes2.Default);
u2.isOldTopbar = false;
u2.iconsDictionary = u3;
u2.insetHeightChanged = GoodSignal.new();
u2.container = require(Elements.Container)(u2);
u2.topbarEnabled = true;
u2.iconAdded = GoodSignal.new();
u2.iconRemoved = GoodSignal.new();
u2.iconChanged = GoodSignal.new();

function u2.getIcons() -- Line: 131
    -- upvalues: u2 (copy)
    return u2.iconsDictionary;
end;

function u2.getIconByUID(p9) -- Line: 135
    -- upvalues: u2 (copy)
    return u2.iconsDictionary[p9] or nil;
end;

function u2.getIcon(p10) -- Line: 143
    -- upvalues: u2 (copy), u3 (copy)
    local IconByUID = u2.getIconByUID(p10);

    if IconByUID then
        return IconByUID;
    end;

    for _, v in pairs(u3) do
        if v.name == p10 then
            return v;
        end;
    end;

    return nil;
end;

function u2.setTopbarEnabled(p11, p12) -- Line: 156
    -- upvalues: u2 (copy)
    if typeof(p11) ~= "boolean" then
        p11 = u2.topbarEnabled;
    end;

    if not p12 then
        u2.topbarEnabled = p11;
    end;

    for _, v in pairs(u2.container) do
        v.Enabled = p11;
    end;
end;

function u2.modifyBaseTheme(p13) -- Line: 168
    -- upvalues: Themes (copy), u2 (copy), u3 (copy)
    local Modifications = Themes.getModifications(p13);

    for _, v in pairs(Modifications) do
        local v14 = v;

        for _, v2 in pairs(u2.baseTheme) do
            Themes.merge(v2, v14);
        end;
    end;

    for _, v in pairs(u3) do
        v:setTheme(u2.baseTheme);
    end;
end;

function u2.setDisplayOrder(p15) -- Line: 180
    -- upvalues: u2 (copy)
    u2.baseDisplayOrder = p15;
    u2.baseDisplayOrderChanged:Fire(p15);
end;

task.defer(Gamepad.start, u2);
task.defer(Overflow.start, u2);
task.defer(function() -- Line: 190
    -- upvalues: LocalPlayer (copy), u2 (copy), l_script (copy)
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");

    for _, v in pairs(u2.container) do
        v.Parent = PlayerGui;
    end;

    require(l_script.Attribute);
end);

function u2.new(p16) -- Line: 201
    -- upvalues: u2 (copy), Janitor (copy), Utility (copy), u3 (copy), GoodSignal (copy), l_script (copy), Elements (copy), u5 (ref), UserInputService (copy), u6 (copy), u4 (copy), StarterGui (copy)
    local u17 = {};
    setmetatable(u17, u2);
    local v18 = Janitor.new();
    u17.janitor = v18;
    u17.themesJanitor = v18:add(Janitor.new());
    u17.singleClickJanitor = v18:add(Janitor.new());
    u17.captionJanitor = v18:add(Janitor.new());
    u17.joinJanitor = v18:add(Janitor.new());
    u17.menuJanitor = v18:add(Janitor.new());
    u17.dropdownJanitor = v18:add(Janitor.new());
    local u19 = Utility.generateUID();
    u3[u19] = u17;
    v18:add(function() -- Line: 218
        -- upvalues: u3 (ref), u19 (copy)
        u3[u19] = nil;
    end);
    u17.selected = v18:add(GoodSignal.new());
    u17.deselected = v18:add(GoodSignal.new());
    u17.toggled = v18:add(GoodSignal.new());
    u17.viewingStarted = v18:add(GoodSignal.new());
    u17.viewingEnded = v18:add(GoodSignal.new());
    u17.stateChanged = v18:add(GoodSignal.new());
    u17.notified = v18:add(GoodSignal.new());
    u17.noticeStarted = v18:add(GoodSignal.new());
    u17.noticeChanged = v18:add(GoodSignal.new());
    u17.endNotices = v18:add(GoodSignal.new());
    u17.toggleKeyAdded = v18:add(GoodSignal.new());
    u17.fakeToggleKeyChanged = v18:add(GoodSignal.new());
    u17.alignmentChanged = v18:add(GoodSignal.new());
    u17.updateSize = v18:add(GoodSignal.new());
    u17.resizingComplete = v18:add(GoodSignal.new());
    u17.joinedParent = v18:add(GoodSignal.new());
    u17.menuSet = v18:add(GoodSignal.new());
    u17.dropdownSet = v18:add(GoodSignal.new());
    u17.updateMenu = v18:add(GoodSignal.new());
    u17.startMenuUpdate = v18:add(GoodSignal.new());
    u17.childThemeModified = v18:add(GoodSignal.new());
    u17.indicatorSet = v18:add(GoodSignal.new());
    u17.dropdownChildAdded = v18:add(GoodSignal.new());
    u17.menuChildAdded = v18:add(GoodSignal.new());
    u17.iconModule = l_script;
    u17.UID = u19;
    u17.isEnabled = true;
    u17.enabled = u17.isEnabled;
    u17.isSelected = false;
    u17.isViewing = false;
    u17.joinedFrame = false;
    local v20;

    if p16 then
        v20 = p16.UID or false;
    else
        v20 = false;
    end;

    u17.parentIconUID = v20;
    u17.deselectWhenOtherIconSelected = true;
    u17.totalNotices = 0;
    u17.activeState = "Deselected";
    u17.alignment = "";
    u17.originalAlignment = "";
    u17.appliedTheme = {};
    u17.appearance = {};
    u17.cachedInstances = {};
    u17.cachedNamesToInstances = {};
    u17.cachedCollectives = {};
    u17.bindedToggleKeys = {};
    u17.customBehaviours = {};
    u17.toggleItems = {};
    u17.bindedEvents = {};
    u17.notices = {};
    u17.menuIcons = {};
    u17.dropdownIcons = {};
    u17.childIconsDict = {};
    u17.creationTime = os.clock();
    u17.widget = v18:add(require(Elements.Widget)(u17, u2));

    if not p16 then
        u17:setAlignment();
    end;

    u5 = u5 + 1;
    local v21 = u5 * 0.01 + 1;
    u17:setOrder(v21, "deselected");
    u17:setOrder(v21, "selected");
    u17:setTheme(u2.baseTheme);
    local Instance = u17:getInstance("ClickRegion");
    local u22 = false;
    local u23 = 0;

    local function handleToggle(p24) -- Line: 300
        -- upvalues: u17 (copy), u23 (ref)
        if u17.locked or (not u17.isEnabled or u17.isDestroyed) then
            return;
        end;

        local v25 = tick();

        if v25 - u23 < 0.1 then
            return;
        end;

        u23 = v25;
        u17._lastInputToggleTime = os.clock();

        if u17.isSelected then
            u17:deselect(p24 or "User", u17);

            return;
        end;

        u17:select(p24 or "User", u17);
    end;

    function u17._handleGameInput(p26, p27) -- Line: 320
        -- upvalues: handleToggle (copy)
        handleToggle(p27);
    end;

    Instance.MouseButton2Click:Connect(function() -- Line: 321
        -- upvalues: handleToggle (copy)
        handleToggle("RightClick");
    end);
    Instance.MouseButton1Click:Connect(function() -- Line: 325
        -- upvalues: u22 (ref), handleToggle (copy)
        u22 = true;
        handleToggle();
    end);
    Instance.TouchTap:Connect(function() -- Line: 330
        -- upvalues: u22 (ref), handleToggle (copy)
        if not u22 then
            handleToggle();
        end;
    end);

    local function viewingEnded() -- Line: 358
        -- upvalues: u17 (copy)
        if u17.locked then
            return;
        end;

        u17.isViewing = false;
        u17.viewingEnded:Fire(true);
        u17:setState(nil, "User", u17);
    end;

    u17._viewingEnded = viewingEnded;
    u17.joinedParent:Connect(function() -- Line: 367
        -- upvalues: u17 (copy)
        if u17.isViewing then
            if u17.locked then
                return;
            end;

            u17.isViewing = false;
            u17.viewingEnded:Fire(true);
            u17:setState(nil, "User", u17);
        end;
    end);
    Instance.MouseEnter:Connect(function() -- Line: 372
        -- upvalues: UserInputService (ref), u6 (ref), u17 (copy)
        local v28 = UserInputService.PreferredInput ~= u6.desktop;

        if u17.locked then
            return;
        end;

        u17.isViewing = true;
        u17.viewingStarted:Fire(true);

        if not v28 then
            u17:setState("Viewing", "User", u17);
        end;
    end);
    local u29 = 0;
    Instance.MouseLeave:Connect(viewingEnded);
    Instance.SelectionGained:Connect(function(p30) -- Line: 348, Name: viewingStarted
        -- upvalues: u17 (copy)
        if u17.locked then
            return;
        end;

        u17.isViewing = true;
        u17.viewingStarted:Fire(true);

        if not p30 then
            u17:setState("Viewing", "User", u17);
        end;
    end);
    Instance.SelectionLost:Connect(viewingEnded);
    Instance.MouseButton1Down:Connect(function() -- Line: 380
        -- upvalues: u17 (copy), UserInputService (ref), u6 (ref), u29 (ref)
        if not u17.locked and UserInputService.PreferredInput == u6.mobile then
            u29 = u29 + 1;
            local u31 = u29;
            task.delay(0.2, function() -- Line: 384
                -- upvalues: u31 (copy), u29 (ref), u17 (ref)
                if u31 == u29 then
                    if u17.locked then
                        return;
                    end;

                    u17.isViewing = true;
                    u17.viewingStarted:Fire(true);
                    u17:setState("Viewing", "User", u17);
                end;
            end);
        end;
    end);
    Instance.MouseButton1Up:Connect(function() -- Line: 391
        -- upvalues: u29 (ref)
        u29 = u29 + 1;
    end);
    u17.viewingStarted:Connect(function() -- Line: 396
        -- upvalues: u17 (copy)
        if u17.overlayDisabled then
            return;
        end;

        local v32 = u17._overlay or u17._makeOverlay and u17._makeOverlay();

        if v32 then
            v32.Visible = true;
        end;
    end);
    u17.viewingEnded:Connect(function() -- Line: 405
        -- upvalues: u17 (copy)
        local _overlay = u17._overlay;

        if _overlay then
            _overlay.Visible = false;
        end;
    end);
    v18:add(u4:Connect(function(p33) -- Line: 413
        -- upvalues: u17 (copy)
        if p33 ~= u17 and (u17.deselectWhenOtherIconSelected and p33.deselectWhenOtherIconSelected) then
            u17:deselect("AutoDeselect", p33);
        end;
    end));
    local debug_info_ret = debug.info(2, "s");
    local string_split_ret = string.split(debug_info_ret, ".");
    local l_game = game;
    local v34 = nil;

    for _, v in pairs(string_split_ret) do
        l_game = l_game:FindFirstChild(v);

        if not l_game then
            break;
        end;

        if l_game:IsA("ScreenGui") then
            v34 = l_game;
        end;
    end;

    if l_game and (v34 and v34.ResetOnSpawn == true) then
        u17.originsScreenGui = v34;
        Utility.localPlayerRespawned(function() -- Line: 439
            -- upvalues: u17 (copy)
            u17:destroy();
        end);
    end;

    u17.toggled:Connect(function(p35) -- Line: 445
        -- upvalues: u17 (copy), u2 (ref)
        u17.noticeChanged:Fire(u17.totalNotices);

        for i, _ in pairs(u17.childIconsDict) do
            local IconByUID = u2.getIconByUID(i);
            IconByUID.noticeChanged:Fire(IconByUID.totalNotices);

            if not p35 and IconByUID.isSelected then
                for _, _ in pairs(IconByUID.childIconsDict) do
                    IconByUID:deselect("HideParentFeature", u17);
                end;
            end;
        end;
    end);
    u17.selected:Connect(function() -- Line: 468
        -- upvalues: u17 (copy), u2 (ref), StarterGui (ref)
        if #u17.dropdownIcons > 0 then
            if not (u2._gameControllerChat or (not StarterGui:GetCore("ChatActive") or u17.alignment == "Right")) then
                u17.chatWasPreviouslyActive = true;
                StarterGui:SetCore("ChatActive", false);
            end;

            if StarterGui:GetCoreGuiEnabled("PlayerList") and u17.alignment ~= "Left" then
                u17.playerlistWasPreviouslyActive = true;
                StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false);
            end;
        end;
    end);
    u17.deselected:Connect(function() -- Line: 481
        -- upvalues: u17 (copy), u2 (ref), StarterGui (ref)
        if u17.chatWasPreviouslyActive then
            u17.chatWasPreviouslyActive = nil;

            if u2._gameControllerChat then
                u2._gameControllerChat.active = true;
            else
                StarterGui:SetCore("ChatActive", true);
            end;
        end;

        if u17.playerlistWasPreviouslyActive then
            u17.playerlistWasPreviouslyActive = nil;
            StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true);
        end;
    end);
    task.delay(0.1, function() -- Line: 500
        -- upvalues: u17 (copy)
        if u17.activeState == "Deselected" then
            u17.stateChanged:Fire("Deselected");
            u17:refresh();
        end;
    end);
    u2.iconAdded:Fire(u17);

    return u17;
end;

function u2.setName(p36, p37) -- Line: 516
    p36.widget.Name = p37;
    p36.name = p37;

    return p36;
end;

function u2.setState(p38, p39, p40, p41) -- Line: 522
    -- upvalues: Utility (copy), u4 (copy)
    local v42 = Utility.formatStateName(p39 or (p38.isSelected and "Selected" or "Deselected"));

    if p38.activeState == v42 then
        return;
    end;

    local isSelected = p38.isSelected;
    p38.activeState = v42;

    if v42 == "Deselected" then
        p38.isSelected = false;

        if isSelected then
            p38.toggled:Fire(false, p40, p41);
            p38.deselected:Fire(p40, p41);
        end;

        p38:_setToggleItemsVisible(false, p40, p41);
    elseif v42 == "Selected" then
        p38.isSelected = true;

        if not isSelected then
            p38.toggled:Fire(true, p40, p41);
            p38.selected:Fire(p40, p41);
            u4:Fire(p38, p40, p41);
        end;

        p38:_setToggleItemsVisible(true, p40, p41);
    end;

    p38.stateChanged:Fire(v42, p40, p41);
end;

function u2.getInstance(u43, u44) -- Line: 555
    -- upvalues: Themes (copy)
    local v45 = u43.cachedNamesToInstances[u44];

    if v45 then
        return v45;
    end;

    local function cacheInstance(u46, u47) -- Line: 563
        -- upvalues: u43 (copy)
        if not u43.cachedInstances[u47] then
            local Attribute = u47:GetAttribute("Collective");

            if Attribute then
                Attribute = u43.cachedCollectives[Attribute];
            end;

            if Attribute then
                table.insert(Attribute, u47);
            end;

            u43.cachedNamesToInstances[u46] = u47;
            u43.cachedInstances[u47] = true;
            u47.Destroying:Once(function() -- Line: 573
                -- upvalues: u43 (ref), u46 (copy), u47 (copy)
                u43.cachedNamesToInstances[u46] = nil;
                u43.cachedInstances[u47] = nil;
            end);
        end;
    end;

    local widget = u43.widget;
    cacheInstance("Widget", widget);

    if u44 == "Widget" then
        return widget;
    end;

    local u48 = nil;

    local function scanChildren(p49) -- Line: 586
        -- upvalues: u43 (copy), Themes (ref), scanChildren (copy), cacheInstance (copy), u44 (copy), u48 (ref)
        for _, child in pairs(p49:GetChildren()) do
            local Attribute = child:GetAttribute("WidgetUID");

            if not Attribute or Attribute == u43.UID then
                local v50 = Themes.getRealInstance(child) or child;
                scanChildren(v50);

                if v50:IsA("GuiBase") or (v50:IsA("UIBase") or v50:IsA("ValueBase")) then
                    local Name = v50.Name;
                    cacheInstance(Name, v50);

                    if Name == u44 then
                        u48 = v50;
                    end;
                end;
            end;
        end;
    end;

    scanChildren(widget);

    return u48;
end;

function u2.getCollective(p51, p52) -- Line: 615
    local v53 = p51.cachedCollectives[p52];

    if v53 then
        return v53;
    end;

    local v54 = {};

    for i, _ in pairs(p51.cachedInstances) do
        if i:GetAttribute("Collective") == p52 then
            table.insert(v54, i);
        end;
    end;

    p51.cachedCollectives[p52] = v54;

    return v54;
end;

function u2.getInstanceOrCollective(p55, p56) -- Line: 636
    local v57 = {};
    local Instance = p55:getInstance(p56);

    if Instance then
        table.insert(v57, Instance);
    end;

    if #v57 == 0 then
        v57 = p55:getCollective(p56);
    end;

    return v57;
end;

function u2.getStateGroup(p58, p59) -- Line: 650
    local v60 = p59 or p58.activeState;
    local v61 = p58.appearance[v60];

    if not v61 then
        v61 = {};
        p58.appearance[v60] = v61;
    end;

    return v61;
end;

function u2.refreshAppearance(p62, p63, p64) -- Line: 660
    -- upvalues: Themes (copy)
    Themes.refresh(p62, p63, p64);

    return p62;
end;

function u2.refresh(p65) -- Line: 665
    p65:refreshAppearance(p65.widget);
    p65.updateSize:Fire();

    return p65;
end;

function u2.updateParent(p66) -- Line: 671
    -- upvalues: u2 (copy)
    local IconByUID = u2.getIconByUID(p66.parentIconUID);

    if IconByUID then
        IconByUID.updateSize:Fire();
    end;
end;

function u2.setBehaviour(p67, p68, p69, p70, p71) -- Line: 678
    p67.customBehaviours[p68 .. "-" .. p69] = p70;

    if p71 then
        local InstanceOrCollective = p67:getInstanceOrCollective(p68);

        for _, v in pairs(InstanceOrCollective) do
            p67:refreshAppearance(v, p69);
        end;
    end;
end;

function u2.modifyTheme(p72, p73, p74) -- Line: 691
    -- upvalues: Themes (copy)
    return p72, Themes.modify(p72, p73, p74);
end;

function u2.modifyChildTheme(p75, p76, p77) -- Line: 696
    -- upvalues: u2 (copy)
    p75.childModifications = p76;
    p75.childModificationsUID = p77;

    for i, _ in pairs(p75.childIconsDict) do
        u2.getIconByUID(i):modifyTheme(p76, p77);
    end;

    p75.childThemeModified:Fire();

    return p75;
end;

function u2.removeModification(p78, p79) -- Line: 709
    -- upvalues: Themes (copy)
    Themes.remove(p78, p79);

    return p78;
end;

function u2.removeModificationWith(p80, p81, p82, p83) -- Line: 714
    -- upvalues: Themes (copy)
    Themes.removeWith(p80, p81, p82, p83);

    return p80;
end;

function u2.setTheme(p84, p85) -- Line: 719
    -- upvalues: Themes (copy)
    Themes.set(p84, p85);

    return p84;
end;

function u2.setEnabled(p86, p87) -- Line: 724
    p86.isEnabled = p87;
    p86.enabled = p86.isEnabled;
    p86.widget.Visible = p87;
    p86:updateParent();

    return p86;
end;

function u2.select(p88, p89, p90) -- Line: 732
    p88:setState("Selected", p89, p90);

    return p88;
end;

function u2.deselect(p91, p92, p93) -- Line: 737
    p91:setState("Deselected", p92, p93);

    return p91;
end;

function u2.notify(p94, p95, p96) -- Line: 742
    -- upvalues: Elements (copy), u2 (copy)
    if not p94.notice then
        p94.notice = require(Elements.Notice)(p94, u2);
    end;

    p94.noticeStarted:Fire(p95, p96);

    return p94;
end;

function u2.clearNotices(p97) -- Line: 756
    p97.endNotices:Fire();

    return p97;
end;

function u2.disableOverlay(p98, p99) -- Line: 761
    p98.overlayDisabled = p99;

    return p98;
end;

u2.disableStateOverlay = u2.disableOverlay;

function u2.setImage(p100, u101, p102) -- Line: 767
    -- upvalues: ContentProvider (copy)
    p100:modifyTheme({
        "IconImage",
        "Image",
        u101,
        p102
    });
    task.spawn(function() -- Line: 771
        -- upvalues: u101 (copy), ContentProvider (ref)
        local v103;

        if tonumber(u101) then
            v103 = `rbxassetid://{u101}`;
        else
            v103 = u101;
        end;

        if ContentProvider:GetAssetFetchStatus(v103) ~= Enum.AssetFetchStatus.Success then
            pcall(ContentProvider.PreloadAsync, ContentProvider, { v103 });
        end;
    end);

    return p100;
end;

function u2.setLabel(p104, p105, p106) -- Line: 783
    p104:modifyTheme({
        "IconLabel",
        "Text",
        p105 or "",
        p106
    });

    return p104;
end;

function u2.setOrder(p107, p108, p109) -- Line: 788
    local v110 = p108 * 100;
    p107:modifyTheme({
        "IconSpot",
        "LayoutOrder",
        v110,
        p109
    });
    p107:modifyTheme({
        "Widget",
        "LayoutOrder",
        v110,
        p109
    });

    return p107;
end;

function u2.setCornerRadius(p111, p112, p113) -- Line: 797
    p111:modifyTheme({
        "IconCorners",
        "CornerRadius",
        p112,
        p113
    });

    return p111;
end;

function u2.align(p114, p115, p116) -- Line: 802
    -- upvalues: u2 (copy)
    local v117 = tostring(p115):lower();
    local v118 = (v117 == "mid" or v117 == "centre") and "center" or v117;
    local v119 = v118 ~= "left" and (v118 ~= "center" and v118 ~= "right") and "left" or v118;
    local v120 = v119 == "center" and u2.container.TopbarCentered or u2.container.TopbarStandard;
    local Holders = v120.Holders;
    local v121 = string.upper((string.sub(v119, 1, 1))) .. string.sub(v119, 2);

    if not p116 then
        p114.originalAlignment = v121;
    end;

    local joinedFrame = p114.joinedFrame;
    local v122 = Holders[v121];
    p114.screenGui = v120;
    p114.alignmentHolder = v122;

    if not p114.isDestroyed then
        p114.widget.Parent = joinedFrame or v122;
    end;

    p114.alignment = v121;
    p114.alignmentChanged:Fire(v121);
    u2.iconChanged:Fire(p114);

    return p114;
end;

u2.setAlignment = u2.align;

function u2.setLeft(p123) -- Line: 831
    p123:setAlignment("Left");

    return p123;
end;

function u2.setMid(p124) -- Line: 836
    p124:setAlignment("Center");

    return p124;
end;

function u2.setRight(p125) -- Line: 841
    p125:setAlignment("Right");

    return p125;
end;

function u2.setWidth(p126, p127, p128) -- Line: 846
    p126:modifyTheme({
        "Widget",
        "DesiredWidth",
        p127,
        p128
    });

    return p126;
end;

function u2.setImageScale(p129, p130, p131) -- Line: 854
    p129:modifyTheme({
        "IconImageScale",
        "Value",
        p130,
        p131
    });

    return p129;
end;

function u2.setImageRatio(p132, p133, p134) -- Line: 859
    p132:modifyTheme({
        "IconImageRatio",
        "AspectRatio",
        p133,
        p134
    });

    return p132;
end;

function u2.setTextSize(p135, p136, p137) -- Line: 864
    p135:modifyTheme({
        "IconLabel",
        "TextSize",
        p136,
        p137
    });

    return p135;
end;

function u2.setTextFont(p138, p139, p140, p141, p142) -- Line: 869
    local v143 = p140 or Enum.FontWeight.Regular;
    local v144 = p141 or Enum.FontStyle.Normal;
    local v145 = nil;
    local v146 = typeof(p139);

    if v146 == "number" then
        v145 = Font.fromId(p139, v143, v144);
    elseif v146 == "EnumItem" then
        v145 = Font.fromEnum(p139);
    elseif v146 == "string" and not p139:match("rbxasset") then
        v145 = Font.fromName(p139, v143, v144);
    end;

    p138:modifyTheme({
        "IconLabel",
        "FontFace",
        v145 or Font.new(p139, v143, v144),
        p142
    });

    return p138;
end;

function u2.setTextColor(p147, p148, p149) -- Line: 890
    if p148 == nil or (p148 == "" or (type(p148) ~= "userdata" or typeof(p148) ~= "Color3")) then
        if p148 ~= nil and p148 ~= "" then
            warn("setTextColor item must be a Color3 value! Changed the color to white.");
        end;

        p148 = Color3.fromRGB(255, 255, 255);
    end;

    p147:modifyTheme({
        "IconLabel",
        "TextColor3",
        p148,
        p149
    });

    return p147;
end;

function u2.bindToggleItem(p150, p151) -- Line: 902
    if not (p151:IsA("GuiObject") or p151:IsA("LayerCollector")) then
        error("Toggle item must be a GuiObject or LayerCollector!");
    end;

    p150.toggleItems[p151] = true;
    p150:_updateSelectionInstances();

    return p150;
end;

function u2.unbindToggleItem(p152, p153) -- Line: 911
    p152.toggleItems[p153] = nil;
    p152:_updateSelectionInstances();

    return p152;
end;

function u2._updateSelectionInstances(p154) -- Line: 917
    for i, _ in pairs(p154.toggleItems) do
        local v155 = {};

        for _, descendant in pairs(i:GetDescendants()) do
            if (descendant:IsA("TextButton") or descendant:IsA("ImageButton")) and descendant.Active then
                table.insert(v155, descendant);
            end;
        end;

        p154.toggleItems[i] = v155;
    end;
end;

function u2._setToggleItemsVisible(p156, p157, p158, p159) -- Line: 931
    for i, _ in pairs(p156.toggleItems) do
        if not (p159 and (p159 ~= p156 and p159.toggleItems[i] ~= nil)) then
            i[i:IsA("LayerCollector") and "Enabled" or "Visible"] = p157;
        end;
    end;
end;

function u2.bindEvent(u160, p161, u162) -- Line: 943
    local v163 = u160[p161];
    local v164;

    if v163 then
        if typeof(v163) == "table" then
            v164 = v163.Connect;
        else
            v164 = false;
        end;
    else
        v164 = v163;
    end;

    assert(v164, "argument[1] must be a valid topbarplus icon event name!");
    local v165 = typeof(u162) == "function";
    assert(v165, "argument[2] must be a function!");
    u160.bindedEvents[p161] = v163:Connect(function(...) -- Line: 947
        -- upvalues: u162 (copy), u160 (copy)
        u162(u160, ...);
    end);

    return u160;
end;

function u2.unbindEvent(p166, p167) -- Line: 953
    local v168 = p166.bindedEvents[p167];

    if v168 then
        v168:Disconnect();
        p166.bindedEvents[p167] = nil;
    end;

    return p166;
end;

function u2.bindToggleKey(p169, p170) -- Line: 962
    local v171 = typeof(p170) == "EnumItem";
    assert(v171, "argument[1] must be a KeyCode EnumItem!");
    p169.bindedToggleKeys[p170] = true;
    p169.toggleKeyAdded:Fire(p170);
    p169:setCaption("_hotkey_");

    return p169;
end;

function u2.unbindToggleKey(p172, p173) -- Line: 970
    local v174 = typeof(p173) == "EnumItem";
    assert(v174, "argument[1] must be a KeyCode EnumItem!");
    p172.bindedToggleKeys[p173] = nil;

    return p172;
end;

function u2.call(u175, u176, ...) -- Line: 976
    local table_pack_ret = table.pack(...);
    task.spawn(function() -- Line: 978
        -- upvalues: u176 (copy), u175 (copy), table_pack_ret (copy)
        u176(u175, table.unpack(table_pack_ret));
    end);

    return u175;
end;

function u2.addToJanitor(p177, p178, p179, p180) -- Line: 984
    p177.janitor:add(p178, p179, p180);

    return p177;
end;

function u2.lock(p181) -- Line: 989
    p181:getInstance("ClickRegion").Visible = false;
    p181.locked = true;

    return p181;
end;

function u2.unlock(p182) -- Line: 997
    p182:getInstance("ClickRegion").Visible = true;
    p182.locked = false;

    return p182;
end;

function u2.debounce(p183, p184) -- Line: 1004
    p183:lock();
    task.wait(p184);
    p183:unlock();

    return p183;
end;

function u2.autoDeselect(p185, p186) -- Line: 1011
    p185.deselectWhenOtherIconSelected = p186 == nil and true or p186;

    return p185;
end;

function u2.oneClick(u187, p188) -- Line: 1021
    local singleClickJanitor = u187.singleClickJanitor;
    singleClickJanitor:clean();

    if p188 or p188 == nil then
        singleClickJanitor:add(u187.selected:Connect(function() -- Line: 1027
            -- upvalues: u187 (copy)
            u187:deselect("OneClick", u187);
        end));
    end;

    u187.oneClickEnabled = true;

    return u187;
end;

function u2.setCaption(p189, p190) -- Line: 1035
    -- upvalues: Elements (copy)
    if p190 == "_hotkey_" and p189.captionText then
        return p189;
    end;

    local captionJanitor = p189.captionJanitor;
    p189.captionJanitor:clean();

    if not p190 or p190 == "" then
        p189.caption = nil;
        p189.captionText = nil;

        return p189;
    end;

    local v191 = captionJanitor:add(require(Elements.Caption)(p189));
    v191:SetAttribute("CaptionText", p190);
    p189.caption = v191;
    p189.captionText = p190;

    return p189;
end;

function u2.setCaptionHint(p192, p193) -- Line: 1053
    local v194 = typeof(p193) == "EnumItem";
    assert(v194, "argument[1] must be a KeyCode EnumItem!");
    p192.fakeToggleKey = p193;
    p192.fakeToggleKeyChanged:Fire(p193);
    p192:setCaption("_hotkey_");

    return p192;
end;

function u2.leave(p195) -- Line: 1061
    p195.joinJanitor:clean();

    return p195;
end;

function u2.joinMenu(p196, p197) -- Line: 1067
    -- upvalues: Utility (copy)
    Utility.joinFeature(p196, p197, p197.menuIcons, p197:getInstance("Menu"));
    p197.menuChildAdded:Fire(p196);

    return p196;
end;

function u2.setMenu(p198, p199) -- Line: 1073
    p198.menuSet:Fire(p199);

    return p198;
end;

function u2.setFixedMenu(p200, p201) -- Line: 1078
    p200:freezeMenu(p201);
    p200:setMenu(p201);
end;

u2.setFrozenMenu = u2.setFixedMenu;

function u2.freezeMenu(u202) -- Line: 1084
    u202:select("FrozenMenu", u202);
    u202:bindEvent("deselected", function(p203) -- Line: 1088
        -- upvalues: u202 (copy)
        p203:select("FrozenMenu", u202);
    end);
    u202:modifyTheme({ "IconSpot", "Visible", false });
end;

function u2.joinDropdown(p204, p205) -- Line: 1094
    -- upvalues: Utility (copy)
    p205:getDropdown();
    Utility.joinFeature(p204, p205, p205.dropdownIcons, p205:getInstance("DropdownScroller"));
    p205.dropdownChildAdded:Fire(p204);

    return p204;
end;

function u2.getDropdown(p206) -- Line: 1101
    -- upvalues: Elements (copy)
    local dropdown = p206.dropdown;

    if not dropdown then
        dropdown = require(Elements.Dropdown)(p206);
        p206.dropdown = dropdown;
        p206:clipOutside(dropdown);
    end;

    return dropdown;
end;

function u2.setDropdown(p207, p208) -- Line: 1111
    p207:getDropdown();
    p207.dropdownSet:Fire(p208);

    return p207;
end;

function u2.clipOutside(p209, p210) -- Line: 1117
    -- upvalues: Utility (copy)
    local v211 = Utility.clipOutside(p209, p210);
    p209:refreshAppearance(p210);

    return p209, v211;
end;

function u2.setIndicator(p212, p213) -- Line: 1128
    -- upvalues: Elements (copy), u2 (copy)
    if not p212.indicator then
        p212.indicator = p212.janitor:add(require(Elements.Indicator)(p212, u2));
    end;

    p212.indicatorSet:Fire(p213);
end;

function u2.convertLabelToNumberSpinner(u214, u215, u216) -- Line: 1140
    task.defer(function() -- Line: 1141
        -- upvalues: u214 (copy), u215 (copy), u216 (copy)
        local Instance = u214:getInstance("IconLabel");
        Instance.Transparency = 1;
        u215.Parent = Instance.Parent;
        u215.Size = UDim2.fromScale(1, 1);
        u215.AnchorPoint = Vector2.new(0.5, 0.5);
        u215.Position = UDim2.new(0.5, 0, 0.5, 0);
        u215.TextXAlignment = Enum.TextXAlignment.Center;
        u215.ClipsDescendants = false;

        for _, v in ipairs({ "FontFace", "BorderSizePixel", "BorderColor3", "Rotation", "TextStrokeTransparency", "TextStrokeColor3", "TextStrokeTransparency", "TextColor3" }) do
            u215[v] = Instance[v];
            u214:addToJanitor(Instance:GetPropertyChangedSignal(v):Connect(function() -- Line: 1164
                -- upvalues: u215 (ref), v (copy), Instance (copy)
                u215[v] = Instance[v];
            end));
        end;

        local function getSpinnerSizeAndDigitCount() -- Line: 1171
            -- upvalues: u215 (ref)
            local v217 = 0;
            local v218 = 0;

            for _, child in u215.Frame:GetChildren() do
                local string_lower_ret = string.lower(child.Name);

                if string_lower_ret == "digit" then
                    v217 = v217 + child.AbsoluteSize.X;
                    v218 = v218 + 1;
                elseif (string_lower_ret == "prefix" or (string_lower_ret == "suffix" or string_lower_ret == "comma")) and child.Text ~= "" then
                    v217 = v217 + child.AbsoluteSize.X;
                    v218 = v218 + 1;
                end;
            end;

            return v217, v218;
        end;

        local function getLabelParentContainerXSize() -- Line: 1189
            -- upvalues: Instance (copy), u215 (ref)
            local Parent = Instance.Parent;

            if Parent then
                Parent = Parent.Parent;
            end;

            if Parent == nil then
                return 0;
            end;

            if Parent.IconImage.Visible == true then
                return u215.Frame.AbsoluteSize.X + Instance.Parent.Parent.IconImage.AbsoluteSize.X;
            end;

            return Parent.AbsoluteSize.X;
        end;

        local function getNumberSpinnerXSize() -- Line: 1201
            -- upvalues: u215 (ref)
            return u215.Frame.AbsoluteSize.X;
        end;

        local function adjustSize() -- Line: 1205
            -- upvalues: getSpinnerSizeAndDigitCount (copy), u214 (ref), u215 (ref), Instance (copy)
            local v219, v220 = getSpinnerSizeAndDigitCount();

            if v220 < 18 then
                u214:setLabel(u215.Value);
            end;

            local X = u215.Frame.AbsoluteSize.X;

            while v219 < X and u214.isDestroyed ~= true do
                task.wait(0.05);

                if v220 > 0 and v220 < 8 then
                    u215.TextSize = Instance.TextSize;
                    break;
                end;

                local v221 = u215;
                v221.TextSize = v221.TextSize + 1;
                X = u215.Frame.AbsoluteSize.X;
                v219, v220 = getSpinnerSizeAndDigitCount();
            end;

            local Parent = Instance.Parent;

            if Parent then
                Parent = Parent.Parent;
            end;

            local v222;

            if Parent == nil then
                v222 = 0;
            elseif Parent.IconImage.Visible == true then
                v222 = u215.Frame.AbsoluteSize.X + Instance.Parent.Parent.IconImage.AbsoluteSize.X;
            else
                v222 = Parent.AbsoluteSize.X;
            end;

            while v222 < v219 and u214.isDestroyed ~= true do
                task.wait(0.05);

                if v220 < 8 and v220 > 0 then
                    u215.TextSize = Instance.TextSize;

                    return;
                end;

                local v223 = u215;
                v223.TextSize = v223.TextSize - 1;
                local Parent2 = Instance.Parent;

                if Parent2 then
                    Parent2 = Parent2.Parent;
                end;

                if Parent2 == nil then
                    v222 = 0;
                elseif Parent2.IconImage.Visible == true then
                    v222 = u215.Frame.AbsoluteSize.X + Instance.Parent.Parent.IconImage.AbsoluteSize.X;
                else
                    v222 = Parent2.AbsoluteSize.X;
                end;

                v219, v220 = getSpinnerSizeAndDigitCount();
            end;
        end;

        u214:addToJanitor(u215.Frame.ChildAdded:Connect(adjustSize));
        u214:addToJanitor(u215.Frame.ChildRemoved:Connect(adjustSize));
        u214:addToJanitor(u214.iconAdded:Connect(function() -- Line: 1243
            -- upvalues: adjustSize (copy)
            task.wait(1);
            adjustSize();
        end));
        u214:updateParent();
        u215.Name = "LabelSpinner";
        u215.Prefix = "$";
        u215.Commas = true;
        u215.Decimals = 0;
        u215.Duration = 0.25;
        u215.Value = 10;
        task.wait(0.2);

        if typeof(u216) == "function" then
            u216();
        end;
    end);

    return u214;
end;

function u2.destroy(p224) -- Line: 1270
    -- upvalues: u2 (copy)
    if p224.isDestroyed then
        return;
    end;

    local table_clone_ret = table.clone(p224.childIconsDict);

    for i in pairs(p224._gameOwnedChildren or {}) do
        table_clone_ret[i] = true;
    end;

    for i in pairs(table_clone_ret) do
        local IconByUID = u2.getIconByUID(i);

        if IconByUID and (not IconByUID.parentIconUID or IconByUID.parentIconUID == p224.UID) then
            IconByUID:destroy();
        end;
    end;

    p224:clearNotices();

    if p224.parentIconUID then
        p224:leave();
    end;

    p224.isDestroyed = true;
    p224.janitor:clean();
    u2.iconRemoved:Fire(p224);
end;

u2.Destroy = u2.destroy;
require(script.GameCompatibility)(u2);
require(script.GameInput)(u2);
require(script.GameControllerMenus)(u2);

return u2;