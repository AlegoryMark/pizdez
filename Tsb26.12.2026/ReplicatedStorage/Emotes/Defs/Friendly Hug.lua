-- ModuleScript: Friendly Hug
-- Path: ReplicatedStorage/Emotes/Defs/Friendly Hug

-- Decompiled with Potassium's decompiler.

return function(p1, p2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;

    return {
        HideWeapon = true,
        Fix = true,
        Looped = true,
        Tag = "hug1",
        Animation = 17097627771,
        AnimationTwo = 17097651485,
        Stun = "Freeze",

        Startup = function(p8, p9, p10, p11) -- Line: 5, Name: Startup
            -- upvalues: u4 (copy)
            if u4 then
            end;
        end,

        Sounds = { {
                SoundId = "rbxassetid://17097669113",
                Volume = 1
            } },
        Dual = {
            DoBoth = false,
            NoRotate = 0,
            Freeze = false,
            Attach = true,
            RotateCheck = true,

            Callback = function(u12, u13, p14, p15) -- Line: 24, Name: Callback
                -- upvalues: cs (copy), u4 (copy), u3 (copy), ogsfx (copy)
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
                local u16 = {};
                local u17 = {};

                for _, v in pairs({ u12 }) do
                    table.insert(u16, v.DescendantAdded:connect(function(p18) -- Line: 42
                        -- upvalues: u17 (copy)
                        if p18:IsA("BasePart") then
                            p18.CollisionGroup = "nocol";
                            table.insert(u17, p18);
                        end;
                    end));

                    for _, descendant in pairs(v:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.CollisionGroup = "nocol";
                            local u19 = descendant:GetPropertyChangedSignal("CollisionGroup"):Connect(function() -- Line: 53
                                -- upvalues: descendant (copy)
                                if descendant.CollisionGroup ~= "nocol" then
                                    descendant.CollisionGroup = "nocol";
                                end;
                            end);
                            table.insert(u16, u19);
                            task.delay(2, function() -- Line: 60
                                -- upvalues: u19 (ref)
                                if u19 then
                                    return u19:Disconnect();
                                end;
                            end);
                            table.insert(u17, descendant);
                        end;
                    end;
                end;

                shared_cfolder_ret:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 71
                    -- upvalues: shared_cfolder_ret (copy), u16 (copy), u17 (copy)
                    if not shared_cfolder_ret.Parent then
                        for _, v in pairs(u16) do
                            v:Disconnect();
                        end;

                        for _, v in pairs(u17) do
                            v.CollisionGroup = "playercol";
                        end;
                    end;
                end);
                cs:AddTag(shared_cfolder_ret, u13.Name .. "carry");
                local AnimationPlayer = require(u12.CharacterHandler:WaitForChild("AnimationPlayer"));
                local AnimationPlayer2 = require(u13.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function u21(p20) -- Line: 95
                    -- upvalues: AnimationPlayer2 (copy), u13 (copy)
                    return AnimationPlayer2.playAnimation(u13:FindFirstChild("Humanoid"), p20);
                end;

                local v22 = u21(17097648428);
                v22.Priority = Enum.AnimationPriority.Action4;
                v22:AdjustWeight(1);
                v22:Play();
                table.insert(p14, v22);
                u21(17096821069):AdjustWeight(0.01);
                table.insert(p14, v22.Stopped:Once(function() -- Line: 106
                    -- upvalues: u21 (copy)
                    u21(17097627771):Stop();
                end));
                local v24 = (function(p23) -- Line: 86
                    -- upvalues: AnimationPlayer (copy), u12 (copy)
                    return AnimationPlayer.playAnimation(u12:FindFirstChild("Humanoid"), p23);
                end)(17097651485);
                v24.Priority = Enum.AnimationPriority.Action4;
                v24:AdjustWeight(1);
                v24:Play();
                table.insert(p14, v24);
                ogsfx({
                    SoundId = "rbxassetid://17097669243",
                    Volume = 1,
                    Parent = u13.Torso
                }):Play();
                game.ReplicatedStorage.Replication:FireAllClients({
                    Effect = "Smooth Grab",
                    Flat = true,
                    CanBypass = true,
                    Hit = u12,
                    StartOffset = u12.PrimaryPart.CFrame,
                    From = u13.PrimaryPart,
                    Offset = CFrame.new(0, 0, -3),
                    Anchor = shared_cfolder_ret
                });
            end
        },
        Keyframes = {
            freeze = function(p25, p26, p27) -- Line: 136
                p27:AdjustSpeed(0);
            end
        }
    };
end;