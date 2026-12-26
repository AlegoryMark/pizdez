-- ModuleScript: Ego
-- Path: ReplicatedStorage/Emotes/Defs/Ego

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 8
    -- upvalues: CollectionService (copy), RunService (copy)
    return {
        Animation = 0,
        Looped = false,
        HideWeapon = true,
        Stun = "Freeze",

        Startup = function(p8, p9, p10, p11, u12) -- Line: 15, Name: Startup
            -- upvalues: u2 (copy), CollectionService (ref), RunService (ref)
            local HumanoidRootPart = u2:FindFirstChild("HumanoidRootPart");
            local u13 = u2:FindFirstChildOfClass("Humanoid");

            if not (HumanoidRootPart and u13) then
                return;
            end;

            local v14 = { u2 };

            for _, v in { "Live", "Thrown" } do
                local v15 = workspace:FindFirstChild(v);

                if v15 then
                    table.insert(v14, v15);
                end;
            end;

            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            RaycastParams_new_ret.FilterDescendantsInstances = v14;
            local v16 = HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1);
            local v17 = v16.Magnitude > 0.01 and v16.Unit or Vector3.new(0, 0, -1);
            local v18 = workspace:Raycast(HumanoidRootPart.Position, v17 * 8.5, RaycastParams_new_ret);
            local v19 = v18 and math.max(v18.Distance - 2.5, 3) or 6;
            local v20 = HumanoidRootPart.Position + v17 * v19;
            local v21 = workspace:Raycast(v20 + Vector3.new(0, 2, 0), Vector3.new(0, -12, 0), RaycastParams_new_ret);
            local Vector3_new_ret = Vector3.new(v20.X, v21 and v21.Position.Y or HumanoidRootPart.Position.Y - 3, v20.Z);
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory:SetAttribute("MirrorCFrame", CFrame.lookAt(Vector3_new_ret, Vector3_new_ret - v17));
            Accessory:SetAttribute("SpawnedAt", workspace:GetServerTimeNow());
            CollectionService:AddTag(Accessory, "EgoEmote");
            table.insert(p8, Accessory);
            Accessory.Parent = u2;
            table.insert(p8, u13.Died:Once(function() -- Line: 48
                -- upvalues: u12 (copy)
                u12();
            end));
            local os_clock_ret = os.clock();
            local u22 = nil;
            u22 = RunService.Heartbeat:Connect(function() -- Line: 54
                -- upvalues: Accessory (copy), u2 (ref), u22 (ref), os_clock_ret (copy), u13 (copy)
                if Accessory.Parent and u2.Parent then
                    if os.clock() - os_clock_ret >= 0.5 and u13.MoveDirection.Magnitude > 0.1 then
                        u22:Disconnect();
                        shared.cfolder({
                            Name = "CancelEmote",
                            Parent = u2
                        }, 0.1);
                    end;

                    return;
                end;

                u22:Disconnect();
            end);
            table.insert(p8, u22);
        end
    };
end;