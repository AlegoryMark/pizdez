-- ModuleScript: Coin Flip
-- Path: ReplicatedStorage/Emotes/Defs/Coin Flip

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, u7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 89312876105689,
        Idle = 80515929528922,
        HideWeapon = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://113488936741360",
                ParentTorso = true,
                Volume = 1
            } },
        IdleSound = {
            SoundId = "rbxassetid://88208386008544",
            Volume = 1,
            Looped = true
        },
        End = { 102475040008268, 1.46, {
                SoundId = "rbxassetid://115365186323159",
                Volume = 1
            } },

        Startup = function(p8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: u4 (copy), u3 (copy), u2 (copy), cs (copy), props (copy), u7 (copy)
            local u11 = "emoteendstuff" .. (u4 or (u3 or u2)).Name;

            local function attach(p12, p13, p14, p15) -- Line: 17
                -- upvalues: cs (ref), u11 (copy), u2 (ref)
                local v16 = p12:Clone();
                cs:AddTag(v16, u11);
                local Motor6D = Instance.new("Motor6D");
                Motor6D.Name = p13;
                Motor6D.Part0 = p14;
                Motor6D.Part1 = v16:FindFirstChild(p13, true);
                Motor6D.C0 = p15;
                Motor6D.Parent = p14;
                cs:AddTag(Motor6D, u11);
                v16.Parent = u2;

                return v16;
            end;

            for _, v in ipairs({
                { props.CoinRightHandle, "RightHandleMain", u2["Right Arm"] }
            }) do
                local v17 = attach(v[1], v[2], v[3], CFrame.new(0, -0.775, 0));
                local v18 = v;

                for _, descendant in ipairs(v17:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        require(game.ReplicatedStorage.Emotes.EmoteHelpers).paintLikeArm(descendant, v18[3]);
                    end;
                end;
            end;

            local v19 = attach(props.CoinFlipCoin, "Cylinder.001", u2.HumanoidRootPart, CFrame.new(
                1.90626514,
                -1.44241393,
                -0.240929842,
                -0.159218013,
                8.74227766e-8,
                -0.987243652,
                0.987243652,
                0,
                -0.159218013,
                -1.39192808e-8,
                -1,
                -8.63075797e-8
            ));
            local u20 = nil;
            u20 = u2.ChildAdded:Connect(function(u21) -- Line: 43
                -- upvalues: u2 (ref), u20 (ref), u7 (ref)
                if u21.Name ~= "Freeze" then
                    return;
                end;

                task.defer(function() -- Line: 45
                    -- upvalues: u21 (copy), u2 (ref), u20 (ref), u7 (ref)
                    if u21.Parent ~= u2 or not u21:GetAttribute("EmoteEnding") then
                        return;
                    end;

                    u20:Disconnect();
                    u21:SetAttribute("Div", 3);
                    u21.Name = "Slowed";
                    local u22 = u7(102475040008268);
                    local u23 = u7(136195975083258);
                    u23.Looped = false;
                    u23.Priority = u22.Priority;
                    local HumanoidRootPart = u2.HumanoidRootPart;
                    local u24 = false;
                    local u25 = nil;
                    u25 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 58
                        -- upvalues: u21 (ref), u2 (ref), u22 (copy), u25 (ref), u23 (copy), HumanoidRootPart (copy), u24 (ref)
                        if u21.Parent ~= u2 or not u22.IsPlaying then
                            u25:Disconnect();

                            if u23.IsPlaying then
                                u23:Stop(0.15);
                            end;

                            return;
                        end;

                        local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity;
                        local Magnitude = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude;

                        if u24 then
                            if Magnitude < 0.3 then
                                u24 = false;
                            end;
                        elseif Magnitude > 1 then
                            u24 = true;
                        end;

                        if u24 then
                            if not u23.IsPlaying then
                                u23:Play(0.15);
                                u22:AdjustWeight(0.001, 0.15);
                            end;

                            if math.abs(u23.TimePosition - u22.TimePosition) > 0.05 then
                                u23.TimePosition = u22.TimePosition;
                            end;
                        elseif u23.IsPlaying then
                            u23:Stop(0.15);
                            u22:AdjustWeight(1, 0.15);
                        end;
                    end);
                end);
            end);
            v19.Destroying:Once(function() -- Line: 86
                -- upvalues: u20 (ref)
                u20:Disconnect();
            end);
            local u26 = {
                { u7(89312876105689), u7(89729203334365) },
                { u7(80515929528922), u7(111196105152853) }
            };

            for _, v in ipairs(u26) do
                v[2].Looped = v[1].Looped;
                v[2].Priority = v[1].Priority;
                table.insert(p8, v[2]);
            end;

            local HumanoidRootPart = u2.HumanoidRootPart;
            local u27 = false;
            local Folder = Instance.new("Folder");
            Folder:SetAttribute("EmoteProperty", true);
            Folder.Destroying:Connect(function() -- Line: 99, Name: stopWalkCopies
                -- upvalues: u26 (copy)
                for _, v in ipairs(u26) do
                    if v[2].IsPlaying then
                        v[2]:Stop(0.15);
                    end;
                end;
            end);
            table.insert(p8, Folder);
            local u28 = nil;
            u28 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 109
                -- upvalues: u2 (ref), u28 (ref), HumanoidRootPart (copy), u27 (ref), u26 (copy)
                if not u2.Parent then
                    u28:Disconnect();

                    return;
                end;

                local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity;
                local Magnitude = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude;

                if u27 then
                    if Magnitude < 0.3 then
                        u27 = false;
                    end;
                elseif Magnitude > 1 then
                    u27 = true;
                end;

                for _, v in ipairs(u26) do
                    local v29 = v[1];
                    local v30 = v[2];

                    if v29.IsPlaying and u27 then
                        if not v30.IsPlaying then
                            v30:Play(0.15);
                            v29:AdjustWeight(0.001, 0.15);
                        end;

                        if math.abs(v30.TimePosition - v29.TimePosition) > 0.05 then
                            v30.TimePosition = v29.TimePosition;
                        end;
                    elseif v30.IsPlaying then
                        v30:Stop(0.15);

                        if v29.IsPlaying then
                            v29:AdjustWeight(1, 0.15);
                        end;
                    end;
                end;
            end);
            table.insert(p8, u28);
        end
    };
end;