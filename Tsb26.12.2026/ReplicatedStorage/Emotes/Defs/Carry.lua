-- ModuleScript: Carry
-- Path: ReplicatedStorage/Emotes/Defs/Carry

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;

    return {
        HideWeapon = true,
        Fix = true,
        Tag = "carry1",
        Animation = 17096486393,
        AnimationTwo = 17096487990,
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
            task.delay(0, function() -- Line: 22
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

            Callback = function(u12, u13, p14, p15, p16) -- Line: 34, Name: Callback
                -- upvalues: cs (copy), u4 (copy), u3 (copy), ogsfx (copy)
                task.delay(0.03, function() -- Line: 35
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
                    table.insert(u17, v.DescendantAdded:connect(function(p19) -- Line: 57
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

                shared_cfolder_ret:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 72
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
                ogsfx({
                    SoundId = "rbxassetid://17096532969",
                    Looped = true,
                    Volume = 0.5,
                    Parent = u13.PrimaryPart
                }):Play();
                local AnimationPlayer = require(u12.CharacterHandler:WaitForChild("AnimationPlayer"));
                local v21 = (function(p20) -- Line: 94
                    -- upvalues: AnimationPlayer (copy), u12 (copy)
                    return AnimationPlayer.playAnimation(u12:FindFirstChild("Humanoid"), p20);
                end)(17096487990);
                v21.Priority = Enum.AnimationPriority.Action4;
                v21:AdjustWeight(1);
                v21:Play();
                table.insert(p14, v21);
                game.ReplicatedStorage.Replication:FireAllClients({
                    Effect = "Smooth Grab",
                    Flat = true,
                    CanBypass = true,
                    Hit = u12,
                    From = u13.PrimaryPart,
                    Offset = CFrame.new(0, 0, -3),
                    Anchor = shared_cfolder_ret
                });
            end
        },
        Keyframes = {}
    };
end;