-- ModuleScript: Gang
-- Path: ReplicatedStorage/Emotes/Defs/Gang

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local friendslistCache = p1.friendslistCache;
    local getFriends = p1.getFriends;
    local ogsfx = p1.ogsfx;

    return {
        Cooldown = 5,
        HideWeapon = true,
        Infinite = true,
        Idle = 112138009997034,
        Animation = 119293848229043,
        Looped = false,
        Stun = "Freeze",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: u2 (copy), ogsfx (copy), u3 (copy), getFriends (copy), friendslistCache (copy)
            local shared_cfolder_ret = shared.cfolder({
                Name = "SBind",
                Parent = u2
            });
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            table.insert(p8, shared_cfolder_ret);
            local v11, v12 = ogsfx({
                SoundId = "rbxassetid://83080858871410",
                Volume = 1,
                Looped = false,
                Parent = u2.Torso
            });
            v11:Play();

            if u3 then
                tick();
                local u13 = nil;
                local u14 = getFriends(u3) or {};

                if #u14 == 0 then
                    local function iterPageItems(u15) -- Line: 37
                        return coroutine.wrap(function() -- Line: 38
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
                        end);
                    end;

                    if pcall(function() -- Line: 53
                        -- upvalues: u13 (ref), u3 (ref), u14 (ref)
                        u13 = game:GetService("Players"):GetFriendsAsync(u3.UserId);
                        local u17 = u13;

                        for i, _ in coroutine.wrap(function() -- Line: 38
                            -- upvalues: u17 (copy)
                            local v18 = 1;

                            while true do
                                for _, v in ipairs(u17:GetCurrentPage()) do
                                    coroutine.yield(v, v18);
                                end;

                                if u17.IsFinished then
                                    return;
                                end;

                                u17:AdvanceToNextPageAsync();
                                v18 = v18 + 1;
                            end;
                        end) do
                            table.insert(u14, i.Id);
                        end;
                    end) and #u14 > 0 then
                        friendslistCache[u3] = table.clone(u14);
                    end;
                end;

                local v19 = {};

                for i = 1, 4 do
                    local v20;

                    if #u14 > 0 then
                        local math_random_ret = math.random(#u14);
                        table.insert(v19, u14[math_random_ret]);
                        table.remove(u14, math_random_ret);
                        v20 = i;
                    else
                        v20 = i;
                    end;
                end;

                game.ReplicatedStorage.Replication:FireAllClients({
                    Effect = "GANG",
                    Character = u2,
                    Friends = v19,
                    Bind = shared_cfolder_ret,
                    Music = v12
                });
            end;
        end
    };
end;