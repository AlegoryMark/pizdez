-- ModuleScript: Lifetime Barrage
-- Path: ReplicatedStorage/Emotes/Defs/Lifetime Barrage

-- Decompiled with Potassium's decompiler.

return function(u1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local friendslistCache = u1.friendslistCache;
    local getFriends = u1.getFriends;
    local props = u1.props;

    return {
        Animation = 94105258532295,
        Stun = "Freeze",
        KillEmote = true,
        Limited = true,
        Cooldown = 8,
        Preview = 97332443582360,

        Startup = function(p8, u9, p10) -- Line: 20, Name: Startup
            -- upvalues: u2 (copy), props (copy), u1 (copy), u3 (copy), getFriends (copy), friendslistCache (copy)
            local shared_cfolder_ret = shared.cfolder({
                Name = "RootAnchor",
                Parent = u2
            }, 15);
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            table.insert(p8, shared_cfolder_ret);
            local v11 = {};
            local u12 = props.WoodGolden:Clone();
            table.insert(v11, u12);
            u12:SetAttribute("EmoteProperty", true);
            table.insert(p8, u12);
            u1.cs:AddTag(u12, "emotestun" .. (u3 or u2).Name);
            task.delay(4.25, function() -- Line: 47
                -- upvalues: u12 (copy)
                if u12 and u12.Parent then
                    u12:Destroy();
                end;
            end);
            u12.Parent = workspace.Thrown;
            local Weld = Instance.new("Weld");
            Weld.Part0 = u2.PrimaryPart;
            Weld.Part1 = u12.Rootpart;
            Weld.C0 = CFrame.new(0, -3, 0);
            Weld.Parent = u12;
            local v13 = u12:FindFirstChildOfClass("AnimationController"):FindFirstChildOfClass("Animator");
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://122859438121673";
            game.Debris:AddItem(Animation, 5);
            local v14 = v13:LoadAnimation(Animation);
            v14:Play();
            v14.Looped = false;
            local u15 = game.ReplicatedStorage.Resources.CloneRigEm:Clone();
            u15:SetAttribute("EmoteProperty", true);
            table.insert(p8, u15);
            table.insert(v11, u15);
            game.Debris:AddItem(u15, 25);
            u15.Parent = u2;
            u15.Name = "StandClone" .. u3.UserId;
            u15.PrimaryPart.Anchored = true;
            u15.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;

            local function v16() -- Line: 82
                -- upvalues: u15 (copy)
                for _, descendant in pairs(u15:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight") then
                        descendant:Destroy("");
                    end;

                    if descendant:IsA("BasePart") then
                        descendant.CollisionGroup = "untouchable";
                        descendant.CanCollide = false;
                        descendant.CanTouch = false;
                        descendant.CanQuery = false;
                        descendant.Anchored = false;
                    end;
                end;
            end;

            v16();
            local Weld2 = Instance.new("Weld");
            Weld2.Part0 = u2.PrimaryPart;
            Weld2.Part1 = u15.PrimaryPart;
            Weld2.Parent = u15.PrimaryPart;
            table.insert(v11, Weld2);
            local Animation2 = Instance.new("Animation");
            game.Debris:AddItem(Animation2, 20);
            Animation2.AnimationId = "rbxassetid://109310118212791";
            local u17 = u15.Humanoid:LoadAnimation(Animation2);
            u17:Play();

            if typeof(u9) == "Instance" then
                task.spawn(function() -- Line: 115
                    -- upvalues: u15 (copy), u17 (copy), u9 (copy)
                    while u15.Parent and (u17.IsPlaying and u9.IsPlaying) do
                        if math.abs(u17.TimePosition - u9.TimePosition) > 0.05 then
                            u17.TimePosition = u9.TimePosition;
                        end;

                        if u17.Speed ~= u9.Speed then
                            u17:AdjustSpeed(u9.Speed);
                        end;

                        task.wait(0.1);
                    end;
                end);
            end;

            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "DestroyEmoteData",
                Table = v11,
                Char = u2
            });

            if u3 then
                tick();
                local u18 = nil;
                local u19 = getFriends(u3) or {};

                if #u19 == 0 then
                    local function iterPageItems(u20) -- Line: 146
                        return coroutine.wrap(function() -- Line: 147
                            -- upvalues: u20 (copy)
                            local v21 = 1;

                            while true do
                                for _, v in ipairs(u20:GetCurrentPage()) do
                                    coroutine.yield(v, v21);
                                end;

                                if u20.IsFinished then
                                    return;
                                end;

                                u20:AdvanceToNextPageAsync();
                                v21 = v21 + 1;
                            end;
                        end);
                    end;

                    pcall(function() -- Line: 162
                        -- upvalues: u18 (ref), u3 (ref), u19 (ref)
                        u18 = game:GetService("Players"):GetFriendsAsync(u3.UserId);
                        local u22 = u18;

                        for i, _ in coroutine.wrap(function() -- Line: 147
                            -- upvalues: u22 (copy)
                            local v23 = 1;

                            while true do
                                for _, v in ipairs(u22:GetCurrentPage()) do
                                    coroutine.yield(v, v23);
                                end;

                                if u22.IsFinished then
                                    return;
                                end;

                                u22:AdvanceToNextPageAsync();
                                v23 = v23 + 1;
                            end;
                        end) do
                            table.insert(u19, i.Id);
                        end;
                    end);

                    if #u19 > 0 then
                        friendslistCache[u3] = u19;
                    end;
                end;

                local u24 = nil;

                if #u19 > 0 then
                    local u25 = u19[math.random(1, #u19)];
                    pcall(function() -- Line: 178
                        -- upvalues: u24 (ref), u25 (copy)
                        u24 = game.Players:GetHumanoidDescriptionFromUserId(u25);
                    end);
                end;

                if not (u15 and u15.Parent) then
                    return;
                end;

                if u24 then
                    pcall(function() -- Line: 189
                        -- upvalues: u15 (copy), u24 (ref)
                        u15.Humanoid:ApplyDescription(u24);
                    end);
                end;

                v16();
            end;

            v16();
        end
    };
end;