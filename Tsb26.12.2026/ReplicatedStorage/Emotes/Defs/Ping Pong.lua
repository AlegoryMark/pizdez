-- ModuleScript: Ping Pong
-- Path: ReplicatedStorage/Emotes/Defs/Ping Pong

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Fix = true,
        Looped = true,
        Tag = "pingpong1",
        Animation = 17108345170,
        AnimationTwo = 17108399691,
        Stun = "Freeze",

        Startup = function(p8, p9, p10, p11) -- Line: 5, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v12 = props.Racket:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.Handle = v12;
            local m6d = v12.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d);
            p10.md = m6d;
            m6d.Part0 = u2["Right Arm"];
            m6d.Part1 = v12.Handle;
            m6d.Name = "Handle";
            m6d.Parent = u2["Right Arm"];
            v12.Parent = u2;
        end,

        Dual = {
            DoBoth = false,
            NoRotate = 0,
            Attach = true,
            RotateCheck = true,

            Callback = function(u13, u14, p15, p16, p17) -- Line: 20, Name: Callback
                -- upvalues: cs (copy), u4 (copy), u3 (copy), props (copy), ogsfx (copy), maxdist (copy)
                if p15.done then
                    return;
                end;

                p15.done = true;
                local shared_cfolder_ret = shared.cfolder({
                    Name = "RootAnchor"
                });
                shared_cfolder_ret.Parent = u13;
                table.insert(p15, shared_cfolder_ret);
                cs:AddTag(shared_cfolder_ret, "RemoveOnLeave" .. (u4 or (u3 or u13)).Name);
                local v18 = props.TablePP:Clone();
                v18:SetAttribute("EmoteProperty", true);
                table.insert(p15, v18);
                p17.Handle = v18;
                v18.Name = "Table";
                cs:AddTag(v18, "RemoveOnLeave" .. u14.Name);
                local Table = v18.Table;
                Table:SetAttribute("EmoteProperty", true);
                table.insert(p15, Table);
                p17.md = Table;
                Table.Part0 = u14.PrimaryPart;
                Table.Part1 = v18;
                Table.Parent = u14.PrimaryPart;
                cs:AddTag(Table, "RemoveOnLeave" .. u14.Name);
                v18.Parent = u14;
                ogsfx({
                    SoundId = "rbxassetid://1837226630",
                    Volume = 0.5,
                    Parent = v18
                }):Play();
                local u19 = props.Ball:Clone();
                u19:SetAttribute("EmoteProperty", true);
                table.insert(p15, u19);
                p17.Handle = u19;
                cs:AddTag(u19, "RemoveOnLeave" .. u14.Name);
                local Ball = u19.Ball;
                Ball:SetAttribute("EmoteProperty", true);
                table.insert(p15, Ball);
                p17.md = Ball;
                Ball.Part0 = u14.PrimaryPart;
                Ball.Part1 = u19;
                Ball.Parent = u14.PrimaryPart;
                cs:AddTag(Ball, "RemoveOnLeave" .. u14.Name);
                u19.Parent = u14;
                local u20 = {};
                local u21 = {};

                for _, v in pairs({ u13 }) do
                    table.insert(u20, v.DescendantAdded:connect(function(p22) -- Line: 62
                        -- upvalues: u21 (copy)
                        if p22:IsA("BasePart") then
                            p22.CollisionGroup = "nocol";
                            table.insert(u21, p22);
                        end;
                    end));

                    for _, descendant in pairs(v:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.CollisionGroup = "nocol";
                            table.insert(u21, descendant);
                        end;
                    end;
                end;

                shared_cfolder_ret:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 77
                    -- upvalues: shared_cfolder_ret (copy), u20 (copy), u21 (copy)
                    if not shared_cfolder_ret.Parent then
                        for _, v in pairs(u20) do
                            v:Disconnect();
                        end;

                        for _, v in pairs(u21) do
                            v.CollisionGroup = "playercol";
                        end;
                    end;
                end);
                cs:AddTag(shared_cfolder_ret, u14.Name .. "barber");
                local AnimationPlayer = require(u13.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function u24(p23) -- Line: 92
                    -- upvalues: AnimationPlayer (copy), u13 (copy)
                    return AnimationPlayer.playAnimation(u13:FindFirstChild("Humanoid"), p23);
                end;

                local AnimationPlayer2 = require(u14.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function u26(p25) -- Line: 100
                    -- upvalues: AnimationPlayer2 (copy), u14 (copy)
                    return AnimationPlayer2.playAnimation(u14:FindFirstChild("Humanoid"), p25);
                end;

                local v27 = u26(17108522793);
                local u28 = 1;
                local MarkerReachedSignal = v27:GetMarkerReachedSignal("clap");
                table.insert(p15, MarkerReachedSignal:Connect(function() -- Line: 107
                    -- upvalues: u19 (copy), maxdist (ref), u28 (ref), u26 (copy), u24 (copy)
                    shared.sfx({
                        Volume = 0.75,
                        SoundId = ({ "rbxassetid://17108510911", "rbxassetid://17108511010", "rbxassetid://17108511153" })[math.random(1, 3)],
                        Parent = u19,
                        RollOffMaxDistance = maxdist
                    }):Play();
                    u28 = math.clamp(u28 + 0.005, 1, 10);
                    u26(17108522793):AdjustSpeed(u28);
                    u24(17108399691):AdjustSpeed(u28);
                end));
                v27.Priority = Enum.AnimationPriority.Action4;
                v27:AdjustWeight(1);
                v27:Play(0);
                table.insert(p15, v27);
                u26(17108345170):AdjustWeight(0.001);
                u24(17108345170):AdjustWeight(0.001);
                local v29 = u24(17108399691);
                v29.Priority = Enum.AnimationPriority.Action4;
                v29:AdjustWeight(1);
                v29:Play(0);
                table.insert(p15, v29);
                game.ReplicatedStorage.Replication:FireAllClients({
                    Effect = "Smooth Grab",
                    Flat = true,
                    CanBypass = true,
                    Hit = u13,
                    StartOffset = u13.PrimaryPart.CFrame,
                    From = u14.PrimaryPart,
                    Offset = CFrame.new(0, 0, -11.304),
                    Anchor = shared_cfolder_ret
                });
            end
        }
    };
end;