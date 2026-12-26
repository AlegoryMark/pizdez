-- ModuleScript: Time Shift
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Time Shift

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local all = p1.all;
    local markerBind = p1.markerBind;
    local parent = p1.parent;
    local shake = p1.shake;
    local ts = p1.ts;

    return {
        StartupFunction = function(p2) -- Line: 5, Name: StartupFunction
            -- upvalues: script (copy), ts (copy), all (copy), parent (copy), shake (copy), markerBind (copy)
            local Char = p2.Char;
            local PrimaryPart = p2.Char.PrimaryPart;
            local targChar = p2.targChar;
            local cleanup = p2.cleanup;
            local RealAnim = p2.RealAnim;
            local u3 = script.RealAssets["Time Shift"];
            local u4 = ts;
            local v5 = {};

            for _, child in pairs(Char:GetChildren()) do
                if child:IsA("BasePart") then
                    v5[child.Name] = child.CFrame;
                end;
            end;

            local u6 = game.ReplicatedStorage.Resources.Clone_Rig:Clone();
            table.insert(cleanup, u6);
            game.Debris:AddItem(u6, 9);
            u6.Parent = workspace.Thrown;
            u6.PrimaryPart.Anchored = true;
            u6.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
            u6.Humanoid:ApplyDescription(Char.Humanoid:GetAppliedDescription());
            table.insert(all, u6);

            for _, descendant in pairs(u6:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.CollisionGroup = "untouchable";
                    descendant.Massless = true;
                    descendant.CanCollide = false;
                    descendant.CanTouch = false;
                    descendant.CanQuery = false;
                    descendant.Anchored = false;
                end;
            end;

            u6.PrimaryPart.Anchored = true;
            u6:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 1000, 0));
            task.delay(0.65, function() -- Line: 49
                -- upvalues: u6 (copy), PrimaryPart (copy)
                if u6 and u6.Parent then
                    u6:SetPrimaryPartCFrame(PrimaryPart.CFrame);
                end;
            end);
            local Animation = Instance.new("Animation");
            game.Debris:AddItem(Animation, 6);
            table.insert(cleanup, Animation);
            Animation.AnimationId = "rbxassetid://125313562401655";
            local v7 = u6.Humanoid:LoadAnimation(Animation);
            v7:Play();
            v7.TimePosition = RealAnim.TimePosition;

            local function ye(p8, p9) -- Line: 65
                -- upvalues: cleanup (copy)
                table.insert(cleanup, p8);
                game.Debris:AddItem(p8, p9);
            end;

            markerBind({
                DontDisconnectMarkers = false,
                anim = RealAnim,
                markers = {
                    MirageFade = function() -- Line: 74
                        -- upvalues: u6 (copy), u3 (copy), parent (ref), Char (copy), u4 (copy)
                        local v10 = u6;
                        local v11 = u3.RigClone:Clone();
                        game.Debris:AddItem(v11, 5);
                        v11.Parent = workspace.Thrown;

                        for _, child in v11:GetChildren() do
                            if child:IsA("BasePart") and v10:FindFirstChild((tostring(child))) then
                                child.CFrame = v10[child.Name].CFrame;
                                child.Color = Color3.fromRGB(0, 0, 0);
                                child.Material = Enum.Material.Neon;
                            end;
                        end;

                        local v12 = parent(Char, u3.Shine);
                        shared.smartEmit(v12.Shine, 7);
                        local v13 = u3.SparkleDestroy.Stars:Clone();
                        v13.Parent = v11.Head;
                        v13.Enabled = true;
                        local v14 = {
                            Size = Vector3.new(1.2, 0, 1.2),
                            CFrame = v11.Head.CFrame * CFrame.new(0, -0.6, 0)
                        };
                        local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Linear);
                        u4:Create(v11.Head, TweenInfo_new_ret, v14):Play();
                        local v15 = parent(Char, u3.InkPool);
                        v15.Splash.Enabled = true;
                        game.Debris:AddItem(v15, 7);
                        task.wait(0.25);
                        v13.Enabled = false;
                        v11.Head.Transparency = 1;

                        for _, child in v11:GetChildren() do
                            if child.Name == "Torso" or (child.Name == "Right Arm" or child.Name == "Left Arm") then
                                local v16 = {
                                    Size = Vector3.new(child.Size.X, 0, child.Size.Z),
                                    CFrame = child.CFrame * CFrame.new(0, -1, 0)
                                };
                                u4:Create(child, TweenInfo.new(0.5, Enum.EasingStyle.Linear), v16):Play();
                                local u17 = u3.SparkleDestroy.Stars:Clone();
                                u17.Parent = child;
                                u17.Enabled = true;
                                task.spawn(function() -- Line: 124
                                    -- upvalues: u17 (copy), child (copy)
                                    task.wait(0.5);
                                    u17.Enabled = false;
                                    child.Transparency = 1;
                                    task.wait(0.5);
                                    child:Destroy();
                                end);
                            end;
                        end;

                        task.wait(0.5);
                        v11.Head:Destroy();

                        for _, child in v11:GetChildren() do
                            if child.Name == "Right Leg" or child.Name == "Left Leg" then
                                local v18 = {
                                    Size = Vector3.new(child.Size.X, 0, child.Size.Z),
                                    CFrame = child.CFrame * CFrame.new(0, -1, 0)
                                };
                                u4:Create(child, TweenInfo.new(0.5, Enum.EasingStyle.Linear), v18):Play();
                                local u19 = u3.SparkleDestroy.Stars:Clone();
                                u19.Parent = child;
                                u19.Enabled = true;
                                task.spawn(function() -- Line: 149
                                    -- upvalues: u19 (copy), child (copy)
                                    task.wait(0.5);
                                    u19.Enabled = false;
                                    child.Transparency = 1;
                                    task.wait(0.5);
                                    child:Destroy();
                                end);
                            end;
                        end;

                        v15.Splash.Enabled = false;
                    end,

                    DelayedBarrage = function() -- Line: 163
                        -- upvalues: parent (ref), Char (copy), u3 (copy), cleanup (copy), shake (ref), targChar (copy)
                        local v20 = parent(Char, u3.DelayedBarrageCenter);
                        game.Debris:AddItem(v20, 10);
                        table.insert(cleanup, v20);
                        game.Debris:AddItem(v20, 7);

                        for i = 1, 5 do
                            shake({ Char, targChar }, math.random(1, 5));

                            if not (v20 and v20.Parent) then
                                return;
                            end;

                            local v21 = u3.Punches:GetChildren()[math.random(1, 3)]:Clone();
                            table.insert(cleanup, v21);
                            game.Debris:AddItem(v21, 4);
                            v21.Parent = workspace.Thrown;
                            game.Debris:AddItem(v21, 2);
                            local CFrame_lookAt = CFrame.lookAt;
                            local Position = v20.Position;
                            local v22 = math.random(-20, 20) / 10;
                            local v23 = math.random(-20, 20) / 10;
                            local v24 = math.random(-10, 10) / 10;
                            v21.CFrame = CFrame_lookAt(Position + Vector3.new(v22, v23, v24), v20.Attachment.WorldCFrame.Position);
                            local _ = i;

                            for _, descendant in v21:GetDescendants() do
                                if descendant:IsA("ParticleEmitter") then
                                    shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end;
                            end;

                            task.wait(0.06);
                        end;

                        shake({ Char, targChar }, 5, 0.35);
                    end,

                    DelayedHit = function() -- Line: 191
                        -- upvalues: targChar (copy), cleanup (copy), parent (ref), Char (copy), u3 (copy), shake (ref), u4 (copy)
                        local TimeBubble = targChar.Torso.TimeBubble;
                        TimeBubble.Constant:Destroy();
                        table.insert(cleanup, TimeBubble);
                        game.Debris:AddItem(TimeBubble, 5);
                        local v25 = parent(Char, u3.BubbleBreak);
                        shake({ Char, targChar }, 2);
                        table.insert(cleanup, v25);
                        game.Debris:AddItem(v25, 4);

                        for _, descendant in v25:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                u4:Create(descendant, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                                    TimeScale = 1
                                }):Play();
                            end;
                        end;
                    end,

                    CreateClone = function() -- Line: 212
                        -- upvalues: parent (ref), Char (copy), u3 (copy), cleanup (copy), shake (ref), targChar (copy)
                        local v26 = parent(Char, u3.CreateClone);
                        table.insert(cleanup, v26);
                        game.Debris:AddItem(v26, 7);

                        for _, descendant in v26:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        local v27 = parent(Char, u3.BarrageCenter);
                        local Position = v27.Attachment.WorldCFrame.Position;
                        table.insert(cleanup, v27);
                        game.Debris:AddItem(v27, 5);
                        local v28 = parent(Char, u3.PunchStreaks);
                        table.insert(cleanup, v28);
                        game.Debris:AddItem(v28, 5);
                        v28.Attachment.Flare.Enabled = true;
                        v28.LineThing.Enabled = true;
                        local v29 = parent(Char, u3.BloodSplats);
                        game.Debris:AddItem(v29, 6);
                        table.insert(cleanup, v29);
                        game.Debris:AddItem(v29, 5);

                        for i = 1, 23 do
                            if not (v26 and v26.Parent) then
                                break;
                            end;

                            local v30 = i % 6 + 1;
                            shared.smartEmit(v28:FindFirstChild(v30).Swipe, 1);
                            shared.smartEmit(v28:FindFirstChild(v30).Swipe2, 1);
                            shared.smartEmit(v28.Shine, 1);
                            shake({ Char, targChar }, Random.new():NextNumber(0.9, 1.35));
                            local v31 = u3.BarrageFirst:Clone();
                            v31.Parent = workspace.Thrown;
                            table.insert(cleanup, v31);
                            game.Debris:AddItem(v31, 2);
                            local CFrame_lookAt = CFrame.lookAt;
                            local Position2 = v27.Position;
                            local v32 = math.random(-20, 20) / 10;
                            local v33 = math.random(-20, 20) / 10;
                            local v34 = math.random(-10, 10) / 10;
                            v31.CFrame = CFrame_lookAt(Position2 + Vector3.new(v32, v33, v34), Position);
                            local v35 = i;

                            for _, descendant in v31:GetDescendants() do
                                if descendant:IsA("ParticleEmitter") then
                                    shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end;
                            end;

                            if v35 % 2 == 0 then
                                shared.smartEmit(v29.Blood, 1);
                            end;

                            if v35 > 6 then
                                if v35 > 14 then
                                    task.wait(0.02);
                                else
                                    task.wait(0.06);
                                end;
                            else
                                task.wait(0.08);
                            end;
                        end;

                        if not (v28 and v28.Parent) then
                            return;
                        end;

                        v28.Attachment.Flare.Enabled = false;
                        v28.LineThing.Enabled = false;
                    end,

                    Land = function() -- Line: 282
                        -- upvalues: parent (ref), Char (copy), u3 (copy), cleanup (copy)
                        local v36 = parent(Char, u3.Land);
                        table.insert(cleanup, v36);
                        game.Debris:AddItem(v36, 5);

                        for _, descendant in v36:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        local v37 = u3.ArmTrails.ArmTrail:Clone();
                        v37.Parent = Char["Left Arm"];
                        game.Debris:AddItem(v37, 2);
                        shared.smartEmit(v37.Circle.Circle, 1);
                        local v38 = u3.ArmTrails.ArmTrail:Clone();
                        v38.Parent = Char["Right Arm"];
                        game.Debris:AddItem(v38, 2);
                        shared.smartEmit(v38.Circle.Circle, 1);

                        for _, v in pairs({ v38, v37 }) do
                            table.insert(cleanup, v);
                            game.Debris:AddItem(v, 5);
                        end;

                        task.wait(1.2);

                        if not (v36 and v36.Parent) then
                            return;
                        end;

                        v37.Bottom.Stars.Enabled = false;
                        v38.Bottom.Stars.Enabled = false;
                    end,

                    EnemyFlingBack = function() -- Line: 316
                        -- upvalues: RealAnim (copy), parent (ref), Char (copy), u3 (copy), shake (ref), targChar (copy), cleanup (copy)
                        task.wait(0.35);

                        if not RealAnim.IsPlaying then
                            return;
                        end;

                        local v39 = parent(Char, u3.TimeTrap);
                        shake({ Char, targChar }, 3);
                        table.insert(cleanup, v39);
                        game.Debris:AddItem(v39, 5);

                        for _, descendant in v39:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        if not RealAnim.IsPlaying then
                            return;
                        end;

                        local v40 = u3.TimeBubble.TimeBubble:Clone();
                        table.insert(cleanup, v40);
                        game.Debris:AddItem(v40, 4);
                        v40.Parent = targChar.Torso;
                        game.Debris:AddItem(v40, 5);

                        for _, descendant in v40.Initial:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        for _, child in ipairs(v40.Constant:GetChildren()) do
                            child.Enabled = true;
                        end;

                        shared.smartEmit(v40.Constant.Circle, 1);
                    end,

                    ImpactStart = function() -- Line: 353
                        -- upvalues: parent (ref), Char (copy), u3 (copy), shake (ref), targChar (copy), cleanup (copy), PrimaryPart (copy), RealAnim (copy)
                        local u41 = parent(Char, u3.PunchThrough);
                        shake({ Char, targChar }, 4, 0.35);
                        table.insert(cleanup, u41);
                        game.Debris:AddItem(u41, 4);
                        local Thing = u41.Thing;
                        Thing:SetPrimaryPartCFrame(PrimaryPart.CFrame * Thing.Thing:GetAttribute("Offset"));

                        if not RealAnim.IsPlaying then
                            return;
                        end;

                        u41.BackMore.LensFlare.Enabled = true;

                        for _, descendant in ipairs(u41.Thing.Thing.Constant:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = true;
                            end;
                        end;

                        for _, descendant in ipairs(u41.Thing.Thing.Initial:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        task.wait(0.4);

                        if not RealAnim.IsPlaying then
                            return;
                        end;

                        task.spawn(function() -- Line: 380
                            -- upvalues: RealAnim (ref), u41 (copy)
                            for i = 1, 16 do
                                if not RealAnim.IsPlaying then
                                    return;
                                end;

                                if not u41 then
                                    return;
                                end;

                                u41.Thing:ScaleTo(i % 2 * -1 * (i / 40) + 1);
                                task.wait(0.05);
                                local _ = i;
                            end;
                        end);
                        task.wait(0.8);

                        if not RealAnim.IsPlaying then
                            return;
                        end;

                        shake({ Char, targChar }, 4, 0.1);
                        u41.BackMore.LensFlare.Enabled = false;
                        u41.Thing:ScaleTo(1);

                        for _, descendant in ipairs(u41.Thing.Thing.Constant:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;

                        for _, child in u41.Boom:GetChildren() do
                            if child:IsA("ParticleEmitter") then
                                shared.smartEmit(child, child:GetAttribute("EmitCount"));
                            end;
                        end;
                    end,

                    Roar = function() -- Line: 416
                        -- upvalues: shake (ref), Char (copy), targChar (copy), parent (ref), u3 (copy), cleanup (copy), u4 (copy), RealAnim (copy)
                        shake({ Char, targChar }, 3, 0.4);
                        local v42 = parent(Char, u3.InfernalCircle);
                        table.insert(cleanup, v42);
                        game.Debris:AddItem(v42, 4);

                        for _, descendant in v42.Ground:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        for _, descendant in v42.Constant:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = true;
                            end;
                        end;

                        v42.Constant.Beam.Enabled = true;
                        v42.Constant.Beam.Width1 = 10;
                        v42.Constant.Beam.Width0 = 5;
                        local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Linear);
                        u4:Create(v42.Constant.Beam, TweenInfo_new_ret, {
                            Width1 = 20,
                            Width0 = 10
                        }):Play();
                        task.wait(0.6);

                        if not RealAnim.IsPlaying then
                            return;
                        end;

                        local v43 = u3.FireArms.FireTrail:Clone();
                        v43.Parent = Char:FindFirstChild("Right Arm");
                        table.insert(cleanup, v43);
                        game.Debris:AddItem(v43, 4);
                        game.Debris:AddItem(v43, 2);

                        for _, child in v43.Hand:GetChildren() do
                            shared.smartEmit(child, child:GetAttribute("EmitCount"));
                        end;

                        for _, descendant in v43:GetDescendants() do
                            if descendant:IsA("Trail") then
                                descendant.Enabled = true;
                            end;
                        end;

                        task.wait(0.05);

                        if not RealAnim.IsPlaying then
                            return;
                        end;

                        local TweenInfo_new_ret2 = TweenInfo.new(0.2, Enum.EasingStyle.Linear);
                        u4:Create(v42.Constant.Beam, TweenInfo_new_ret2, {
                            Width1 = 0,
                            Width0 = 0
                        }):Play();

                        for _, descendant in v42.Constant:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;

                        task.wait(0.2);

                        if not RealAnim.IsPlaying then
                            return;
                        end;

                        v42.Constant.Beam.Enabled = false;
                        task.wait(0.35);

                        if not RealAnim.IsPlaying then
                            return;
                        end;

                        for _, descendant in v43:GetDescendants() do
                            if descendant:IsA("Trail") then
                                descendant.Enabled = false;
                            end;

                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end
                },
                sendingdata = p2,
                cleanup = cleanup
            });
        end
    };
end;