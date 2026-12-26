-- ModuleScript: My Brother
-- Path: ReplicatedStorage/Emotes/Defs/My Brother

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local friendslistCache = p1.friendslistCache;
    local getFriends = p1.getFriends;
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Preview = 139398292577347,
        Cooldown = 10,
        MeleeEffects = true,
        Limited = true,
        Idle = 118178916008905,
        HideWeapon = true,
        Animation = 123464270068243,
        Stun = "Freeze",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://104813362309681",
                ParentTorso = true,
                Volume = 1
            },
            [0.01] = {
                SoundId = "rbxassetid://103206475338370",
                ParentTorso = true,
                Volume = 0.8
            }
        },

        Startup = function(p8, p9, p10) -- Line: 22, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy), maxdist (copy), u3 (copy), getFriends (copy), friendslistCache (copy)
            local u11 = props.RockThrow:Clone();
            u11:SetAttribute("EmoteProperty", true);
            table.insert(p8, u11);
            p10.rock = u11;
            u11.Name = "Rock";
            local Rock = u11.Rock;
            Rock:SetAttribute("EmoteProperty", true);
            table.insert(p8, Rock);
            Rock.Name = u11.Name;
            Rock.Part0 = u2.PrimaryPart;
            Rock.Part1 = u11;
            Rock.Parent = u2.PrimaryPart;
            u11.Parent = u2;
            task.delay(0.573, function() -- Line: 32
                -- upvalues: u11 (copy), ogsfx (ref), maxdist (ref)
                if not u11.Parent then
                    return;
                end;

                ogsfx({
                    SoundId = "rbxassetid://91571189388577",
                    Volume = 1,
                    Parent = u11,
                    RollOffMaxDistance = maxdist
                }):Play();
            end);
            spawn(function() -- Line: 42
                -- upvalues: u3 (ref), getFriends (ref), friendslistCache (ref)
                if u3 then
                    tick();
                    local u12 = nil;
                    local u13 = {};

                    if not getFriends(u3) and #u13 == 0 then
                        local function iterPageItems(u14) -- Line: 51
                            return coroutine.wrap(function() -- Line: 52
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

                        if pcall(function() -- Line: 67
                            -- upvalues: u12 (ref), u3 (ref), u13 (copy)
                            u12 = game:GetService("Players"):GetFriendsAsync(u3.UserId);
                            local u16 = u12;

                            for i, _ in coroutine.wrap(function() -- Line: 52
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
                end;
            end);
        end,

        Keyframes = {
            swap = function(p18, p19, p20, p21) -- Line: 86
                -- upvalues: getFriends (copy), u3 (copy), u2 (copy)
                local v22 = getFriends(u3);
                local v23;

                if v22 and #v22 > 0 then
                    v23 = v22[math.random(1, #v22)];
                else
                    v23 = nil;
                end;

                u2:SetAttribute("BestBrother", true);
                game.ReplicatedStorage.Replication:FireAllClients({
                    Effect = "Best Brother",
                    char = u2,
                    Id = v23
                });
                p18.rock.Transparency = 1;
            end
        }
    };
end;