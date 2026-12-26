-- ModuleScript: Cart Ride
-- Path: ReplicatedStorage/Emotes/Defs/Cart Ride

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;
    local props = p1.props;
    local rnum = p1.rnum;

    return {
        HideWeapon = true,
        Tag = "cartride",
        Animation = 15685170827,
        AnimationTwo = 15685307415,
        Infinite = true,
        Looped = true,
        Stun = "Freeze",

        Startup = function(p8, p9, p10, p11) -- Line: 5, Name: Startup
            -- upvalues: u4 (copy), props (copy), u2 (copy), maxdist (copy)
            if u4 then
                return;
            end;

            local v12 = props.cart:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.Handle = v12;
            local cart = v12.cart;
            cart:SetAttribute("EmoteProperty", true);
            table.insert(p8, cart);
            p10.md = cart;
            v12.Name = "cart";
            cart.Part0 = u2.PrimaryPart;
            cart.Part1 = v12;
            cart.Parent = u2.PrimaryPart;
            v12.Parent = u2;
            shared.sfx({
                SoundId = "rbxassetid://15989599068",
                Looped = true,
                Volume = 0.5,
                Parent = v12,
                RollOffMaxDistance = maxdist
            }):Play();
            local v13 = u2:FindFirstChildOfClass("ForceField");
            local v14 = (workspace:GetAttribute("GameStarted") or not workspace:GetAttribute("RankedOnes")) and true or false;

            if v13 and v13:GetAttribute("Emote") then
                v14 = false;
            end;

            if v14 then
                p10.first = 0;
                local BodyVelocity = Instance.new("BodyVelocity");
                BodyVelocity:SetAttribute("EmoteProperty", true);
                table.insert(p8, BodyVelocity);
                p10.BV = BodyVelocity;
                BodyVelocity.Name = "moveme";
                BodyVelocity.MaxForce = Vector3.new(40000, 0, 40000);
                BodyVelocity:SetAttribute("Speed", 6);
                BodyVelocity:SetAttribute("Goto", 6);
                BodyVelocity:SetAttribute("RayCheck", true);
                BodyVelocity:SetAttribute("End", 1);
                BodyVelocity:SetAttribute("Fallout", 0.995);
                BodyVelocity.Parent = u2.PrimaryPart;
            end;
        end,

        Dual = {
            DoBoth = false,
            NoRotate = 0,
            Freeze = false,
            Attach = true,
            RotateCheck = true,

            Callback = function(u15, p16, p17, p18) -- Line: 54, Name: Callback
                -- upvalues: cs (copy), u4 (copy), u3 (copy)
                if p17.done then
                    return;
                end;

                p17.done = true;
                local shared_cfolder_ret = shared.cfolder({
                    Name = "RootAnchor"
                });
                shared_cfolder_ret.Parent = u15;
                table.insert(p17, shared_cfolder_ret);
                cs:AddTag(shared_cfolder_ret, "RemoveOnLeave" .. (u4 or (u3 or u15)).Name);
                local u19 = {};
                local u20 = {};

                for _, v in pairs({ u15 }) do
                    table.insert(u19, v.DescendantAdded:connect(function(p21) -- Line: 71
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

                shared_cfolder_ret:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 86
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
                cs:AddTag(shared_cfolder_ret, p16.Name .. "cartride");
                local AnimationPlayer = require(u15.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function v23(p22) -- Line: 101
                    -- upvalues: AnimationPlayer (copy), u15 (copy)
                    return AnimationPlayer.playAnimation(u15:FindFirstChild("Humanoid"), p22);
                end;

                local v24 = v23(15685170827);
                v24.Priority = Enum.AnimationPriority.Core;
                v24:AdjustWeight(0.001);
                table.insert(p17, v24);
                local v25 = v23(15685307415);
                v25.Priority = Enum.AnimationPriority.Action4;
                v25:AdjustWeight(1);
                v25:Play();
                table.insert(p17, v25);
                game.ReplicatedStorage.Replication:FireAllClients({
                    Effect = "Smooth Grab",
                    CanBypass = true,
                    NoLook = true,
                    Hit = u15,
                    From = p16.PrimaryPart,
                    Offset = CFrame.new(0, 0, 0),
                    Anchor = shared_cfolder_ret
                });
            end
        },
        Keyframes = {
            clap = function(p26) -- Line: 129
                -- upvalues: u4 (copy), ogsfx (copy), u2 (copy), cs (copy), rnum (copy)
                if u4 then
                    return;
                end;

                ogsfx({
                    SoundId = "rbxassetid://15685183097",
                    Volume = 1,
                    Parent = u2.Torso
                }):Play();

                if p26.first == 0 then
                    p26.first = p26.first + 1;

                    return;
                end;

                local Tagged = cs:GetTagged(u2.Name .. "cartride");

                if #Tagged > 0 then
                    ogsfx({
                        SoundId = "rbxassetid://15685183294",
                        Volume = 1,
                        Parent = Tagged[1].Parent.Torso
                    }):Play();
                end;

                if p26.BV and p26.BV.Parent then
                    local BV = p26.BV;
                    BV:SetAttribute("Goto", 12);
                    BV:SetAttribute("Speed", 45 + rnum(-0.01, 0.01));
                end;
            end
        }
    };
end;