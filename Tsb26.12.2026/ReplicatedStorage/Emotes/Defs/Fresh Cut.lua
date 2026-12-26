-- ModuleScript: Fresh Cut
-- Path: ReplicatedStorage/Emotes/Defs/Fresh Cut

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Fix = true,
        Looped = true,
        Tag = "barber1",
        Animation = 17106466215,
        AnimationTwo = 17106475377,
        Stun = "Freeze",

        Startup = function(p8, p9, p10, p11) -- Line: 5, Name: Startup
            -- upvalues: u4 (copy), ogsfx (copy), u2 (copy), props (copy)
            if u4 then
                return;
            end;

            ogsfx({
                SoundId = "rbxassetid://17106578615",
                Volume = 1,
                Parent = u2.PrimaryPart
            }):Play();
            local v12 = props.CHAIRBASE:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.Handle = v12;
            local Handle = v12.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v12.Name = "CHAIRBASE";
            Handle.Part0 = u2.PrimaryPart;
            Handle.Part1 = v12;
            Handle.Parent = u2.PrimaryPart;
            v12.Parent = u2;
            local v13 = props.Clipper:Clone();
            v13:SetAttribute("EmoteProperty", true);
            table.insert(p8, v13);
            p10.Handle = v13;
            local Handle2 = v13.Handle;
            Handle2:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle2);
            p10.md = Handle2;
            v13.Name = "Clipper";
            Handle2.Part0 = u2["Right Arm"];
            Handle2.Part1 = v13;
            Handle2.Parent = u2["Right Arm"];
            v13.Parent = u2;
        end,

        Dual = {
            DoBoth = false,
            NoRotate = 0,
            Freeze = false,
            Attach = true,
            RotateCheck = true,

            Callback = function(u14, u15, p16, p17) -- Line: 39, Name: Callback
                -- upvalues: cs (copy), u4 (copy), u3 (copy), ogsfx (copy)
                if p16.done then
                    return;
                end;

                p16.done = true;
                local shared_cfolder_ret = shared.cfolder({
                    Name = "RootAnchor"
                });
                shared_cfolder_ret.Parent = u14;
                table.insert(p16, shared_cfolder_ret);
                cs:AddTag(shared_cfolder_ret, "RemoveOnLeave" .. (u4 or (u3 or u14)).Name);
                local u18 = {};
                local u19 = {};

                for _, v in pairs({ u14 }) do
                    table.insert(u18, v.DescendantAdded:connect(function(p20) -- Line: 56
                        -- upvalues: u19 (copy)
                        if p20:IsA("BasePart") then
                            p20.CollisionGroup = "nocol";
                            table.insert(u19, p20);
                        end;
                    end));

                    for _, descendant in pairs(v:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.CollisionGroup = "nocol";
                            table.insert(u19, descendant);
                        end;
                    end;
                end;

                shared_cfolder_ret:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 71
                    -- upvalues: shared_cfolder_ret (copy), u18 (copy), u19 (copy)
                    if not shared_cfolder_ret.Parent then
                        for _, v in pairs(u18) do
                            v:Disconnect();
                        end;

                        for _, v in pairs(u19) do
                            v.CollisionGroup = "playercol";
                        end;
                    end;
                end);
                cs:AddTag(shared_cfolder_ret, u15.Name .. "barber");
                ogsfx({
                    SoundId = "rbxassetid://17106662871",
                    TimePosition = 0.15,
                    Volume = 0.5,
                    Parent = u14.Head
                }):Resume();
                local AnimationPlayer = require(u14.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function u22(p21) -- Line: 93
                    -- upvalues: AnimationPlayer (copy), u14 (copy)
                    return AnimationPlayer.playAnimation(u14:FindFirstChild("Humanoid"), p21);
                end;

                local AnimationPlayer2 = require(u15.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function u24(p23) -- Line: 101
                    -- upvalues: AnimationPlayer2 (copy), u15 (copy)
                    return AnimationPlayer2.playAnimation(u15:FindFirstChild("Humanoid"), p23);
                end;

                local u25 = u24(17106475377);
                u25.Priority = Enum.AnimationPriority.Action4;
                u25:AdjustWeight(1);
                u25:Play(0);
                table.insert(p16, u25);
                u24(17106466215):AdjustWeight(0.001);
                u22(17106466215):AdjustWeight(0.001);
                local u26 = false;
                table.insert(p16, u25.Stopped:Once(function() -- Line: 115
                    -- upvalues: u24 (copy), u22 (copy), u26 (ref)
                    u24(17106466215):Stop(0);
                    u22(17106466215):Stop(0);
                    u26 = true;
                end));
                task.delay(9.3, function() -- Line: 121
                    -- upvalues: u26 (ref), u25 (copy), u14 (copy)
                    if u26 or not u25.IsPlaying then
                        return;
                    end;

                    for _, descendant in pairs(u14:GetDescendants()) do
                        if descendant:IsA("Accessory") and descendant:FindFirstChild("HairAttachment", true) then
                            descendant:Destroy();
                        end;
                    end;

                    local Children = game.ReplicatedStorage.Emotes.Hairs:GetChildren();
                    local v27 = Children[math.random(#Children)]:Clone();
                    u14.Humanoid:AddAccessory(v27);
                end);
                local v28 = u22(17106484670);
                v28.Priority = Enum.AnimationPriority.Action4;
                v28:AdjustWeight(1);
                v28:Play(0);
                table.insert(p16, v28);
                game.ReplicatedStorage.Replication:FireAllClients({
                    Effect = "Smooth Grab",
                    Flat = true,
                    CanBypass = true,
                    NoLook = true,
                    Hit = u14,
                    StartOffset = u14.PrimaryPart.CFrame,
                    From = u15.PrimaryPart,
                    Offset = CFrame.new(-3, 0, 0),
                    Anchor = shared_cfolder_ret
                });
            end
        },
        Keyframes = {
            freeze = function(p29, p30, p31) -- Line: 155
                p31:AdjustSpeed(0);
            end
        }
    };
end;