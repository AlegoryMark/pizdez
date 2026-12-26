-- ModuleScript: Happy Time
-- Path: ReplicatedStorage/Emotes/Defs/Happy Time

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local friendslistCache = p1.friendslistCache;
    local getFriends = p1.getFriends;

    return {
        Infinite = true,
        Animation = 102484010197347,
        Looped = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://126372884897007",
                ParentTorso = true,
                Volume = 1,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 19, Name: Startup
            -- upvalues: u2 (copy), u3 (copy), getFriends (copy), friendslistCache (copy)
            local shared_cfolder_ret = shared.cfolder({
                Name = "SBind",
                Parent = u2
            });
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            table.insert(p8, shared_cfolder_ret);

            if u3 then
                tick();
                local u11 = nil;
                local u12 = getFriends(u3) or {};

                if #u12 == 0 then
                    local function iterPageItems(u13) -- Line: 39
                        return coroutine.wrap(function() -- Line: 40
                            -- upvalues: u13 (copy)
                            local v14 = 1;

                            while true do
                                for _, v in ipairs(u13:GetCurrentPage()) do
                                    coroutine.yield(v, v14);
                                end;

                                if u13.IsFinished then
                                    return;
                                end;

                                u13:AdvanceToNextPageAsync();
                                v14 = v14 + 1;
                            end;
                        end);
                    end;

                    if pcall(function() -- Line: 55
                        -- upvalues: u11 (ref), u3 (ref), u12 (ref)
                        u11 = game:GetService("Players"):GetFriendsAsync(u3.UserId);
                        local u15 = u11;

                        for i, _ in coroutine.wrap(function() -- Line: 40
                            -- upvalues: u15 (copy)
                            local v16 = 1;

                            while true do
                                for _, v in ipairs(u15:GetCurrentPage()) do
                                    coroutine.yield(v, v16);
                                end;

                                if u15.IsFinished then
                                    return;
                                end;

                                u15:AdvanceToNextPageAsync();
                                v16 = v16 + 1;
                            end;
                        end) do
                            table.insert(u12, i.Id);
                        end;
                    end) and #u12 > 0 then
                        friendslistCache[u3] = table.clone(u12);
                    end;
                end;

                local v17 = {};

                for i = 1, 2 do
                    local v18;

                    if #u12 > 0 then
                        local math_random_ret = math.random(#u12);
                        table.insert(v17, u12[math_random_ret]);
                        table.remove(u12, math_random_ret);
                        v18 = i;
                    else
                        v18 = i;
                    end;
                end;

                game.ReplicatedStorage.Replication:FireAllClients({
                    Type = "EmoteFriends",
                    Animation = 102484010197347,
                    Character = u2,
                    Friends = v17,
                    Bind = shared_cfolder_ret,
                    WeldOffset = { CFrame.new(5, 0, 0), CFrame.new(-5, 0, 0) }
                });
            end;
        end
    };
end;