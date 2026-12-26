-- ModuleScript: Shinji
-- Path: ReplicatedStorage/Resources/Shinji

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local ContentProvider = game:GetService("ContentProvider");
local l_script = script;
local v1 = {};
local u2 = nil;
local u3 = nil;

local function init() -- Line: 11
    -- upvalues: u2 (ref), u3 (ref), l_script (copy), TweenService (copy)
    if u2 then
        return;
    end;

    u2 = {};
    u3 = {};

    for _, child in l_script:WaitForChild("Effects"):GetChildren() do
        if child:IsA("ModuleScript") then
            local success, result = pcall(require, child);

            if success and type(result) == "table" then
                local v4 = child.Name == "LocalRequests" and u3 or u2;

                for i, v in result do
                    v4[i] = v;
                end;
            else
                warn("[Shinji] " .. child.Name .. " failed to load: " .. tostring(result));
            end;
        end;
    end;

    function u2.FadeSound(p5) -- Line: 29
        -- upvalues: TweenService (ref)
        local Sound = p5.Sound;

        if typeof(Sound) == "Instance" and Sound:IsA("Sound") then
            Sound:SetAttribute("DefaultVolume", nil);
            local v6 = TweenService:Create(Sound, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Volume = 0
            });
            v6.Completed:Once(function() -- Line: 34
                -- upvalues: Sound (copy)
                if Sound.Parent then
                    Sound:Stop();
                end;
            end);
            v6:Play();
        end;
    end;

    function u2.AwakenAnimationBegin() -- Line: 38
        -- upvalues: l_script (ref)
        require(l_script:WaitForChild("FX")).FadeCooldowns();
    end;

    function u2.AwakenAnimationEnd() -- Line: 41
        -- upvalues: l_script (ref)
        require(l_script:WaitForChild("FX")).UnfadeCooldowns();
    end;

    l_script:WaitForChild("Communication").Event:Connect(function(p7) -- Line: 44
        -- upvalues: u3 (ref)
        local v8;

        if type(p7) == "table" then
            v8 = u3[p7.Request];
        else
            v8 = false;
        end;

        if v8 then
            task.spawn(v8, p7);
        end;
    end);
end;

local u9 = false;

local function load() -- Line: 51
    -- upvalues: u9 (ref), l_script (copy), ContentProvider (copy)
    if u9 then
        return;
    end;

    u9 = true;
    local v10 = {};
    local v11 = {};

    for i, v in require(l_script:WaitForChild("Animations")) do
        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://" .. v;
        local v12 = (i:find("Cam") or i:find("FOV")) and v10 and v10 or v11;
        table.insert(v12, Animation);
    end;

    ContentProvider:PreloadAsync(v10);
    ContentProvider:PreloadAsync(v11);
    local Particles = l_script:WaitForChild("Assets"):WaitForChild("Particles");
    ContentProvider:PreloadAsync({ Particles:WaitForChild("Core") });

    for _, child in Particles:WaitForChild("Shinji"):GetChildren() do
        if child.Name ~= "AntiTeam" then
            task.wait();
            ContentProvider:PreloadAsync({ child });
        end;
    end;
end;

local u13 = false;

local function loadFriends() -- Line: 74
    -- upvalues: u13 (ref), Players (copy), l_script (copy), ContentProvider (copy)
    if u13 then
        return;
    end;

    u13 = true;
    local LocalPlayer = Players.LocalPlayer;
    local FriendAvatars = require(l_script:WaitForChild("ClientHooks")).FriendAvatars;
    local success, result = pcall(Players.GetFriendsAsync, Players, LocalPlayer.UserId);

    if not success then
        u13 = false;

        return;
    end;

    local v14 = {};

    while true do
        for _, v in result:GetCurrentPage() do
            table.insert(v14, v.Id);
        end;

        if result.IsFinished or (#v14 >= 200 or not pcall(result.AdvanceToNextPageAsync, result)) then
            local v15 = {};
            local v16 = 0;

            while #v15 < 7 and (#v14 > 0 and v16 < 14) do
                v16 = v16 + 1;
                local table_remove_ret = table.remove(v14, math.random(#v14));
                local success2, result2 = pcall(function() -- Line: 96
                    -- upvalues: Players (ref), table_remove_ret (copy)
                    return Players:CreateHumanoidModelFromDescriptionAsync(Players:GetHumanoidDescriptionFromUserIdAsync(table_remove_ret), Enum.HumanoidRigType.R6);
                end);

                if success2 and result2 then
                    result2.Name = tostring(table_remove_ret);
                    result2.Parent = FriendAvatars;
                    table.insert(v15, table_remove_ret);

                    for i = 1, 7 do
                        LocalPlayer:SetAttribute("FriendId" .. i, v15[(i - 1) % #v15 + 1]);
                        local _ = i;
                    end;

                    LocalPlayer:SetAttribute("FriendCount", 7);
                    pcall(ContentProvider.PreloadAsync, ContentProvider, { result2 });
                end;
            end;

            return;
        end;
    end;
end;

function v1.warm() -- Line: 113
    -- upvalues: load (copy), loadFriends (copy)
    task.spawn(load);
    task.spawn(loadFriends);
end;

function v1.run(p17, p18) -- Line: 118
    -- upvalues: load (copy), init (copy), l_script (copy), u2 (ref), u3 (ref)
    task.spawn(load);
    init();
    require(l_script:WaitForChild("FX")).SetCore(p18);

    if type(p17) ~= "table" then
        return;
    end;

    local v19 = u2[p17.Request];

    if v19 == nil and p17.Local then
        v19 = u3[p17.Request];
    end;

    if v19 then
        task.spawn(v19, p17);
    end;
end;

function v1.preload() -- Line: 128
    -- upvalues: init (copy)
    init();
end;

return v1;