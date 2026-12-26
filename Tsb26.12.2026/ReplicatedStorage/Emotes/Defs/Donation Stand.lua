-- ModuleScript: Donation Stand
-- Path: ReplicatedStorage/Emotes/Defs/Donation Stand

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, u7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;
    local ogsfx = p1.ogsfx;
    local MarketplaceService = game:GetService("MarketplaceService");
    local u8 = nil;
    u8 = {
        Idle = 130623456667594,
        IdleLooped = true,
        HideWeapon = true,
        Animation = 74387921127204,
        Stun = "Freeze",
        Cooldown = 10,
        Sounds = { {
                SoundId = "rbxassetid://87761671286755",
                Volume = 1
            } },

        IdleStarted = function(p9) -- Line: 20, Name: IdleStarted
            -- upvalues: u8 (ref)
            u8.mind.idle = true;
        end,

        Startup = function(u10, p11, u12) -- Line: 24, Name: Startup
            -- upvalues: u8 (ref), u3 (copy), props (copy), cs (copy), u4 (copy), u2 (copy), u7 (copy), ogsfx (copy), MarketplaceService (copy)
            u8.mind = u12;

            if not (u3 and require(game.ReplicatedStorage.Info).DonationStand) then
                return;
            end;

            local UserId = u3.UserId;
            local u13 = props.DonationStand:Clone();
            u13:SetAttribute("EmoteProperty", true);
            table.insert(u10, u13);
            cs:AddTag(u13, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            u13.Name = "DonationStand" .. UserId;
            u13:SetAttribute("Owner", UserId);
            local v14 = game.ServerStorage.Data:FindFirstChild((tostring(UserId)));
            u13:SetAttribute("Total", v14 and (v14:FindFirstChild("TipsReceived") and v14.TipsReceived.Value) or 0);
            local u15 = { 75311904225272, 123111820174611, 138690262926972 };
            local u16 = { 133681928347531, 76203684406818, 119137750288672 };
            local u17 = { 106126759471372, 111879403513875, 128166984177038 };

            for _, descendant in pairs(u13:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = false;
                    descendant.CanCollide = false;
                    descendant.CanTouch = false;
                    descendant.Massless = true;
                    descendant.CollisionGroup = "untouchable";
                end;
            end;

            local Weld = Instance.new("Weld");
            Weld.Part0 = u2.PrimaryPart;
            Weld.Part1 = u13.PrimaryPart;
            Weld.C0 = CFrame.new(0, -1.692, 0);
            Weld.Parent = u13.PrimaryPart;
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = { u13.Stand };

            local function v25(p18, p19, p20, p21, p22) -- Line: 54
                -- upvalues: u13 (copy), RaycastParams_new_ret (copy)
                local CFrame2 = u13.Stand.CFrame;
                local v23 = workspace:Raycast(CFrame2:PointToWorldSpace((Vector3.new(0, p19, -8))), CFrame2.LookVector * -12, RaycastParams_new_ret);
                local v24 = not v23 and -0.5 or CFrame2:PointToObjectSpace(v23.Position).Z - 0.12;
                local Part = Instance.new("Part");
                Part.Name = p18;
                Part.Size = Vector3.new(p20, p21, 0.05);
                Part.Transparency = 1;
                Part.CanCollide = false;
                Part.CanTouch = false;
                Part.Massless = true;
                Part.Anchored = false;
                Part.CastShadow = false;
                local Weld2 = Instance.new("Weld");
                Weld2.Part0 = u13.Stand;
                Weld2.Part1 = Part;
                Weld2.C0 = CFrame.new(p22 or 0, p19, v24);
                Weld2.Parent = Part;
                Part.Parent = u13;

                return Part;
            end;

            u13.Parent = workspace.Thrown;
            local u26 = v25("Board", 1.47, 4.7, 2.3, -0.12);
            local u27 = v25("Top", 3.75, 4.5, 2);
            local AnimationController = u13.AnimationController;

            local function _(p28) -- Line: 71
                -- upvalues: AnimationController (copy)
                local Animation = Instance.new("Animation");
                Animation.AnimationId = "rbxassetid://" .. p28;
                game.Debris:AddItem(Animation, 5);

                return AnimationController:LoadAnimation(Animation);
            end;

            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://" .. 100752543385017;
            game.Debris:AddItem(Animation, 5);
            local u29 = AnimationController:LoadAnimation(Animation);
            u29.Looped = true;
            local Animation2 = Instance.new("Animation");
            Animation2.AnimationId = "rbxassetid://" .. 95737901328497;
            game.Debris:AddItem(Animation2, 5);
            local v30 = AnimationController:LoadAnimation(Animation2);
            v30.Looped = false;
            v30:Play(0.1);
            v30.Stopped:Once(function() -- Line: 79
                -- upvalues: u13 (copy), u29 (copy)
                if u13.Parent then
                    u29:Play(0.2);
                end;
            end);
            u12.lt = 0;
            local u31 = {};
            local u32 = {};

            local function u38() -- Line: 87
                -- upvalues: u12 (copy), u13 (copy), u31 (copy), u7 (ref), u16 (copy), u10 (copy), u32 (copy), u17 (copy), AnimationController (copy), ogsfx (ref), u15 (copy)
                if u12.busy or not (u12.idle and (tick() - u12.lt >= 5 and u13.Parent)) then
                    return;
                end;

                local math_random_ret = math.random(3);

                while math_random_ret == u12.last do
                    math_random_ret = math.random(3);
                end;

                u12.last = math_random_ret;
                u12.busy = true;
                u12.lt = tick();
                local v33 = u31[math_random_ret];

                if not v33 then
                    v33 = u7(u16[math_random_ret]);
                    u31[math_random_ret] = v33;
                    table.insert(u10, v33);
                    v33.Priority = Enum.AnimationPriority.Action2;
                    v33.Looped = false;
                end;

                local v34 = u32[math_random_ret];

                if not v34 then
                    local v35 = u17[math_random_ret];
                    local Animation3 = Instance.new("Animation");
                    Animation3.AnimationId = "rbxassetid://" .. v35;
                    game.Debris:AddItem(Animation3, 5);
                    v34 = AnimationController:LoadAnimation(Animation3);
                    u32[math_random_ret] = v34;
                    v34.Priority = Enum.AnimationPriority.Action2;
                    v34.Looped = false;
                end;

                v33:Play(0.15);
                v34:Play(0.15);
                local v36 = ogsfx({
                    Volume = 1,
                    SoundId = "rbxassetid://" .. u15[math_random_ret],
                    Parent = u13.Stand
                });
                v36:Play();
                game.Debris:AddItem(v36, 40);
                local v37 = tick();

                while v33.IsPlaying and (u13.Parent and tick() - v37 < 20) do
                    task.wait(0.1);
                end;

                v34:Stop(0.2);
                u12.lt = tick();
                u12.busy = false;
            end;

            table.insert(u10, task.spawn(function() -- Line: 124
                -- upvalues: u13 (copy), u38 (copy)
                while u13.Parent do
                    task.wait(math.random(5, 40));
                    u38();
                end;
            end));
            shared.tipstand = shared.tipstand or {};
            shared.tipreq = shared.tipreq or {};
            shared.lasttip = shared.lasttip or {};

            local function u39() -- Line: 134
                -- upvalues: u38 (copy)
                task.spawn(u38);
            end;

            shared.tipstand[UserId] = u39;
            u13.Destroying:Once(function() -- Line: 138
                -- upvalues: UserId (copy), u39 (copy)
                if shared.tipstand[UserId] == u39 then
                    shared.tipstand[UserId] = nil;
                end;
            end);

            if not shared.tipsend then
                function shared.tipsend(u40, u41, u42) -- Line: 145
                    -- upvalues: MarketplaceService (ref)
                    if typeof(u42) ~= "number" or (typeof(u41) ~= "number" or (u42 ~= math.floor(u42) or (u42 < 10 or u42 > 5000))) then
                        return;
                    end;

                    local v43 = workspace.Thrown:FindFirstChild("DonationStand" .. u41);

                    if not v43 or u40.UserId == u41 then
                        return;
                    end;

                    if tick() - (shared.lasttip[u40.UserId] or 0) < 2 then
                        return;
                    end;

                    shared.lasttip[u40.UserId] = tick();
                    v43:SetAttribute("Tips", (v43:GetAttribute("Tips") or 0) + 1);
                    task.spawn(function() -- Line: 158
                        -- upvalues: MarketplaceService (ref), u40 (copy), u41 (copy), u42 (copy)
                        local success, result = pcall(MarketplaceService.PromptRobuxTransferAsync, MarketplaceService, u40, u41, u42);

                        if not (success and result) then
                            warn(result);

                            return;
                        end;

                        shared.tipreq[result] = { u41, u42, u40.Name };
                        task.delay(1800, function() -- Line: 162
                            -- upvalues: result (copy)
                            shared.tipreq[result] = nil;
                        end);
                    end);
                end;
            end;

            if not shared.tipbound then
                shared.tipbound = true;

                function shared.tippop(p44, p45, p46) -- Line: 173
                    -- upvalues: props (ref)
                    local v47 = workspace.Thrown:FindFirstChild("DonationStand" .. p44);

                    if not (v47 and v47:FindFirstChild("Top")) then
                        return;
                    end;

                    for _, v in pairs(game.Players:GetPlayers()) do
                        local PlayerGui = v:FindFirstChild("PlayerGui");

                        if PlayerGui then
                            local v48 = props.TipPop:Clone();
                            v48:SetAttribute("Text", tostring(p45) .. " has donated <font color=\"rgb(158, 255, 174)\">" .. utf8.char(57346) .. tostring(p46) .. "</font>!");
                            v48.Adornee = v47.Top;
                            v48.Parent = PlayerGui;
                            game.Debris:AddItem(v48, 4);
                        end;
                    end;
                end;

                pcall(function() -- Line: 189
                    -- upvalues: MarketplaceService (ref)
                    MarketplaceService:BindReceiptHandler(Enum.ReceiptType.RobuxTransferReceiver, function(p49) -- Line: 190
                        local v50 = shared.tipreq[p49.TransferRequestId];
                        local v51 = v50 and v50[1] or p49.PlayerId;
                        shared.tipreq[p49.TransferRequestId] = nil;
                        local v52;

                        if v50 then
                            v52 = game.ServerStorage.Data:FindFirstChild((tostring(v51)));
                        else
                            v52 = v50;
                        end;

                        if v52 and v52:FindFirstChild("TipsReceived") then
                            local TipsReceived = v52.TipsReceived;
                            TipsReceived.Value = TipsReceived.Value + v50[2];
                            local v53 = workspace.Thrown:FindFirstChild("DonationStand" .. v51);

                            if v53 then
                                v53:SetAttribute("Total", v52.TipsReceived.Value);
                            end;
                        end;

                        if v50 and shared.tippop then
                            shared.tippop(v51, v50[3], v50[2]);
                        end;

                        local v54 = shared.tipstand[v51];

                        if v54 then
                            v54();
                        end;

                        return Enum.ReceiptDecision.Processed;
                    end);
                    MarketplaceService:BindReceiptHandler(Enum.ReceiptType.RobuxTransferSender, function(p55) -- Line: 211
                        return Enum.ReceiptDecision.Processed;
                    end);
                end);
                game.Players.PlayerRemoving:Connect(function(p56) -- Line: 215
                    shared.lasttip[p56.UserId] = nil;
                end);
            end;

            local function u60(p57) -- Line: 220
                -- upvalues: u13 (copy), props (ref), u26 (copy), u27 (copy), UserId (copy), u10 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref)
                local PlayerGui = p57:FindFirstChild("PlayerGui");

                if not (PlayerGui and u13.Parent) then
                    return;
                end;

                for _, v in pairs({
                    { props.TipBoard, "TipBoard", u26 },
                    { props.TipSign, "TipSign", u27 }
                }) do
                    local v58 = PlayerGui:FindFirstChild(v[2] .. UserId);

                    if v58 and v58.Adornee ~= v[3] then
                        v58:Destroy();
                        v58 = nil;
                    end;

                    if not v58 then
                        local v59 = v[1]:Clone();
                        v59:SetAttribute("EmoteProperty", true);
                        table.insert(u10, v59);
                        cs:AddTag(v59, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                        v59.Name = v[2] .. UserId;
                        v59:SetAttribute("Owner", UserId);
                        v59.Adornee = v[3];
                        v59.Parent = PlayerGui;
                    end;
                end;
            end;

            table.insert(u10, task.spawn(function() -- Line: 240
                -- upvalues: u13 (copy), u60 (copy)
                while u13.Parent do
                    for _, v in pairs(game.Players:GetPlayers()) do
                        pcall(u60, v);
                    end;

                    task.wait(1);
                end;
            end));
        end
    };

    return u8;
end;