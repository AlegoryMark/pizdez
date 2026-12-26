-- ModuleScript: Mike Walk
-- Path: ReplicatedStorage/Emotes/Defs/Mike Walk

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, u7) -- Line: 1
    local script = p1.script;
    local ogsfx = p1.ogsfx;
    local ts = p1.ts;

    return {
        Animation = 103529875006652,
        Idle = 100277041199531,
        Looped = false,
        Ease = 0.1,
        HideWeapon = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://80737985782672",
                ParentTorso = true,
                Volume = 1,
                Looped = false
            } },

        Startup = function(u8, u9, p10, p11, u12, u13) -- Line: 15, Name: Startup
            -- upvalues: script (copy), u2 (copy), u7 (copy), ogsfx (copy), ts (copy)
            local RunService = game:GetService("RunService");
            local MikeWalk = script.VFX.RealAssets.MikeWalk;
            u9.Priority = Enum.AnimationPriority.Action4;
            local u14 = MikeWalk.Props:Clone();
            u14.Name = "MikeWalkProps";
            u14:SetAttribute("EmoteProperty", true);
            u14:SetAttribute("Phase", "Start");
            u14:SetAttribute("AccessoriesHidden", false);
            local u15 = {};

            local function hide(p16) -- Line: 25
                -- upvalues: u15 (copy)
                if p16:IsA("BasePart") and u15[p16] == nil then
                    u15[p16] = p16.Transparency;
                    p16.Transparency = 1;
                end;
            end;

            u14.Destroying:Once(function() -- Line: 31
                -- upvalues: u15 (copy)
                for i, v in pairs(u15) do
                    if i.Parent then
                        i.Transparency = v;
                    end;
                end;
            end);

            for _, v in ipairs({ "Mask", "Knife" }) do
                local v17 = MikeWalk.Joints[v]:Clone();
                local v18 = u2[v17:GetAttribute("LimbName")];
                local v19 = MikeWalk.Props[v];
                local v20 = u14[v];
                local v21 = v18.CFrame * v17.C0 * v17.C1:Inverse();
                local Descendants = v20:GetDescendants();
                table.insert(Descendants, v20);

                for _, v2 in ipairs(Descendants) do
                    if v2:IsA("BasePart") then
                        v2.CFrame = v21 * v19.CFrame:ToObjectSpace(v2.CFrame);
                        v2.Anchored = false;
                        v2.Massless = true;
                        v2.CanCollide = false;
                        v2.CanTouch = false;
                        v2.CanQuery = false;
                    end;
                end;

                v17.Part0 = v18;
                v17.Part1 = v20;
                v17:SetAttribute("EmoteProperty", true);
                v17.Parent = v18;
                table.insert(u8, v17);
            end;

            u14.Parent = u2;
            table.insert(u8, u14);
            table.insert(u8, u2.Humanoid.Died:Once(function() -- Line: 59
                -- upvalues: u12 (copy)
                u12();
            end));
            local u22 = nil;
            u22 = RunService.Heartbeat:Connect(function() -- Line: 64
                -- upvalues: u14 (copy), u2 (ref), u9 (copy), u22 (ref), u15 (copy)
                if u14.Parent ~= u2 or not u9.IsPlaying then
                    u22:Disconnect();

                    return;
                end;

                if u9.TimePosition < 0.6666666666666666 then
                    return;
                end;

                u14:SetAttribute("AccessoriesHidden", true);

                for _, descendant in ipairs(u2:GetDescendants()) do
                    if descendant:IsA("Accessory") and not descendant:GetAttribute("EmoteProperty") then
                        for _, descendant2 in ipairs(descendant:GetDescendants()) do
                            if descendant2:IsA("BasePart") and u15[descendant2] == nil then
                                u15[descendant2] = descendant2.Transparency;
                                descendant2.Transparency = 1;
                            end;
                        end;
                    end;
                end;

                u22:Disconnect();
            end);
            table.insert(u8, u22);

            if game.Players:GetPlayerFromCharacter(u2) then
                local u23 = nil;
                local AttributeChangedSignal = u14:GetAttributeChangedSignal("Phase");
                table.insert(u8, AttributeChangedSignal:Connect(function() -- Line: 86
                    -- upvalues: u14 (copy), u2 (ref), u23 (ref), u8 (copy)
                    local Attribute = u14:GetAttribute("Phase");
                    local HumanoidRootPart = u2:FindFirstChild("HumanoidRootPart");

                    if u23 or not (HumanoidRootPart and (u14.Parent == u2 and (Attribute == "StartWalking" or Attribute == "Idle"))) then
                        return;
                    end;

                    u23 = Instance.new("BodyVelocity");
                    u23.Name = "moveme";
                    u23:SetAttribute("EmoteProperty", true);
                    u23.MaxForce = Vector3.new(100000, 0, 100000);
                    u23.P = 1250;
                    u23:SetAttribute("Speed", 4.5);
                    u23:SetAttribute("Fallout", 1);
                    u23:SetAttribute("End", 0);
                    u23:SetAttribute("NoY", true);
                    u23.Parent = HumanoidRootPart;
                    table.insert(u8, u23);
                end));
            else
                local BodyVelocity = Instance.new("BodyVelocity");
                BodyVelocity.Name = "MikeWalkForward";
                BodyVelocity:SetAttribute("EmoteProperty", true);
                BodyVelocity.MaxForce = Vector3.new(100000, 0, 100000);
                BodyVelocity.P = 1250;
                BodyVelocity.Velocity = Vector3.new(0, 0, 0);
                BodyVelocity.Parent = u2.HumanoidRootPart;
                table.insert(u8, BodyVelocity);
                local u24 = nil;
                u24 = RunService.Heartbeat:Connect(function() -- Line: 112
                    -- upvalues: u2 (ref), u24 (ref), u14 (copy), BodyVelocity (copy)
                    local v25 = u2.Parent and u2:FindFirstChild("HumanoidRootPart");

                    if not v25 then
                        u24:Disconnect();

                        return;
                    end;

                    local Attribute = u14:GetAttribute("Phase");
                    local v26 = v25.CFrame.LookVector * Vector3.new(1, 0, 1);
                    BodyVelocity.Velocity = (Attribute == "StartWalking" or Attribute == "Idle") and v26.Magnitude > 0.01 and (v26.Unit * 4.5 or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
                end);
                table.insert(u8, u24);
            end;

            local u27 = nil;
            u27 = RunService.Heartbeat:Connect(function() -- Line: 125
                -- upvalues: u14 (copy), u2 (ref), u9 (copy), u27 (ref), u13 (copy)
                if u14.Parent == u2 and u9.IsPlaying then
                    if u9.Length > 0 and u9.TimePosition >= u9.Length - 0.2 then
                        u13.Name = "Freeze";
                        u14:SetAttribute("Phase", "StartWalking");
                        u27:Disconnect();
                    end;

                    return;
                end;

                u27:Disconnect();
            end);
            table.insert(u8, u27);
            table.insert(u8, u2.DescendantAdded:Connect(function(p28) -- Line: 137
                -- upvalues: u14 (copy), u2 (ref), u15 (copy)
                if u14.Parent ~= u2 or not u14:GetAttribute("AccessoriesHidden") then
                    return;
                end;

                local v29 = p28:FindFirstAncestorWhichIsA("Accessory");

                if v29 and (v29:IsDescendantOf(u2) and not (v29:GetAttribute("EmoteProperty") or (not p28:IsA("BasePart") or u15[p28] ~= nil))) then
                    u15[p28] = p28.Transparency;
                    p28.Transparency = 1;
                end;
            end));
            table.insert(u8, u9.Stopped:Connect(function() -- Line: 147
                -- upvalues: u12 (copy), u7 (ref), u14 (copy), u2 (ref), u13 (copy), ogsfx (ref), u8 (copy), ts (ref)
                if u12.interrupted then
                    return;
                end;

                local v30 = u7(100277041199531);
                v30.Looped = true;

                if u14.Parent == u2 and (u13 and u13.Parent == u2) then
                    u13.Name = "Freeze";
                    u14:SetAttribute("Phase", "Idle");
                    v30.Priority = Enum.AnimationPriority.Action4;
                end;

                local v31 = ogsfx({
                    SoundId = "rbxassetid://84795780629855",
                    Volume = 1,
                    Looped = true
                });
                v31.Volume = 0;
                v31.Parent = u2.Torso;
                v31:Play();
                table.insert(u8, v31);
                local u32 = ts:Create(v31, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Volume = 1
                });

                if u13 then
                    table.insert(u8, u13.Destroying:Once(function() -- Line: 165
                        -- upvalues: u32 (copy)
                        u32:Cancel();
                    end));
                end;

                u32:Play();
            end));
        end
    };
end;