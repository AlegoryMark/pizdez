-- ModuleScript: Best Friends
-- Path: ReplicatedStorage/Emotes/Defs/Best Friends

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local friendslistCache = p1.friendslistCache;
    local getFriends = p1.getFriends;
    local ogsfx = p1.ogsfx;

    return {
        Cooldown = 5,
        HideWeapon = true,
        Infinite = true,
        Animation = 105494624349321,
        Looped = true,
        Stun = "Slowed",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: u2 (copy), ogsfx (copy), u3 (copy), getFriends (copy), friendslistCache (copy)
            local shared_cfolder_ret = shared.cfolder({
                Name = "SBind",
                Parent = u2
            });
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            table.insert(p8, shared_cfolder_ret);
            local v11, _ = ogsfx({
                SoundId = "rbxassetid://83119347007476",
                Volume = 0.5,
                Looped = true,
                Parent = u2.PrimaryPart
            });
            local Attachment = Instance.new("Attachment");
            Attachment.Parent = u2.PrimaryPart;
            Attachment.Position = Vector3.new(-2.443, 0, 0);
            v11.Parent = Attachment;
            Attachment.ChildRemoved:Connect(function() -- Line: 28
                -- upvalues: Attachment (copy)
                if #Attachment:GetChildren() == 0 then
                    Attachment:Destroy();
                end;
            end);
            table.insert(p8, v11);
            v11:Play();

            if u3 then
                tick();
                local u12 = nil;
                local u13 = getFriends(u3) or {};

                if #u13 == 0 then
                    local function iterPageItems(u14) -- Line: 47
                        return coroutine.wrap(function() -- Line: 48
                            -- upvalues: u14 (copy)
                            local v15 = 1;

                            while true do
                                for _, v in ipairs(u14:GetCurrentPage()) do
                                    coroutine.yield(v, v15);
                                end;

                                if u14.IsFinished then
                                    return;
                                end;

                                u14:AdvanceToNextPageAsync();
                                v15 = v15 + 1;
                            end;
                        end);
                    end;

                    if pcall(function() -- Line: 63
                        -- upvalues: u12 (ref), u3 (ref), u13 (ref)
                        u12 = game:GetService("Players"):GetFriendsAsync(u3.UserId);
                        local u16 = u12;

                        for i, _ in coroutine.wrap(function() -- Line: 48
                            -- upvalues: u16 (copy)
                            local v17 = 1;

                            while true do
                                for _, v in ipairs(u16:GetCurrentPage()) do
                                    coroutine.yield(v, v17);
                                end;

                                if u16.IsFinished then
                                    return;
                                end;

                                u16:AdvanceToNextPageAsync();
                                v17 = v17 + 1;
                            end;
                        end) do
                            table.insert(u13, i.Id);
                        end;
                    end) and #u13 > 0 then
                        friendslistCache[u3] = table.clone(u13);
                    end;
                end;

                local v18 = {};

                for i = 1, 3 do
                    local v19;

                    if #u13 > 0 then
                        local math_random_ret = math.random(#u13);
                        table.insert(v18, u13[math_random_ret]);
                        table.remove(u13, math_random_ret);
                        v19 = i;
                    else
                        v19 = i;
                    end;
                end;

                game.ReplicatedStorage.Replication:FireAllClients({
                    Effect = "BFFS",
                    Character = u2,
                    Friends = v18,
                    Bind = shared_cfolder_ret,
                    Music = Attachment
                });
            end;
        end
    };
end;