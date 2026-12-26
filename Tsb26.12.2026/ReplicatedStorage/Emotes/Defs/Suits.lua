-- ModuleScript: Suits
-- Path: ReplicatedStorage/Emotes/Defs/Suits

-- Decompiled with Potassium's decompiler.

return function(u1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local EmoteHelpers = require(u1.script.EmoteHelpers);
    local u8 = nil;
    u8 = {
        Animation = 74681673715198,
        Looped = true,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,

        Startup = function(u9, p10) -- Line: 10, Name: Startup
            -- upvalues: u2 (copy), EmoteHelpers (copy), u1 (copy), u3 (copy), u8 (ref)
            local HumanoidRootPart = u2:FindFirstChild("HumanoidRootPart");
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };
            RaycastParams_new_ret.RespectCanCollide = true;

            local function grounded() -- Line: 15
                -- upvalues: HumanoidRootPart (copy), RaycastParams_new_ret (copy)
                local v11 = not HumanoidRootPart;

                if not v11 then
                    if math.abs(HumanoidRootPart.AssemblyLinearVelocity.Y) < 2 then
                        v11 = workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -4.5, 0), RaycastParams_new_ret) ~= nil;
                    else
                        v11 = false;
                    end;
                end;

                return v11;
            end;

            local function anchorNow() -- Line: 18
                -- upvalues: u2 (ref), u9 (copy)
                local shared_cfolder_ret = shared.cfolder({
                    Name = "RootAnchor"
                });
                shared_cfolder_ret:SetAttribute("EmoteProperty", true);
                shared_cfolder_ret.Parent = u2;
                table.insert(u9, shared_cfolder_ret);

                return shared_cfolder_ret;
            end;

            local v12 = not HumanoidRootPart;

            if not v12 then
                if math.abs(HumanoidRootPart.AssemblyLinearVelocity.Y) < 2 then
                    v12 = workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -4.5, 0), RaycastParams_new_ret) ~= nil;
                else
                    v12 = false;
                end;
            end;

            if v12 then
                v12 = shared.cfolder({
                    Name = "RootAnchor"
                });
                v12:SetAttribute("EmoteProperty", true);
                v12.Parent = u2;
                table.insert(u9, v12);
            end;

            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            table.insert(u9, Accessory);
            Accessory.Parent = u2;

            if not v12 then
                task.spawn(function() -- Line: 33
                    -- upvalues: Accessory (copy), u2 (ref), HumanoidRootPart (copy), RaycastParams_new_ret (copy), u9 (copy)
                    while Accessory.Parent and u2.Parent do
                        local v13 = not HumanoidRootPart;

                        if not v13 then
                            if math.abs(HumanoidRootPart.AssemblyLinearVelocity.Y) < 2 then
                                v13 = workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -4.5, 0), RaycastParams_new_ret) ~= nil;
                            else
                                v13 = false;
                            end;
                        end;

                        if v13 then
                            break;
                        end;

                        task.wait();
                    end;

                    if Accessory.Parent and u2.Parent then
                        local shared_cfolder_ret = shared.cfolder({
                            Name = "RootAnchor"
                        });
                        shared_cfolder_ret:SetAttribute("EmoteProperty", true);
                        shared_cfolder_ret.Parent = u2;
                        table.insert(u9, shared_cfolder_ret);
                        Accessory.AncestryChanged:Connect(function() -- Line: 39
                            -- upvalues: Accessory (ref), shared_cfolder_ret (copy)
                            if not Accessory:IsDescendantOf(game) then
                                shared_cfolder_ret:Destroy();
                            end;
                        end);
                    end;
                end);
            end;

            task.spawn(function() -- Line: 47
                -- upvalues: EmoteHelpers (ref), u1 (ref), u3 (ref), Accessory (copy)
                local v14 = EmoteHelpers.pickFriends(u1, u3, 1)[1];

                if u3 and (v14 ~= u3.UserId and Accessory.Parent) then
                    Accessory:SetAttribute("Friend", v14);
                end;
            end);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Opry",
                Character = u2,
                AnimSent = u8.Animation,
                RealBind = Accessory
            });
        end
    };

    return u8;
end;