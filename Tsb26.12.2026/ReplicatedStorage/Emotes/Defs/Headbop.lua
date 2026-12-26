-- ModuleScript: Headbop
-- Path: ReplicatedStorage/Emotes/Defs/Headbop

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local u1 = {};
local Random_new_ret = Random.new();

local function sanitize(p2) -- Line: 5
    for _, descendant in ipairs(p2:GetDescendants()) do
        if descendant:IsA("LuaSourceContainer") or descendant:IsA("BodyMover") then
            descendant:Destroy();
        elseif descendant:IsA("BasePart") then
            descendant.Anchored = false;
            descendant.CanCollide = false;
            descendant.CanTouch = false;
            descendant.CanQuery = false;
            descendant.CollisionGroup = "untouchable";
            descendant.Massless = true;
        end;
    end;

    local v3 = p2:FindFirstChildOfClass("Humanoid");
    v3.EvaluateStateMachine = false;
    v3.AutoRotate = false;
    v3.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;

    if not v3:FindFirstChildOfClass("Animator") then
        Instance.new("Animator", v3);
    end;

    p2.PrimaryPart = p2:FindFirstChild("HumanoidRootPart");
    p2.PrimaryPart.Anchored = true;

    return p2;
end;

local function warm(u4) -- Line: 26
    -- upvalues: u1 (copy), Players (copy), Random_new_ret (copy), sanitize (copy)
    local u5 = u1[u4];

    if not u5 then
        u5 = {
            models = {}
        };
        u1[u4] = u5;
    end;

    if u5.loading and os.clock() - u5.loading < 30 or u5.packet and u5.packet.Parent then
        return;
    end;

    u5.loading = os.clock();
    local UserId = u4.UserId;

    if not u5.friends or os.clock() - (u5.fetchedAt or 0) > 300 then
        local u6 = {};

        if pcall(function() -- Line: 39
            -- upvalues: Players (ref), UserId (copy), u6 (copy)
            local FriendsAsync = Players:GetFriendsAsync(UserId);

            while true do
                for _, v in ipairs(FriendsAsync:GetCurrentPage()) do
                    table.insert(u6, v.Id);
                end;

                if FriendsAsync.IsFinished then
                    return;
                end;

                FriendsAsync:AdvanceToNextPageAsync();
            end;
        end) then
            local os_clock_ret = os.clock();
            u5.friends = u6;
            u5.fetchedAt = os_clock_ret;
        end;
    end;

    local table_clone_ret = table.clone(u5.friends or {});
    local v7 = {};

    for i = 1, 3 do
        if #table_clone_ret == 0 then
            table_clone_ret = table.clone(u5.friends or {});
        end;

        local v8;

        if #table_clone_ret > 0 then
            table.insert(v7, table.remove(table_clone_ret, Random_new_ret:NextInteger(1, #table_clone_ret)));
            v8 = i;
        else
            table.insert(v7, UserId);
            v8 = i;
        end;
    end;

    local u9 = {};
    local u10 = 0;

    for i, v in ipairs(v7) do
        task.spawn(function() -- Line: 69
            -- upvalues: u4 (copy), u1 (ref), u5 (ref), u10 (ref), Players (ref), v (copy), sanitize (ref), i (copy), u9 (copy)
            if not u4.Parent or u1[u4] ~= u5 then
                u10 = u10 + 1;

                return;
            end;

            local success, result = pcall(function() -- Line: 74
                -- upvalues: Players (ref), v (ref)
                local HumanoidDescriptionFromUserIdAsync = Players:GetHumanoidDescriptionFromUserIdAsync(v);
                local v11 = Players:CreateHumanoidModelFromDescriptionAsync(HumanoidDescriptionFromUserIdAsync, Enum.HumanoidRigType.R6);
                HumanoidDescriptionFromUserIdAsync:Destroy();

                return v11;
            end);

            if not success then
                result = game.ReplicatedStorage.Resources.Clone_Rig:Clone();
                result:SetAttribute("AppearanceFallback", true);
            end;

            sanitize(result);
            result.Name = "Friend" .. i;
            result:SetAttribute("FriendUserId", v);
            result:SetAttribute("FriendSlot", i);
            result:SetAttribute("IsFriend", table.find(u5.friends or {}, v) ~= nil);
            local v12 = 0;

            for _, descendant in ipairs(result:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    v12 = v12 + 1;
                end;
            end;

            result:SetAttribute("HeadbopPartCount", v12);
            u9[i] = result;
            u10 = u10 + 1;
        end);
    end;

    while u10 < #v7 do
        task.wait(0.025);
    end;

    u5.loading = false;

    if u4.Parent and u1[u4] == u5 then
        local Folder = Instance.new("Folder");
        Folder.Name = "HeadbopAvatars_" .. game:GetService("HttpService"):GenerateGUID(false);
        Folder:SetAttribute("OwnerUserId", u4.UserId);

        for _, v in ipairs(u9) do
            v.Parent = Folder;
        end;

        u5.models = u9;
        u5.packet = Folder;
        Folder.Parent = game.ReplicatedStorage.Emotes.VFX.RealAssets.Headbop.AvatarPackets;
    else
        for _, v in ipairs(u9) do
            v:Destroy();
        end;
    end;
end;

if game:GetService("RunService"):IsServer() then
    Players.PlayerRemoving:Connect(function(p13) -- Line: 121
        -- upvalues: u1 (copy)
        local v14 = u1[p13];
        u1[p13] = nil;

        if v14 then
            if v14.packet then
                v14.packet:Destroy();
            end;

            for _, v in ipairs(v14.models) do
                v:Destroy();
            end;
        end;
    end);
end;

return function(p15, u16, p17, p18, p19, p20, p21) -- Line: 135
    -- upvalues: Players (copy), warm (copy), u1 (copy)
    local cs = p15.cs;

    return {
        Animation = 114106233620129,
        Looped = true,
        Ease = 0,
        Stun = "Freeze",
        NoRotate = false,
        HideWeapon = true,

        Startup = function(p22, u23, p24, p25, u26) -- Line: 145, Name: Startup
            -- upvalues: Players (ref), u16 (copy), warm (ref), u1 (ref), cs (copy)
            local PlayerFromCharacter = Players:GetPlayerFromCharacter(u16);

            if not PlayerFromCharacter then
                return;
            end;

            u23.Priority = Enum.AnimationPriority.Action4;
            u23.Looped = true;
            u23:AdjustSpeed(1);
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory:SetAttribute("StartedAt", workspace:GetServerTimeNow());
            Accessory:SetAttribute("Started", true);
            local ObjectValue = Instance.new("ObjectValue");
            ObjectValue.Name = "Avatars";
            ObjectValue.Parent = Accessory;
            local u27 = nil;
            Accessory.Destroying:Once(function() -- Line: 161
                -- upvalues: u27 (ref)
                if u27 then
                    u27:Destroy();
                end;
            end);
            table.insert(p22, Accessory);
            Accessory.Parent = u16;
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Headbop",
                AnimSent = 114106233620129,
                Character = u16,
                RealBind = Accessory
            });
            task.spawn(warm, PlayerFromCharacter);

            local function active() -- Line: 178
                -- upvalues: u26 (copy), u16 (ref), u23 (copy), Accessory (copy)
                return not u26.interrupted and (u16.Parent and u23.IsPlaying) and Accessory.Parent == u16;
            end;

            local v28 = os.clock() + 25;

            while true do
                if not (not u26.interrupted and (u16.Parent and u23.IsPlaying) and Accessory.Parent == u16 and (os.clock() < v28 and not (u1[PlayerFromCharacter] and u1[PlayerFromCharacter].packet))) then
                    if not (not u26.interrupted and (u16.Parent and u23.IsPlaying) and Accessory.Parent == u16) then
                        return;
                    end;

                    local v29 = u1[PlayerFromCharacter];

                    if not (v29 and v29.packet) then
                        return;
                    end;

                    u27 = v29.packet;
                    cs:AddTag(u27, "emotestun" .. PlayerFromCharacter.Name);
                    v29.models = {};
                    v29.packet = nil;
                    ObjectValue.Value = u27;
                    task.spawn(warm, PlayerFromCharacter);

                    return;
                end;

                task.wait(0.025);
            end;
        end
    };
end;