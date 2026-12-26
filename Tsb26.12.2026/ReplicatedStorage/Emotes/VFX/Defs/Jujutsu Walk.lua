-- ModuleScript: Jujutsu Walk
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Jujutsu Walk

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local u2 = setmetatable({}, {
        __mode = "k"
    });

    return {
        CanRotate = true,

        StartupFunction = function(p3) -- Line: 6, Name: StartupFunction
            -- upvalues: u2 (copy), script (copy)
            local Char = p3.Char;
            local Bind = p3.Bind;
            local RunService = game:GetService("RunService");
            local TweenService = game:GetService("TweenService");

            if not (Char and (Bind and (not u2[Bind] and Bind.Parent == Char))) then
                return;
            end;

            local Attribute = Bind:GetAttribute("StartedAt");
            local Head = Char:FindFirstChild("Head");
            local HumanoidRootPart = Char:FindFirstChild("HumanoidRootPart");
            local u4 = Char:FindFirstChild("Left Arm");
            local u5 = Char:FindFirstChild("Right Arm");

            if not (Head and (HumanoidRootPart and (u4 and u5))) then
                return;
            end;

            local u6 = {
                stopped = false,
                connections = {},
                objects = {},
                hands = {},
                pending = {}
            };
            u2[Bind] = u6;
            local Folder = Instance.new("Folder");
            Folder.Name = "YujiVFX_" .. Char.Name;
            Folder.Parent = workspace:FindFirstChild("Thrown") or workspace;
            table.insert(u6.objects, Folder);

            local function alive() -- Line: 29
                -- upvalues: u6 (copy), Bind (copy), Char (copy)
                local v7 = not u6.stopped;

                if v7 then
                    if Bind.Parent == Char then
                        v7 = Char:IsDescendantOf(workspace);
                    else
                        v7 = false;
                    end;
                end;

                return v7;
            end;

            local function connect(p8, p9) -- Line: 32
                -- upvalues: u6 (copy)
                local v10 = p8:Connect(p9);
                table.insert(u6.connections, v10);

                return v10;
            end;

            local function clean() -- Line: 37
                -- upvalues: u6 (copy), u2 (ref), Bind (copy), TweenService (copy)
                if u6.stopped then
                    return;
                end;

                u6.stopped = true;
                u2[Bind] = nil;

                for _, v in ipairs(u6.connections) do
                    v:Disconnect();
                end;

                for i in pairs(u6.pending) do
                    if coroutine.status(i) == "suspended" then
                        task.cancel(i);
                    end;
                end;

                for _, v in ipairs(u6.objects) do
                    for _, descendant in ipairs(v:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                            descendant.Enabled = false;
                        elseif descendant:IsA("Beam") then
                            TweenService:Create(descendant, TweenInfo.new(0.2), {
                                Width0 = 0,
                                Width1 = 0
                            }):Play();
                        elseif descendant:IsA("BasePart") then
                            descendant.Anchored = true;
                        end;
                    end;

                    game.Debris:AddItem(v, 2);
                end;
            end;

            local v11 = Bind.AncestryChanged:Connect(function() -- Line: 64
                -- upvalues: Bind (copy), Char (copy), clean (copy)
                if Bind.Parent ~= Char then
                    clean();
                end;
            end);
            table.insert(u6.connections, v11);
            local v12 = Bind.Destroying:Connect(clean);
            table.insert(u6.connections, v12);
            local v13 = Char.Destroying:Connect(clean);
            table.insert(u6.connections, v13);
            local u14 = Char:FindFirstChildOfClass("Humanoid");

            if u14 then
                local v15 = u14.Died:Connect(clean);
                table.insert(u6.connections, v15);
            end;

            local u16 = nil;

            local function reportMovementIntent() -- Line: 77
                -- upvalues: Char (copy), u14 (copy), u6 (copy), Bind (copy), u16 (ref)
                if game.Players.LocalPlayer.Character == Char and u14 then
                    local v17 = not u6.stopped;

                    if v17 then
                        if Bind.Parent == Char then
                            v17 = Char:IsDescendantOf(workspace);
                        else
                            v17 = false;
                        end;
                    end;

                    if v17 then
                        local v18 = u14.MoveDirection.Magnitude > 0.01;

                        if v18 == u16 then
                            return;
                        end;

                        local MovementIntent = Bind:FindFirstChild("MovementIntent");

                        if MovementIntent and MovementIntent:IsA("RemoteEvent") then
                            u16 = v18;
                            MovementIntent:FireServer(v18);
                        end;
                    end;
                end;
            end;

            local v19 = RunService.PreRender:Connect(reportMovementIntent);
            table.insert(u6.connections, v19);
            reportMovementIntent();

            local function at(p20, u21) -- Line: 94
                -- upvalues: Attribute (copy), u6 (copy), Bind (copy), Char (copy)
                local v22 = workspace:GetServerTimeNow() - (Attribute or workspace:GetServerTimeNow());
                local u23 = nil;
                u23 = task.delay(math.max(0, p20 - v22), function() -- Line: 97
                    -- upvalues: u6 (ref), u23 (ref), Bind (ref), Char (ref), u21 (copy)
                    u6.pending[u23] = nil;
                    local v24 = not u6.stopped;

                    if v24 then
                        if Bind.Parent == Char then
                            v24 = Char:IsDescendantOf(workspace);
                        else
                            v24 = false;
                        end;
                    end;

                    if v24 then
                        u21();
                    end;
                end);
                u6.pending[u23] = true;
            end;

            local function horizontalRotation() -- Line: 105
                -- upvalues: HumanoidRootPart (copy)
                local v25 = HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1);

                return CFrame.lookAt(Vector3.new(0, 0, 0), (v25.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v25).Unit);
            end;

            local function gripPosition(p26, p27) -- Line: 112
                local v28 = p26:FindFirstChild(p27);

                if v28 and v28:IsA("Attachment") then
                    return v28.WorldPosition;
                end;

                return (p26.CFrame * CFrame.new(0, -p26.Size.Y / 2, 0)).Position;
            end;

            local function safePart(p29) -- Line: 119
                p29.CanCollide = false;
                p29.CanTouch = false;
                p29.CanQuery = false;
                p29.Massless = true;
            end;

            local u30 = script.RealAssets["Jujutsu Walk"];
            local u31 = u30.StartEffect:Clone();
            u31.CanCollide = false;
            u31.CanTouch = false;
            u31.CanQuery = false;
            u31.Massless = true;
            u31.Anchored = true;
            u31.CFrame = HumanoidRootPart.CFrame * (u30:GetAttribute("StartOffset") or CFrame.identity);
            u31.Parent = Folder;
            u31.Around.Enabled = false;

            local function emit(p32) -- Line: 134
                for _, descendant in ipairs(p32:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        local v33 = descendant:GetAttribute("EmitCount") or 1;

                        if shared.smartEmit then
                            shared.smartEmit(descendant, v33);
                        else
                            descendant:Emit(v33);
                        end;
                    end;
                end;
            end;

            local function hand(p34, p35, p36) -- Line: 146
                -- upvalues: u30 (copy), HumanoidRootPart (copy), Folder (copy), u6 (copy)
                local v37 = u30[p34]:Clone();
                local CursedEnergy = v37.CursedEnergy;
                local TopPart = v37.TopPart;
                local v38 = HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1);
                local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), (v38.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v38).Unit);
                local CFrame_new = CFrame.new;
                local v39 = p35:FindFirstChild(p36);
                local v40;

                if v39 and v39:IsA("Attachment") then
                    v40 = v39.WorldPosition;
                else
                    v40 = (p35.CFrame * CFrame.new(0, -p35.Size.Y / 2, 0)).Position;
                end;

                v37:PivotTo(CFrame_new(v40) * CFrame_lookAt_ret);

                for _, descendant in ipairs(v37:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.CanCollide = false;
                        descendant.CanTouch = false;
                        descendant.CanQuery = false;
                        descendant.Massless = true;
                    end;
                end;

                for _, child in ipairs(CursedEnergy.MoveThing:GetChildren()) do
                    if child:IsA("AlignPosition") or child:IsA("AlignOrientation") then
                        child.Enabled = false;
                        child.Attachment1 = nil;
                    end;
                end;

                CursedEnergy.Anchored = true;
                TopPart.Anchored = false;
                TopPart.Middle.AlignPosition.Attachment1 = CursedEnergy.Effects;
                TopPart.Middle.AlignOrientation.CFrame = CFrame_lookAt_ret;
                v37.Parent = Folder;
                table.insert(u6.hands, {
                    base = CursedEnergy,
                    top = TopPart,
                    arm = p35,
                    grip = p36
                });
            end;

            local v45 = RunService.PreRender:Connect(function() -- Line: 171
                -- upvalues: u6 (copy), Bind (copy), Char (copy), clean (copy), u31 (copy), HumanoidRootPart (copy), u30 (copy)
                local v41 = not u6.stopped;

                if v41 then
                    if Bind.Parent == Char then
                        v41 = Char:IsDescendantOf(workspace);
                    else
                        v41 = false;
                    end;
                end;

                if not v41 then
                    clean();

                    return;
                end;

                u31.CFrame = HumanoidRootPart.CFrame * (u30:GetAttribute("StartOffset") or CFrame.identity);
                local v42 = HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1);
                local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), (v42.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v42).Unit);

                for _, v in ipairs(u6.hands) do
                    local base = v.base;
                    local CFrame_new = CFrame.new;
                    local arm = v.arm;
                    local v43 = arm:FindFirstChild(v.grip);
                    local v44;

                    if v43 and v43:IsA("Attachment") then
                        v44 = v43.WorldPosition;
                    else
                        v44 = (arm.CFrame * CFrame.new(0, -arm.Size.Y / 2, 0)).Position;
                    end;

                    base.CFrame = CFrame_new(v44) * CFrame_lookAt_ret;
                    v.top.Middle.AlignOrientation.CFrame = CFrame_lookAt_ret;
                end;
            end);
            table.insert(u6.connections, v45);
            at(0.3, function() -- Line: 183
                -- upvalues: u30 (copy), Head (copy), u6 (copy), emit (copy), u31 (copy)
                local v46 = u30.HeadAttachment:Clone();
                v46.Name = "YujiHeadAttachment";
                v46.Parent = Head;
                table.insert(u6.objects, v46);
                emit(u31.First);
            end);
            at(0.5, function() -- Line: 190
                -- upvalues: u31 (copy), emit (copy), hand (copy), u4 (copy), u5 (copy)
                u31.Around.Enabled = true;
                emit(u31.Total);
                hand("Left", u4, "LeftGripAttachment");
                hand("Right", u5, "RightGripAttachment");
            end);
        end
    };
end;