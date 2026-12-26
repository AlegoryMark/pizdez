-- ModuleScript: Gang Fight
-- Path: ReplicatedStorage/Emotes/Defs/Gang Fight

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local u1 = CFrame.new(-0.448, 0, -3.641) * CFrame.Angles(0, -0.11431906600562858, 0);
local u2 = setmetatable({}, {
    __mode = "k"
});

local function pickFriends(p3, u4, p5) -- Line: 8
    -- upvalues: Players (copy)
    local u6 = {};

    if u4 then
        local Friends = p3.getFriends(u4);

        if Friends then
            u6 = table.clone(Friends);
        end;

        if #u6 == 0 then
            pcall(function() -- Line: 16
                -- upvalues: Players (ref), u4 (copy), u6 (ref)
                local FriendsAsync = Players:GetFriendsAsync(u4.UserId);

                while true do
                    for _, v in ipairs(FriendsAsync:GetCurrentPage()) do
                        table.insert(u6, v.Id);
                    end;

                    if FriendsAsync.IsFinished then
                        return;
                    end;

                    FriendsAsync:AdvanceToNextPageAsync();
                end;
            end);

            if #u6 > 0 then
                p3.friendslistCache[u4] = table.clone(u6);
            end;
        end;
    end;

    local v7 = {};

    for i = 1, p5 do
        local v8;

        if #u6 > 0 then
            table.insert(v7, table.remove(u6, math.random(#u6)));
            v8 = i;
        else
            table.insert(v7, u4 and (u4.UserId or 0) or 0);
            v8 = i;
        end;
    end;

    return v7;
end;

local function shiftBody(p9, u10) -- Line: 44
    -- upvalues: u2 (copy), u1 (copy), RunService (copy)
    local RootJoint = p9:FindFirstChild("RootJoint");

    if RootJoint then
        local u11 = u2[RootJoint];

        if not u11 then
            u11 = {
                normal = RootJoint.C0
            };
            u2[RootJoint] = u11;
        end;

        if u11.restoring then
            u11.restoring:Disconnect();
        end;

        u11.restoring = nil;
        u11.owner = u10;
        local u12 = u1:Inverse();
        RootJoint.C0 = u12 * u11.normal;

        return function() -- Line: 61
            -- upvalues: u11 (ref), u10 (copy), RunService (ref), RootJoint (copy), u12 (copy), u2 (ref)
            if u11.owner ~= u10 then
                return;
            end;

            local os_clock_ret = os.clock();
            u11.restoring = RunService.Heartbeat:Connect(function() -- Line: 66
                -- upvalues: os_clock_ret (copy), RootJoint (ref), u12 (ref), u11 (ref), u2 (ref)
                local v13 = (os.clock() - os_clock_ret) / 0.1;
                local math_min_ret = math.min(v13, 1);
                RootJoint.C0 = u12:Lerp(CFrame.identity, math_min_ret) * u11.normal;

                if math_min_ret >= 1 then
                    u11.restoring:Disconnect();
                    u2[RootJoint] = nil;
                end;
            end);
        end;
    end;
end;

return function(u14, u15, u16, p17, p18, p19, p20) -- Line: 77
    -- upvalues: u1 (copy), shiftBody (copy), pickFriends (copy)
    local u21 = nil;
    u21 = {
        Animation = 119755692278921,
        MainAnimation = 76906284826219,
        FriendOneAnimation = 79094209641978,
        FriendTwoAnimation = 72400302751012,
        Looped = true,
        Ease = 0,
        HideWeapon = true,
        Stun = "Freeze",

        Startup = function(p22, p23, p24, p25, u26) -- Line: 80, Name: Startup
            -- upvalues: u15 (copy), u21 (ref), u1 (ref), shiftBody (ref), pickFriends (ref), u14 (copy), u16 (copy)
            local HumanoidRootPart = u15:FindFirstChild("HumanoidRootPart");

            if not HumanoidRootPart then
                return;
            end;

            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory:SetAttribute("FriendAnimations", table.concat({ u21.MainAnimation, u21.FriendOneAnimation, u21.FriendTwoAnimation }, ","));
            Accessory:SetAttribute("BodyOffset", u1);
            Accessory:SetAttribute("LowBody", true);
            table.insert(p22, Accessory);
            local u27 = shiftBody(HumanoidRootPart, Accessory);
            local u28 = false;
            Accessory.Destroying:Once(function() -- Line: 94
                -- upvalues: u28 (ref), u27 (copy)
                u28 = true;

                if u27 then
                    u27();
                end;
            end);
            task.spawn(function() -- Line: 100
                -- upvalues: pickFriends (ref), u14 (ref), u16 (ref), u28 (ref), u26 (copy), u15 (ref), Accessory (copy)
                local v29 = pickFriends(u14, u16, 3);

                if u28 or (u26.interrupted or not u15.Parent) then
                    return;
                end;

                Accessory:SetAttribute("Friends", table.concat(v29, ","));
                Accessory.Parent = u15;
                game.ReplicatedStorage.Replication:FireAllClients({
                    Type = "ReplicateEmoteVfx",
                    vfxName = "Gang Fight",
                    AnimSent = 119755692278921,
                    Character = u15,
                    RealBind = Accessory
                });
            end);
        end
    };

    return u21;
end;