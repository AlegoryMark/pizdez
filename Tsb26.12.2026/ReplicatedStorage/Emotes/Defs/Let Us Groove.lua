-- ModuleScript: Let Us Groove
-- Path: ReplicatedStorage/Emotes/Defs/Let Us Groove

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");

local function pickFriends(p1, u2, p3) -- Line: 3
    -- upvalues: Players (copy)
    local u4 = {};

    if u2 then
        local Friends = p1.getFriends(u2);

        if Friends then
            u4 = table.clone(Friends);
        end;

        if #u4 == 0 then
            pcall(function() -- Line: 11
                -- upvalues: Players (ref), u2 (copy), u4 (ref)
                local FriendsAsync = Players:GetFriendsAsync(u2.UserId);

                while true do
                    for _, v in ipairs(FriendsAsync:GetCurrentPage()) do
                        table.insert(u4, v.Id);
                    end;

                    if FriendsAsync.IsFinished then
                        return;
                    end;

                    FriendsAsync:AdvanceToNextPageAsync();
                end;
            end);

            if #u4 > 0 then
                p1.friendslistCache[u2] = table.clone(u4);
            end;
        end;
    end;

    local v5 = {};

    for i = 1, p3 do
        local v6;

        if #u4 > 0 then
            table.insert(v5, table.remove(u4, math.random(#u4)));
            v6 = i;
        else
            table.insert(v5, u2 and (u2.UserId or 0) or 0);
            v6 = i;
        end;
    end;

    return v5;
end;

return function(u7, u8, u9, p10, p11, p12, p13) -- Line: 39
    -- upvalues: pickFriends (copy)
    local u14 = nil;
    u14 = {
        Animation = 133713541804504,
        FriendAnimation = 126612074630921,
        Looped = true,
        HideWeapon = true,
        Stun = "Freeze",

        Startup = function(p15, p16, p17, p18, u19) -- Line: 42, Name: Startup
            -- upvalues: u14 (ref), pickFriends (ref), u7 (copy), u9 (copy), u8 (copy)
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory:SetAttribute("FriendAnimations", (tostring(u14.FriendAnimation)));
            table.insert(p15, Accessory);
            local u20 = false;
            Accessory.Destroying:Once(function() -- Line: 49
                -- upvalues: u20 (ref)
                u20 = true;
            end);
            task.spawn(function() -- Line: 52
                -- upvalues: pickFriends (ref), u7 (ref), u9 (ref), u20 (ref), u19 (copy), u8 (ref), Accessory (copy)
                local v21 = pickFriends(u7, u9, 1);

                if u20 or (u19.interrupted or not u8.Parent) then
                    return;
                end;

                Accessory:SetAttribute("Friends", table.concat(v21, ","));
                Accessory.Parent = u8;
                game.ReplicatedStorage.Replication:FireAllClients({
                    Type = "ReplicateEmoteVfx",
                    vfxName = "Let Us Groove",
                    AnimSent = 133713541804504,
                    Character = u8,
                    RealBind = Accessory
                });
            end);
        end,

        Sounds = { {
                SoundId = "rbxassetid://81480596887046",
                ParentTorso = true,
                Volume = 1,
                Looped = true
            } }
    };

    return u14;
end;