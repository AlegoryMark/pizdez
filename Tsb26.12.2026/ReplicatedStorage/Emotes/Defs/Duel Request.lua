-- ModuleScript: Duel Request
-- Path: ReplicatedStorage/Emotes/Defs/Duel Request

-- Decompiled with Potassium's decompiler.

return function(p1, p2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local ts = p1.ts;

    return {
        HideWeapon = true,
        Fix = true,
        Looped = true,
        Tag = "duelreq",
        Animation = 17464923657,
        AnimationTwo = 17465871318,
        Stun = "Freeze",

        Startup = function(p8, p9, p10, p11) -- Line: 5, Name: Startup
            -- upvalues: u4 (copy)
            if u4 then
            end;
        end,

        Sounds = {
            {
                ParentTorso = true,
                Volume = 1.5,
                SoundId = u4 and "rbxassetid://17466175687" or "rbxassetid://17466175395"
            }
        },
        Keyframes = {
            freeze = function(p12, p13, p14) -- Line: 20
                p14:AdjustSpeed(0);
            end
        },
        Dual = {
            DoBoth = false,
            NoRotate = 0,
            Freeze = false,
            Attach = true,
            CallOnAccept = true,
            RotateCheck = true,

            Callback = function(u15, u16, u17, p18) -- Line: 32, Name: Callback
                -- upvalues: cs (copy), u4 (copy), u3 (copy), ts (copy)
                if u17.done then
                    return;
                end;

                u17.done = true;
                local shared_cfolder_ret = shared.cfolder({
                    Name = "RootAnchor"
                });
                shared_cfolder_ret.Parent = u15;
                table.insert(u17, shared_cfolder_ret);
                cs:AddTag(shared_cfolder_ret, "RemoveOnLeave" .. (u4 or (u3 or u15)).Name);
                local u19 = {};
                local u20 = {};

                for _, v in pairs({ u15 }) do
                    table.insert(u19, v.DescendantAdded:connect(function(p21) -- Line: 49
                        -- upvalues: u20 (copy)
                        if p21:IsA("BasePart") then
                            p21.CollisionGroup = "nocol";
                            table.insert(u20, p21);
                        end;
                    end));

                    for _, descendant in pairs(v:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.CollisionGroup = "nocol";
                            table.insert(u20, descendant);
                        end;
                    end;
                end;

                shared_cfolder_ret:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 64
                    -- upvalues: shared_cfolder_ret (copy), u19 (copy), u20 (copy)
                    if not shared_cfolder_ret.Parent then
                        for _, v in pairs(u19) do
                            v:Disconnect();
                        end;

                        for _, v in pairs(u20) do
                            v.CollisionGroup = "playercol";
                        end;
                    end;
                end);
                cs:AddTag(shared_cfolder_ret, u16.Name .. "carry");
                local AnimationPlayer = require(u15.CharacterHandler:WaitForChild("AnimationPlayer"));
                local AnimationPlayer2 = require(u16.CharacterHandler:WaitForChild("AnimationPlayer"));
                local u23 = (function(p22) -- Line: 87
                    -- upvalues: AnimationPlayer2 (copy), u16 (copy)
                    return AnimationPlayer2.playAnimation(u16:FindFirstChild("Humanoid"), p22);
                end)(17465453123);
                u23.Priority = Enum.AnimationPriority.Action4;
                u23:AdjustWeight(1);
                u23:Play();
                table.insert(u17, u23);
                task.delay(1.2, function() -- Line: 98
                    -- upvalues: u23 (copy), u15 (copy), u16 (copy)
                    if u23.IsPlaying then
                        shared.sfx({
                            SoundId = "rbxassetid://17466175248",
                            Volume = 2,
                            CFrame = CFrame.new((u15.PrimaryPart.Position + u16.PrimaryPart.Position) / 2)
                        }):Play();
                    end;
                end);
                local u25 = (function(p24) -- Line: 79
                    -- upvalues: AnimationPlayer (copy), u15 (copy)
                    return AnimationPlayer.playAnimation(u15:FindFirstChild("Humanoid"), p24);
                end)(17465871318);
                u25.Priority = Enum.AnimationPriority.Action4;
                u25:AdjustWeight(1);
                u25:Play();
                table.insert(u17, u25);
                task.delay(2.833, function() -- Line: 114
                    -- upvalues: u17 (copy), u23 (copy), u25 (copy), ts (ref)
                    local NumberValue = Instance.new("NumberValue");
                    NumberValue.Value = 1;
                    table.insert(u17, NumberValue);
                    local PropertyChangedSignal = NumberValue:GetPropertyChangedSignal("Value");
                    table.insert(u17, PropertyChangedSignal:Connect(function() -- Line: 118
                        -- upvalues: u23 (ref), NumberValue (copy), u25 (ref)
                        u23:AdjustSpeed(NumberValue.Value);
                        u25:AdjustSpeed(NumberValue.Value);
                    end));
                    ts:Create(NumberValue, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Value = 0
                    }):Play();
                end);
                game.ReplicatedStorage.Replication:FireAllClients({
                    Effect = "Smooth Grab",
                    Flat = true,
                    CanBypass = true,
                    Hit = u15,
                    StartOffset = u15.PrimaryPart.CFrame,
                    From = u16.PrimaryPart,
                    Offset = CFrame.new(0, 0, -4.5),
                    Anchor = shared_cfolder_ret
                });
            end
        }
    };
end;