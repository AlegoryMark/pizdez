-- ModuleScript: Ice Cream Truck
-- Path: ReplicatedStorage/Emotes/Defs/Ice Cream Truck

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, u7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 120579466191979,
        Looped = true,
        Stun = "Slowed",
        StunAttribute = 3,
        NoRotate = false,
        HideWeapon = true,

        Startup = function(p8, u9, p10, p11, u12) -- Line: 11, Name: Startup
            -- upvalues: props (copy), u2 (copy), u7 (copy)
            u9.Priority = Enum.AnimationPriority.Action4;
            local Accessory = Instance.new("Accessory");
            Accessory.Destroying:Once(function() -- Line: 14
                -- upvalues: u9 (copy)
                u9:Stop(0.08);
            end);
            table.insert(p8, Accessory);
            table.insert(p8, u9);
            local v13 = props["Ice Cream Truck"];
            local HumanoidRootPart = u2.HumanoidRootPart;
            local Humanoid = u2.Humanoid;
            local Accessory2 = Instance.new("Accessory");
            Accessory2:SetAttribute("EmoteProperty", true);
            table.insert(p8, Accessory2);
            Accessory2.Name = "Ice Cream TruckProps";
            local v14 = v13.Props:Clone();
            local v15 = HumanoidRootPart.CFrame * v13:GetAttribute("SourceRoot"):Inverse();
            local v16 = {};

            for _, descendant in ipairs(v14:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.CFrame = v15 * descendant.CFrame;
                    descendant.Anchored = false;
                    descendant.Massless = true;
                    descendant.CanCollide = false;
                    descendant.CanTouch = false;
                    descendant.CanQuery = false;
                    v16[descendant:GetAttribute("ImportLinkId")] = descendant;
                end;
            end;

            v14.Parent = Accessory2;

            for _, child in ipairs(v13.Joints:GetChildren()) do
                local v17 = child:Clone();
                v17.Part0 = u2[v17:GetAttribute("LimbName")];
                v17.Part1 = v16[v17:GetAttribute("LinkId")];
                v17.Parent = v17.Part0;
                v17:SetAttribute("EmoteProperty", true);
                table.insert(p8, v17);
            end;

            Accessory2.Parent = u2;
            u9.Looped = true;
            local HipHeight = Humanoid.HipHeight;
            Humanoid.HipHeight = HipHeight + 2.08360767;
            Accessory2.Destroying:Once(function() -- Line: 51
                -- upvalues: Humanoid (copy), HipHeight (copy)
                if Humanoid.Parent then
                    Humanoid.HipHeight = HipHeight;
                end;
            end);
            local Unit = (HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit;
            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity:SetAttribute("EmoteProperty", true);
            table.insert(p8, BodyVelocity);
            BodyVelocity.MaxForce = Vector3.new(100000, 0, 100000);
            BodyVelocity.P = 1250;
            local u18 = game.Players:GetPlayerFromCharacter(u2) ~= nil;

            if u18 then
                BodyVelocity.Name = "moveme";
                BodyVelocity:SetAttribute("Speed", 5.333333333333333);
                BodyVelocity:SetAttribute("Fallout", 1);
                BodyVelocity:SetAttribute("End", 0);
                BodyVelocity:SetAttribute("NoY", true);
            else
                BodyVelocity.Name = "IceCreamTruckForward";
            end;

            BodyVelocity.Velocity = Unit * 5.333333333333333;
            BodyVelocity.Parent = HumanoidRootPart;
            local v19 = v13.Sound:Clone();
            v19.Name = "BatchEmoteSound";
            v19.Looped = true;
            v19.Parent = u2:FindFirstChild("Torso") or HumanoidRootPart;
            v19:SetAttribute("EmoteProperty", true);
            table.insert(p8, v19);
            v19:Play();
            local u20 = u7(132393651535261);
            u20.Priority = Enum.AnimationPriority.Action4;
            local Accessory3 = Instance.new("Accessory");
            Accessory3.Destroying:Once(function() -- Line: 86
                -- upvalues: u20 (copy)
                u20:Stop(0.08);
            end);
            table.insert(p8, Accessory3);
            table.insert(p8, u20);
            u20.Looped = true;
            local u21 = true;
            local Heartbeat = game:GetService("RunService").Heartbeat;
            table.insert(p8, Heartbeat:Connect(function() -- Line: 93
                -- upvalues: u12 (copy), Unit (ref), HumanoidRootPart (copy), u18 (copy), BodyVelocity (copy), u21 (ref), u20 (copy), u9 (copy)
                if u12.interrupted then
                    return;
                end;

                Unit = (HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit;

                if not u18 then
                    BodyVelocity.Velocity = Unit * 5.333333333333333;
                end;

                local v22 = (HumanoidRootPart.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude > 0.4;

                if v22 ~= u21 then
                    u21 = v22;

                    if u21 then
                        u20:Stop(0.12);
                        u9:AdjustWeight(1, 0.12);

                        return;
                    end;

                    u9:AdjustWeight(0.001, 0.12);
                    u20:Play(0.12);
                end;
            end));
        end
    };
end;