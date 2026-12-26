-- ModuleScript: Drag
-- Path: ReplicatedStorage/Emotes/Defs/Drag

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;

    return {
        HideWeapon = true,
        Fix = true,
        Tag = "drag1",
        Animation = 17120635926,
        AnimationTwo = 17120643504,
        Infinite = true,
        Looped = true,
        Stun = "Slowed",
        StunAttribute = 1.5,

        Startup = function(p8, p9, p10, p11) -- Line: 5, Name: Startup
            -- upvalues: u4 (copy), cs (copy), u2 (copy)
            if u4 then
                return;
            end;

            local shared_cfolder_ret = shared.cfolder({
                Name = "Freeze"
            });

            if not p10.stun then
                p10.stun = {};
            end;

            table.insert(p10.stun, shared_cfolder_ret);
            table.insert(p8, shared_cfolder_ret);
            shared_cfolder_ret:SetAttribute("DontInterrupt", true);
            shared_cfolder_ret:SetAttribute("NoStop", true);
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            cs:AddTag(shared_cfolder_ret, "Startupstun" .. u2.Name);
            task.delay(0, function() -- Line: 23
                -- upvalues: shared_cfolder_ret (copy), u2 (ref)
                shared_cfolder_ret.Parent = u2;
            end);
        end,

        Dual = {
            DoBoth = false,
            NoRotate = 0,
            CanRotate = 0,
            Attach = true,
            Dead = true,
            RotateCheck = true,

            Callback = function(u12, u13, p14, p15, p16) -- Line: 35, Name: Callback
                -- upvalues: cs (copy), u4 (copy), u3 (copy), ogsfx (copy)
                task.delay(0.03, function() -- Line: 36
                    -- upvalues: cs (ref), u13 (copy)
                    for _, v in pairs(cs:GetTagged("Startupstun" .. u13.Name)) do
                        game:GetService("Debris"):AddItem(v, 0);
                    end;
                end);

                if p14.done then
                    return;
                end;

                p14.done = true;
                local shared_cfolder_ret = shared.cfolder({
                    Name = "RootAnchor"
                });
                shared_cfolder_ret.Parent = u12;
                table.insert(p14, shared_cfolder_ret);
                cs:AddTag(shared_cfolder_ret, "RemoveOnLeave" .. (u4 or (u3 or u12)).Name);
                local u17 = {};
                local u18 = {};

                for _, v in pairs({ u12 }) do
                    table.insert(u17, v.DescendantAdded:connect(function(p19) -- Line: 58
                        -- upvalues: u18 (copy)
                        if p19:IsA("BasePart") then
                            p19.CollisionGroup = "nocol";
                            table.insert(u18, p19);
                        end;
                    end));

                    for _, descendant in pairs(v:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.CollisionGroup = "nocol";
                            table.insert(u18, descendant);
                        end;
                    end;
                end;

                shared_cfolder_ret:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 73
                    -- upvalues: shared_cfolder_ret (copy), u17 (copy), u18 (copy)
                    if not shared_cfolder_ret.Parent then
                        for _, v in pairs(u17) do
                            v:Disconnect();
                        end;

                        for _, v in pairs(u18) do
                            v.CollisionGroup = "playercol";
                        end;
                    end;
                end);
                cs:AddTag(shared_cfolder_ret, u13.Name .. "carry");
                local v20 = ogsfx({
                    SoundId = "rbxassetid://17120622268",
                    Looped = true,
                    Volume = 0.2,
                    Parent = u12.Torso
                });
                v20:Play();
                cs:AddTag(v20, "RemoveOnLeave" .. u12.Name);
                cs:AddTag(v20, "RemoveOnLeave" .. u13.Name);
                local AnimationPlayer = require(u12.CharacterHandler:WaitForChild("AnimationPlayer"));
                local v22 = (function(p21) -- Line: 97
                    -- upvalues: AnimationPlayer (copy), u12 (copy)
                    return AnimationPlayer.playAnimation(u12:FindFirstChild("Humanoid"), p21);
                end)(17120643504);
                v22.Priority = Enum.AnimationPriority.Action4;
                v22:AdjustWeight(1);
                v22:Play();
                table.insert(p14, v22);
                game.ReplicatedStorage.Replication:FireAllClients({
                    Effect = "Smooth Grab",
                    Flat = true,
                    CanBypass = true,
                    NoLook = true,
                    Hit = u12,
                    From = u13.PrimaryPart,
                    Offset = CFrame.new(-0.5, 0, -0.025),
                    Anchor = shared_cfolder_ret
                });
            end
        },
        Keyframes = {
            clap = function() -- Line: 122
                -- upvalues: u4 (copy), ogsfx (copy), maxdist (copy)
                if not u4 then
                    return;
                end;

                ogsfx({
                    PlaybackSpeed = 1,
                    Volume = 0.6,
                    SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                    Parent = u4["Left Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
            end
        }
    };
end;