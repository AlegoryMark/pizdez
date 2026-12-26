-- ModuleScript: Dance
-- Path: ReplicatedStorage/Emotes/Defs/Dance

-- Decompiled with Potassium's decompiler.

return function(p1, p2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;

    return {
        HideWeapon = true,
        Fix = true,
        Looped = true,
        Tag = "dance1",
        Animation = 17096821069,
        AnimationTwo = 17096829509,
        Stun = "Freeze",

        Startup = function(p8, p9, p10, p11) -- Line: 5, Name: Startup
            -- upvalues: u4 (copy)
            if u4 then
            end;
        end,

        Dual = {
            DoBoth = false,
            NoRotate = 0,
            Freeze = false,
            Attach = true,
            RotateCheck = true,

            Callback = function(u12, u13, p14, p15) -- Line: 17, Name: Callback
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
                    table.insert(u16, v.DescendantAdded:connect(function(p18) -- Line: 34
                        -- upvalues: u17 (copy)
                        if p18:IsA("BasePart") then
                            p18.CollisionGroup = "nocol";
                            table.insert(u17, p18);
                        end;
                    end));

                    for _, descendant in pairs(v:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.CollisionGroup = "nocol";
                            table.insert(u17, descendant);
                        end;
                    end;
                end;

                shared_cfolder_ret:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 49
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
                ogsfx({
                    SoundId = "rbxassetid://17096532969",
                    Looped = true,
                    Volume = 0.5,
                    Parent = u13.PrimaryPart
                }):Play();
                local AnimationPlayer = require(u12.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function v20(p19) -- Line: 71
                    -- upvalues: AnimationPlayer (copy), u12 (copy)
                    return AnimationPlayer.playAnimation(u12:FindFirstChild("Humanoid"), p19);
                end;

                local AnimationPlayer2 = require(u13.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function u22(p21) -- Line: 79
                    -- upvalues: AnimationPlayer2 (copy), u13 (copy)
                    return AnimationPlayer2.playAnimation(u13:FindFirstChild("Humanoid"), p21);
                end;

                local v23 = u22(17096828632);
                v23.Priority = Enum.AnimationPriority.Action4;
                v23:AdjustWeight(1);
                v23:Play();
                table.insert(p14, v23);
                v20(17096821069):AdjustWeight(0.01);
                u22(17096821069):AdjustWeight(0.01);
                table.insert(p14, v23.Stopped:Once(function() -- Line: 91
                    -- upvalues: u22 (copy)
                    u22(17096821069):Stop(0);
                end));
                local v24 = v20(17096829509);
                v24.Priority = Enum.AnimationPriority.Action4;
                v24:AdjustWeight(1);
                v24:Play();
                table.insert(p14, v24);
                ogsfx({
                    SoundId = "rbxassetid://17096893930",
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
        }
    };
end;