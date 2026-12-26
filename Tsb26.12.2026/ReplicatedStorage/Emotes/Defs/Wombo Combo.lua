-- ModuleScript: Wombo Combo
-- Path: ReplicatedStorage/Emotes/Defs/Wombo Combo

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local friendslistCache = p1.friendslistCache;
    local getFriends = p1.getFriends;
    local props = p1.props;

    return {
        Animation = 89772127095146,
        HideWeapon = true,
        Stun = "Freeze",
        KillEmote = true,
        Limited = true,
        Sounds = {},

        Startup = function(p8, u9, p10) -- Line: 19, Name: Startup
            -- upvalues: u2 (copy), script (copy), u3 (copy), getFriends (copy), friendslistCache (copy), props (copy)
            p10.Position = u2.PrimaryPart.Position;
            shared.cfolder({
                Name = "RootAnchor",
                Parent = u2
            }, 0.35);
            local v11 = {};
            local v12 = script.Star:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.Handle = v12;
            v12.Parent = u2;
            table.insert(v11, v12);
            local Cam = v12.Cam;
            Cam.Parent = u2.PrimaryPart;
            Cam:SetAttribute("EmoteProperty", true);
            table.insert(p8, Cam);
            table.insert(v11, Cam);
            local Cam2 = Cam.Cam;
            Cam2.Part0 = u2.PrimaryPart;
            Cam2.Part1 = Cam;
            Cam2.Parent = u2.PrimaryPart;
            table.insert(v11, Cam2);
            local v13 = 3;

            for _, child in pairs(v12:GetChildren()) do
                child.Transparency = 1;
                local Motor6D = Instance.new("Motor6D");
                Motor6D:SetAttribute("EmoteProperty", true);
                table.insert(p8, Motor6D);
                Motor6D.Parent = u2.PrimaryPart;
                Motor6D.Part0 = u2.PrimaryPart;
                Motor6D.Part1 = child;
                Motor6D.C0 = CFrame.new(0, 0, v13);
                table.insert(v11, Motor6D);
                v13 = v13 + 2;
            end;

            local u14 = game.ReplicatedStorage.Resources.CloneRigEm:Clone();
            u14:SetAttribute("EmoteProperty", true);
            table.insert(p8, u14);
            table.insert(v11, u14);
            game.Debris:AddItem(u14, 20);
            u14.Parent = u2;
            u14.Name = "DUALEMOTECLONE";
            u14.PrimaryPart.Anchored = true;
            u14.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;

            local function u15() -- Line: 73
                -- upvalues: u14 (copy)
                for _, descendant in pairs(u14:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight") then
                        descendant:Destroy("");
                    end;

                    if descendant:IsA("BasePart") then
                        descendant.CollisionGroup = "untouchable";
                        descendant.Massless = true;
                        descendant.CanCollide = false;
                        descendant.CanTouch = false;
                        descendant.CanQuery = false;
                        descendant.Anchored = false;
                    end;
                end;
            end;

            spawn(function() -- Line: 90
                -- upvalues: u3 (ref), getFriends (ref), friendslistCache (ref), u14 (copy), u15 (copy)
                if u3 then
                    tick();
                    local v16 = getFriends(u3) or {};

                    if #v16 == 0 then
                        local function iterPageItems(u17) -- Line: 102
                            return coroutine.wrap(function() -- Line: 103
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
                            end);
                        end;

                        local FriendsAsync = game:GetService("Players"):GetFriendsAsync(u3.UserId);

                        for i, _ in coroutine.wrap(function() -- Line: 103
                            -- upvalues: FriendsAsync (copy)
                            local v19 = 1;

                            while true do
                                for _, v in ipairs(FriendsAsync:GetCurrentPage()) do
                                    coroutine.yield(v, v19);
                                end;

                                if FriendsAsync.IsFinished then
                                    return;
                                end;

                                FriendsAsync:AdvanceToNextPageAsync();
                                v19 = v19 + 1;
                            end;
                        end) do
                            table.insert(v16, i.Id);
                        end;

                        if #v16 > 0 then
                            friendslistCache[u3] = v16;
                        end;
                    end;

                    if #v16 > 0 then
                        local v20 = v16[math.random(1, #v16)];
                        local HumanoidDescriptionFromUserId = game.Players:GetHumanoidDescriptionFromUserId(v20);
                        u14.Humanoid:ApplyDescription(HumanoidDescriptionFromUserId);
                    end;

                    u15();
                end;
            end);
            local Weld = Instance.new("Weld");
            Weld.Part0 = u2.PrimaryPart;
            Weld.Part1 = u14.PrimaryPart;
            Weld.Parent = u14.PrimaryPart;
            table.insert(v11, Weld);

            for i = 1, 2 do
                local v21 = props.RockNew:Clone();
                table.insert(v11, v21);
                v21.Name = "Rock";
                v21:SetAttribute("EmoteProperty", true);
                table.insert(p8, v21);

                if i == 1 then
                    v21.Parent = u14.PrimaryPart;
                else
                    v21.Parent = u14["Right Arm"];
                end;

                local Motor6D = Instance.new("Motor6D");
                Motor6D:SetAttribute("EmoteProperty", true);
                table.insert(p8, Motor6D);
                table.insert(v11, Motor6D);
                Motor6D.Parent = v21.Parent;
                Motor6D.Part0 = v21.Parent;
                Motor6D.Part1 = v21;
                Motor6D.C0 = CFrame.new(0, v21.Parent == u14["Right Arm"] and -1 or false, 0);
                local _ = i;
            end;

            local Animation = Instance.new("Animation");
            game.Debris:AddItem(Animation, 20);
            Animation.AnimationId = "rbxassetid://133729834760596";
            local u22 = u14.Humanoid:LoadAnimation(Animation);
            u22:Play();

            if typeof(u9) == "Instance" then
                task.spawn(function() -- Line: 176
                    -- upvalues: u14 (copy), u22 (copy), u9 (copy)
                    while u14.Parent and (u22.IsPlaying and u9.IsPlaying) do
                        if math.abs(u22.TimePosition - u9.TimePosition) > 0.05 then
                            u22.TimePosition = u9.TimePosition;
                        end;

                        if u22.Speed ~= u9.Speed then
                            u22:AdjustSpeed(u9.Speed);
                        end;

                        task.wait(0.1);
                    end;
                end);
            end;

            table.insert(p8, shared.cfolder({
                Name = "RootAnchor",
                Parent = u2
            }, 20));
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "DestroyEmoteData",
                Table = v11,
                Char = u2
            });
        end
    };
end;