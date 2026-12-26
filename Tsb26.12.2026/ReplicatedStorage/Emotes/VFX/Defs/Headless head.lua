-- ModuleScript: Headless head
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Headless head

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local TweenService = game:GetService("TweenService");
    local Debris = game:GetService("Debris");
    local u2 = {
        Head = true,
        Torso = true,
        HumanoidRootPart = true,
        ["Left Arm"] = true,
        ["Right Arm"] = true,
        ["Left Leg"] = true,
        ["Right Leg"] = true
    };
    local u3 = { "DataModelMesh", "Decal", "SurfaceAppearance" };

    local function attachedParts(p4, p5) -- Line: 13
        -- upvalues: u2 (copy)
        local u6 = {};

        local function link(p7, p8) -- Line: 15
            -- upvalues: u6 (copy)
            if p7 and p8 then
                u6[p7] = u6[p7] or {};
                u6[p8] = u6[p8] or {};
                table.insert(u6[p7], p8);
                table.insert(u6[p8], p7);
            end;
        end;

        for _, descendant in p4:GetDescendants() do
            if descendant:IsA("JointInstance") or descendant:IsA("WeldConstraint") then
                link(descendant.Part0, descendant.Part1);
            end;
        end;

        local v9 = { p5 };
        local v10 = {
            [p5] = true
        };
        local v11 = { p5 };

        while #v9 > 0 do
            for _, v in u6[table.remove(v9)] or {} do
                if not (v10[v] or not (v:IsDescendantOf(p4) and (v.Parent ~= p4 or not u2[v.Name])) or (v:GetAttribute("DismemberKeep") or v.Parent ~= p4 and (v.Parent:IsA("Model") and v.Parent:FindFirstChildOfClass("Humanoid")))) then
                    v10[v] = true;
                    table.insert(v11, v);
                    table.insert(v9, v);
                end;
            end;
        end;

        return v11;
    end;

    local function restoreTransparency(p12) -- Line: 43
        local Attribute = p12:GetAttribute("DismemberTransparency");

        if Attribute ~= nil then
            p12.Transparency = Attribute;
            p12:SetAttribute("DismemberTransparency", nil);
        end;
    end;

    local function isVisible(p13) -- Line: 51
        local Attribute = p13:GetAttribute("DismemberTransparency");

        if Attribute == nil then
            Attribute = p13.Transparency;
        end;

        return Attribute < 1;
    end;

    local function throwCopy(p14, p15) -- Line: 59
        -- upvalues: attachedParts (copy), u3 (copy), TweenService (copy), Debris (copy)
        local v16 = p14:FindFirstChild(p15);
        local HumanoidRootPart = p14:FindFirstChild("HumanoidRootPart");

        if not (v16 and HumanoidRootPart) then
            return;
        end;

        local Model = Instance.new("Model");
        Model.Name = "Thrown" .. string.gsub(p15, " ", "");
        local v17 = nil;

        for _, v in attachedParts(p14, v16) do
            local v18, v19, v20, v21, v22, v23, v24;

            if v == v16 then
                v18 = v:Clone();

                if v18 then
                    v19 = v;

                    for _, child in v18:GetChildren() do
                        v20 = child;
                        v21 = false;

                        for _, v2 in u3 do
                            if v20:IsA(v2) then
                                v21 = true;
                                break;
                            end;
                        end;

                        if v21 then
                            if v20:IsA("Decal") then
                                v22 = v20:GetAttribute("DismemberTransparency");

                                if v22 ~= nil then
                                    v20.Transparency = v22;
                                    v20:SetAttribute("DismemberTransparency", nil);
                                end;
                            end;
                        else
                            v20:Destroy();
                        end;
                    end;

                    v23 = v18:GetAttribute("DismemberTransparency");

                    if v23 ~= nil then
                        v18.Transparency = v23;
                        v18:SetAttribute("DismemberTransparency", nil);
                    end;

                    v18.LocalTransparencyModifier = 0;
                    v18.Anchored = false;
                    v18.CanTouch = false;
                    v18.CanQuery = false;
                    v18.CanCollide = v19 == v16;
                    v18.Massless = v19 ~= v16;
                    v18.CollisionGroup = "untouchable";
                    v18.CFrame = v19.CFrame;

                    if v19 == v16 then
                        v17 = v18;
                    else
                        v24 = Instance.new("Weld");
                        v24.Part0 = v17;
                        v24.Part1 = v18;
                        v24.C0 = v16.CFrame:ToObjectSpace(v19.CFrame);
                        v24.Parent = v18;
                    end;

                    v18.Parent = Model;
                    v19.LocalTransparencyModifier = 1;

                    for _, child in v19:GetChildren() do
                        if child:IsA("Decal") then
                            child.LocalTransparencyModifier = 1;
                        end;
                    end;
                end;
            elseif v17 then
                local Attribute = v:GetAttribute("DismemberTransparency");

                if Attribute == nil then
                    Attribute = v.Transparency;
                end;

                if Attribute < 1 then
                    v18 = v:Clone();

                    if v18 then
                        v19 = v;

                        for _, child in v18:GetChildren() do
                            v20 = child;
                            v21 = false;

                            for _, v2 in u3 do
                                if v20:IsA(v2) then
                                    v21 = true;
                                    break;
                                end;
                            end;

                            if v21 then
                                if v20:IsA("Decal") then
                                    v22 = v20:GetAttribute("DismemberTransparency");

                                    if v22 ~= nil then
                                        v20.Transparency = v22;
                                        v20:SetAttribute("DismemberTransparency", nil);
                                    end;
                                end;
                            else
                                v20:Destroy();
                            end;
                        end;

                        v23 = v18:GetAttribute("DismemberTransparency");

                        if v23 ~= nil then
                            v18.Transparency = v23;
                            v18:SetAttribute("DismemberTransparency", nil);
                        end;

                        v18.LocalTransparencyModifier = 0;
                        v18.Anchored = false;
                        v18.CanTouch = false;
                        v18.CanQuery = false;
                        v18.CanCollide = v19 == v16;
                        v18.Massless = v19 ~= v16;
                        v18.CollisionGroup = "untouchable";
                        v18.CFrame = v19.CFrame;

                        if v19 == v16 then
                            v17 = v18;
                        else
                            v24 = Instance.new("Weld");
                            v24.Part0 = v17;
                            v24.Part1 = v18;
                            v24.C0 = v16.CFrame:ToObjectSpace(v19.CFrame);
                            v24.Parent = v18;
                        end;

                        v18.Parent = Model;
                        v19.LocalTransparencyModifier = 1;

                        for _, child in v19:GetChildren() do
                            if child:IsA("Decal") then
                                child.LocalTransparencyModifier = 1;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        if not v17 then
            return Model:Destroy();
        end;

        if p15 ~= "Head" then
            local Humanoid = Instance.new("Humanoid");
            Humanoid.RigType = Enum.HumanoidRigType.R6;
            Humanoid.EvaluateStateMachine = false;
            Humanoid.RequiresNeck = false;
            Humanoid.BreakJointsOnDeath = false;
            Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
            Humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
            Humanoid.Parent = Model;
            local v25 = Enum.BodyPart[string.gsub(p15, " ", "")];

            for _, child in p14:GetChildren() do
                if child:IsA("Clothing") or child:IsA("CharacterMesh") and child.BodyPart == v25 then
                    local v26 = child:Clone();

                    if v26 then
                        v26.Parent = Model;
                    end;
                end;
            end;

            local Part = Instance.new("Part");
            Part.Name = "ThrownCollider";
            Part.Size = v17.Size;
            Part.Transparency = 1;
            Part.CanCollide = true;
            Part.CanTouch = false;
            Part.CanQuery = false;
            Part.CollisionGroup = "untouchable";
            Part.CFrame = v17.CFrame;
            local Weld = Instance.new("Weld");
            Weld.Part0 = v17;
            Weld.Part1 = Part;
            Weld.Parent = Part;
            Part.Parent = Model;
        end;

        Model.PrimaryPart = v17;
        Model.Parent = workspace:FindFirstChild("Thrown") or workspace;
        v17.AssemblyLinearVelocity = HumanoidRootPart.CFrame.LookVector * 45 + Vector3.new(0, 20, 0);
        local math_random_ret = math.random(-14, 14);
        local math_random_ret2 = math.random(-14, 14);
        v17.AssemblyAngularVelocity = Vector3.new(math_random_ret, math_random_ret2, math.random(-14, 14));
        task.delay(3.9, function() -- Line: 155
            -- upvalues: Model (copy), TweenService (ref)
            if not Model.Parent then
                return;
            end;

            local TweenInfo_new_ret = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

            for _, descendant in Model:GetDescendants() do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    TweenService:Create(descendant, TweenInfo_new_ret, {
                        Transparency = 1
                    }):Play();
                end;
            end;
        end);
        Debris:AddItem(Model, 4.5);
    end;

    local function releaseCamera(u27, u28) -- Line: 169
        -- upvalues: Players (copy), RunService (copy)
        if u27 ~= Players.LocalPlayer.Character or (u27:GetAttribute("NoHeadFollow") or not u28:IsDescendantOf(game)) then
            return;
        end;

        u27:SetAttribute("NoHeadFollow", true);
        local u29 = nil;
        u29 = u28.AncestryChanged:Connect(function() -- Line: 175
            -- upvalues: u28 (copy), u29 (ref), u27 (copy), RunService (ref)
            if u28:IsDescendantOf(game) then
                return;
            end;

            u29:Disconnect();
            local Head = u27:FindFirstChild("Head");
            local HumanoidRootPart = u27:FindFirstChild("HumanoidRootPart");
            local v30 = u27:FindFirstChild("Torso") and u27.Torso:FindFirstChild("Neck");
            local v31;

            if HumanoidRootPart then
                v31 = HumanoidRootPart:FindFirstChild("RootJoint");
            else
                v31 = HumanoidRootPart;
            end;

            local u32 = v30 and (v31 and (v31.C0 * v31.C1:Inverse() * v30.C0 * v30.C1:Inverse()).Position) or Vector3.new(0, 1.5, 0);
            local os_clock_ret = os.clock();
            local u33 = nil;
            u33 = RunService.RenderStepped:Connect(function() -- Line: 187
                -- upvalues: Head (copy), HumanoidRootPart (copy), u32 (copy), os_clock_ret (copy), u33 (ref), u27 (ref)
                if not (Head and (HumanoidRootPart and Head.Parent) and HumanoidRootPart.Parent) or (HumanoidRootPart.CFrame:PointToObjectSpace(Head.Position) - u32).Magnitude < 0.15 or os.clock() - os_clock_ret > 1.5 then
                    u33:Disconnect();
                    u27:SetAttribute("NoHeadFollow", nil);
                end;
            end);
        end);
    end;

    return {
        CanRotate = true,

        StartupFunction = function(p34) -- Line: 200, Name: StartupFunction
            -- upvalues: releaseCamera (copy), throwCopy (copy)
            local Char = p34.Char;
            local Bind = p34.Bind;
            local u35;

            if Bind then
                u35 = Bind:GetAttribute("Limb");
            else
                u35 = Bind;
            end;

            if not (Char and u35) then
                return;
            end;

            local function thrown() -- Line: 207
                -- upvalues: Bind (copy), releaseCamera (ref), Char (copy), throwCopy (ref), u35 (copy)
                if Bind:GetAttribute("ReleaseCamera") then
                    releaseCamera(Char, Bind);
                end;

                throwCopy(Char, u35);
            end;

            if Bind:GetAttribute("Thrown") then
                return thrown();
            end;

            local u36 = nil;
            local u37 = Bind:GetAttributeChangedSignal("Thrown"):Once(function() -- Line: 217
                -- upvalues: u36 (ref), Bind (copy), releaseCamera (ref), Char (copy), throwCopy (ref), u35 (copy)
                u36:Disconnect();

                if Bind:GetAttribute("ReleaseCamera") then
                    releaseCamera(Char, Bind);
                end;

                throwCopy(Char, u35);
            end);
            u36 = Bind.AncestryChanged:Connect(function() -- Line: 221
                -- upvalues: Bind (copy), u37 (ref), u36 (ref)
                if not Bind:IsDescendantOf(game) then
                    u37:Disconnect();
                    u36:Disconnect();
                end;
            end);
        end
    };
end;