-- ModuleScript: Headbop
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Headbop

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local RunService = game:GetService("RunService");
    local ContentProvider = game:GetService("ContentProvider");
    local u2 = {};
    local u3 = {};

    local function sanitize(p4) -- Line: 8
        for _, descendant in ipairs(p4:GetDescendants()) do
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

        local v5 = p4:FindFirstChildOfClass("Humanoid");
        v5.EvaluateStateMachine = false;
        v5.AutoRotate = false;
        v5.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;

        if not v5:FindFirstChildOfClass("Animator") then
            Instance.new("Animator", v5);
        end;

        p4.PrimaryPart = p4:FindFirstChild("HumanoidRootPart");
        p4.PrimaryPart.Anchored = true;

        return p4;
    end;

    local function preparePacket(u6) -- Line: 29
        -- upvalues: u2 (copy), script (copy), sanitize (copy), ContentProvider (copy)
        if u2[u6] then
            return u2[u6];
        end;

        local Headbop = script.RealAssets.Headbop;
        local u7 = {
            ready = false,
            claimed = false,
            models = {},
            tracks = {},
            parts = {}
        };
        u2[u6] = u7;
        local Folder = Instance.new("Folder");
        Folder.Name = "HeadbopPrepared_" .. u6.Name;
        Folder.Parent = workspace.Thrown;
        u7.folder = Folder;

        local function dispose() -- Line: 40
            -- upvalues: u7 (copy), Folder (copy), u2 (ref), u6 (copy)
            if u7.claimed or u7.canceled then
                return;
            end;

            u7.canceled = true;

            for _, v in ipairs(u7.tracks) do
                v:Stop(0);
                v:Destroy();
            end;

            Folder:Destroy();
            u2[u6] = nil;

            if u7.connection then
                u7.connection:Disconnect();
            end;
        end;

        u7.connection = u6.AncestryChanged:Connect(function() -- Line: 55
            -- upvalues: u6 (copy), dispose (copy)
            if not u6.Parent then
                dispose();
            end;
        end);
        task.spawn(function() -- Line: 60
            -- upvalues: u6 (copy), u7 (copy), sanitize (ref), Folder (copy), Headbop (copy), ContentProvider (ref), dispose (copy)
            if not pcall(function() -- Line: 61
                -- upvalues: u6 (ref), u7 (ref), sanitize (ref), Folder (ref), Headbop (ref), ContentProvider (ref)
                for i = 1, 3 do
                    local v8 = u6:WaitForChild("Friend" .. i, 5);

                    if u7.canceled then
                        return;
                    end;

                    assert(v8, "Friend template unavailable");
                    local v9 = os.clock() + 10;
                    local v10 = i;

                    while not u7.canceled and os.clock() < v9 do
                        local Attribute = v8:GetAttribute("HeadbopPartCount");
                        local v11 = 0;

                        for _, descendant in ipairs(v8:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                v11 = v11 + 1;
                            end;
                        end;

                        if Attribute and (Attribute <= v11 and (v8:FindFirstChildOfClass("Humanoid") and v8:FindFirstChild("HumanoidRootPart"))) then
                            break;
                        end;

                        task.wait(0.025);
                    end;

                    if u7.canceled then
                        return;
                    end;

                    local v12 = v8:FindFirstChildOfClass("Humanoid") and v8:FindFirstChild("HumanoidRootPart");
                    assert(v12, "Friend hierarchy unavailable");
                    local v13 = sanitize(v8:Clone());

                    for _, descendant in ipairs(v13:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            u7.parts[descendant] = descendant.Transparency;
                            descendant.Transparency = 1;
                        end;
                    end;

                    v13:PivotTo(CFrame.new(0, -1000, 0));
                    v13.Parent = Folder;
                    u7.models[v10] = v13;
                    local v14 = v13.Humanoid.Animator:LoadAnimation(Headbop["FriendAnimation" .. v10]);
                    v14.Priority = Enum.AnimationPriority.Action4;
                    v14.Looped = true;
                    v14:Play(0, 1, 0);
                    u7.tracks[v10] = v14;
                end;

                task.spawn(function() -- Line: 101
                    -- upvalues: ContentProvider (ref), Folder (ref)
                    pcall(ContentProvider.PreloadAsync, ContentProvider, { Folder });
                end);
                local v15 = os.clock() + 10;

                while not (u7.canceled or (os.clock() >= v15 or u7.tracks[1].Length > 0 and (u7.tracks[2].Length > 0 and u7.tracks[3].Length > 0))) do
                    task.wait(0.025);
                end;

                if not u7.canceled then
                    u7.ready = true;
                end;
            end) then
                dispose();
            end;
        end);

        return u7;
    end;

    local function leadTrack(p16) -- Line: 122
        for _, v in ipairs(p16:GetPlayingAnimationTracks()) do
            if (v.Animation and v.Animation.AnimationId) == "rbxassetid://114106233620129" then
                return v;
            end;
        end;
    end;

    return {
        CanRotate = true,

        StartupFunction = function(p17) -- Line: 133, Name: StartupFunction
            -- upvalues: u3 (copy), script (copy), RunService (copy), leadTrack (copy), preparePacket (copy), u2 (copy)
            local Bind = p17.Bind;
            local Char = p17.Char;

            if not (Bind and (not u3[Bind] and Bind.Parent == Char)) then
                return;
            end;

            u3[Bind] = true;
            local u18;

            if Char then
                u18 = Char:FindFirstChildOfClass("Humanoid");
            else
                u18 = Char;
            end;

            local u19;

            if Char then
                u19 = Char:FindFirstChild("HumanoidRootPart");
            else
                u19 = Char;
            end;

            if u18 and u19 then
                task.spawn(function() -- Line: 145
                    -- upvalues: Char (copy), script (ref), u19 (copy), u3 (ref), Bind (copy), u18 (copy), RunService (ref), leadTrack (ref), preparePacket (ref), u2 (ref)
                    local u20 = false;
                    local u21 = false;
                    local u22 = {};
                    local u23 = {};
                    local Folder = Instance.new("Folder");
                    Folder.Name = "HeadbopFriends_" .. Char.Name;
                    Folder.Parent = workspace.Thrown;
                    local u24 = script.RealAssets.Headbop.Sound:Clone();
                    u24.Name = "HeadbopAudio";
                    u24.Looped = true;
                    u24.Parent = Char:FindFirstChild("Torso") or u19;

                    local function stop() -- Line: 153
                        -- upvalues: u20 (ref), u23 (copy), u22 (ref), Folder (ref), u24 (copy), u3 (ref), Bind (ref)
                        if u20 then
                            return;
                        end;

                        u20 = true;

                        for _, v in ipairs(u23) do
                            v:Disconnect();
                        end;

                        for _, v in ipairs(u22) do
                            v:Stop(0);
                            v:Destroy();
                        end;

                        Folder:Destroy();
                        u24:Destroy();
                        u3[Bind] = nil;
                    end;

                    table.insert(u23, Bind.Destroying:Connect(stop));
                    table.insert(u23, Bind.AncestryChanged:Connect(function() -- Line: 170
                        -- upvalues: Bind (ref), Char (ref), stop (copy)
                        if Bind.Parent ~= Char or not Char.Parent then
                            stop();
                        end;
                    end));
                    table.insert(u23, Char.Destroying:Connect(stop));
                    table.insert(u23, u18.Died:Connect(stop));
                    local u25 = nil;
                    local u26 = false;
                    table.insert(u23, RunService.Heartbeat:Connect(function() -- Line: 178
                        -- upvalues: u20 (ref), Bind (ref), Char (ref), u18 (ref), stop (copy), u25 (ref), leadTrack (ref), u24 (copy), u26 (ref)
                        if u20 then
                            return;
                        end;

                        if Bind.Parent ~= Char or (not Char.Parent or u18.Health <= 0) then
                            stop();

                            return;
                        end;

                        u25 = u25 and (u25.IsPlaying and u25) or leadTrack(u18);

                        if not (u25 and (u24.IsLoaded and u24.TimeLength > 0)) then
                            return;
                        end;

                        local Attribute = Bind:GetAttribute("StartedAt");

                        if not Attribute or u25.Length <= 0 then
                            return;
                        end;

                        local v27 = u25.Length * 4;
                        local v28 = u24.TimeLength / v27;
                        local v29 = workspace:GetServerTimeNow() - Attribute;
                        local math_max_ret = math.max(0, v29);
                        local math_floor_ret = math.floor((math_max_ret - u25.TimePosition) / u25.Length + 0.5);
                        local v30 = (math.max(0, math_floor_ret) * u25.Length + u25.TimePosition) % v27 * v28;
                        u24.PlaybackSpeed = math.max(0.01, v28 * u25.Speed);

                        if u26 then
                            local math_abs_ret = math.abs(u24.TimePosition - v30);

                            if math.min(math_abs_ret, u24.TimeLength - math_abs_ret) > 0.075 then
                                u24.TimePosition = v30;
                            end;

                            return;
                        end;

                        u24.TimePosition = v30;
                        u24:Play();
                        u26 = true;
                    end));
                    local v31 = os.clock() + 30;
                    local v32;

                    while true do
                        local Avatars = Bind:FindFirstChild("Avatars");
                        v32 = Avatars and Avatars.Value;

                        if v32 and v32:FindFirstChild("Friend3") then
                            break;
                        end;

                        task.wait(0.025);

                        if u20 or v31 < os.clock() then
                            break;
                        end;
                    end;

                    if u20 or not (v32 and v32:FindFirstChild("Friend3")) then
                        return;
                    end;

                    local v33 = preparePacket(v32);
                    local v34 = os.clock() + 15;

                    while not (u20 or (v33.ready or (v33.canceled or os.clock() >= v34))) do
                        task.wait(0.025);
                    end;

                    if u20 or (v33.canceled or (not v33.ready or v33.claimed)) then
                        return;
                    end;

                    v33.claimed = true;
                    u2[v32] = nil;
                    v33.connection:Disconnect();
                    Folder:Destroy();
                    Folder = v33.folder;
                    Folder.Name = "HeadbopFriends_" .. Char.Name;
                    local models = v33.models;
                    u22 = v33.tracks;
                    local parts = v33.parts;
                    local u35 = false;
                    local u36 = nil;
                    table.insert(u23, RunService.PreAnimation:Connect(function() -- Line: 243
                        -- upvalues: u20 (ref), Bind (ref), Char (ref), u19 (ref), stop (copy), u25 (ref), leadTrack (ref), u18 (ref), u35 (ref), u36 (ref), models (copy), u22 (ref)
                        if u20 then
                            return;
                        end;

                        if Bind.Parent ~= Char or not u19.Parent then
                            stop();

                            return;
                        end;

                        u25 = u25 and (u25.IsPlaying and u25) or leadTrack(u18);

                        if not u25 then
                            return;
                        end;

                        local TimePosition = u25.TimePosition;
                        u35 = true;
                        local v37 = u36 and u36 - TimePosition > 0.5;
                        u36 = TimePosition;

                        for i, v in ipairs(models) do
                            v.HumanoidRootPart.CFrame = u19.CFrame;
                            local v38 = u22[i];

                            if v38.Length > 0 then
                                local v39 = TimePosition % v38.Length;
                                v38:AdjustSpeed(Bind:GetAttribute("Started") and u25.Speed or 0);

                                if v37 or math.abs(v38.TimePosition - v39) > 0.016666666666666666 then
                                    v38.TimePosition = v39;
                                end;
                            end;
                        end;
                    end));
                    table.insert(u23, RunService.PostSimulation:Connect(function() -- Line: 271
                        -- upvalues: u21 (ref), u35 (ref), u25 (ref), Bind (ref), parts (ref)
                        if not u21 and (u35 and (u25 and Bind:GetAttribute("Started"))) then
                            u21 = true;

                            for i, v in pairs(parts) do
                                if i.Parent then
                                    i.Transparency = v;
                                end;
                            end;
                        end;

                        for i in pairs(parts) do
                            if i.Parent then
                                i.CanCollide = false;
                            end;
                        end;
                    end));
                end);

                return;
            end;

            u3[Bind] = nil;
        end
    };
end;