-- ModuleScript: Headlocked
-- Path: ReplicatedStorage/Emotes/Defs/Headlocked

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local friendslistCache = p1.friendslistCache;
    local getFriends = p1.getFriends;

    return {
        Animation = 88412899233562,
        LeftRigAnimation = 86607460737014,
        RightRigAnimation = 130714911900187,
        Looped = true,
        HideWeapon = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://96133927983466",
                ParentTorso = true,
                Volume = 1,
                Looped = true
            } },

        Startup = function(p8, p9, p10, p11, u12) -- Line: 21, Name: Startup
            -- upvalues: u2 (copy), u3 (copy), getFriends (copy), friendslistCache (copy)
            local shared_cfolder_ret = shared.cfolder({
                Name = "HeadlockedBind",
                Parent = u2
            });
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            table.insert(p8, shared_cfolder_ret);
            table.insert(p8, task.spawn(function() -- Line: 26
                -- upvalues: u3 (ref), getFriends (ref), friendslistCache (ref), u12 (copy), shared_cfolder_ret (copy), u2 (ref)
                local v13 = u3 and getFriends(u3);

                if u3 and not v13 then
                    local success, result = pcall(game.Players.GetFriendsAsync, game.Players, u3.UserId);
                    v13 = {};

                    if success then
                        for _, v in ipairs(result:GetCurrentPage()) do
                            table.insert(v13, v.Id);
                        end;
                    end;

                    friendslistCache[u3] = table.clone(v13);
                end;

                local v14 = v13 or {};
                local v15 = {};

                for i = 1, 2 do
                    v15[i] = #v14 > 0 and (table.remove(v14, math.random(#v14)) or 0) or 0;
                    local _ = i;
                end;

                if u12.interrupted or shared_cfolder_ret.Parent ~= u2 then
                    return;
                end;

                game.ReplicatedStorage.Replication:FireAllClients({
                    Effect = "BFFS",
                    Headlocked = true,
                    Character = u2,
                    Friends = v15,
                    Bind = shared_cfolder_ret
                });
            end));
        end
    };
end;