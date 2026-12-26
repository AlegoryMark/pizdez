-- LocalScript: RagdollState
-- Path: ReplicatedStorage/RaceGame/Rider/RagdollState

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local script_Parent = script.Parent;
local Humanoid = script_Parent:WaitForChild("Humanoid");
local u1 = nil;
script_Parent.ChildAdded:Connect(function(p2) -- Line: 9
    -- upvalues: Humanoid (copy), script_Parent (copy)
    if p2.Name == "Ragdoll" then
        for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
            v:Stop();
        end;

        local HumanoidRootPart = script_Parent:FindFirstChild("HumanoidRootPart");
        local v3 = HumanoidRootPart and (HumanoidRootPart.AssemblyLinearVelocity * 0.35 or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
        local v4 = HumanoidRootPart and (HumanoidRootPart.AssemblyAngularVelocity * 0.35 or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
        local Attribute = p2:GetAttribute("Launch");

        if Attribute then
            v4 = p2:GetAttribute("LaunchSpin") or Vector3.new(0, 0, 0);

            if HumanoidRootPart then
                HumanoidRootPart.Anchored = false;
            end;
        else
            Attribute = v3;
        end;

        for _, descendant in script_Parent:GetDescendants() do
            if descendant:IsA("BodyMover") then
                descendant:Destroy();
            elseif descendant:IsA("BasePart") then
                descendant.AssemblyLinearVelocity = Attribute;
                descendant.AssemblyAngularVelocity = v4;
            end;
        end;
    end;
end);
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret.RespectCanCollide = true;

local function standUp() -- Line: 40
    -- upvalues: script_Parent (copy), RaycastParams_new_ret (copy), Humanoid (copy)
    local HumanoidRootPart = script_Parent:FindFirstChild("HumanoidRootPart");
    local Torso = script_Parent:FindFirstChild("Torso");
    local v5 = script_Parent:FindFirstChild("Left Leg");

    if not (HumanoidRootPart and (Torso and v5)) then
        return;
    end;

    local v6 = Torso.CFrame.UpVector * Vector3.new(1, 0, 1);

    if v6.Magnitude < 0.2 then
        v6 = HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1);
    end;

    local v7 = v6.Magnitude > 0.01 and v6.Unit or Vector3.new(0, 0, 1);
    RaycastParams_new_ret.FilterDescendantsInstances = { script_Parent, workspace:FindFirstChild("Karts") };
    local v8 = workspace:Raycast(Torso.Position + Vector3.new(0, 2, 0), Vector3.new(-0, -12, -0), RaycastParams_new_ret);
    local Vector3_new_ret = Vector3.new(Torso.Position.X, (v8 and v8.Position.Y or Torso.Position.Y - 1) + v5.Size.Y + HumanoidRootPart.Size.Y / 2, Torso.Position.Z);
    HumanoidRootPart.CFrame = CFrame.lookAt(Vector3_new_ret, Vector3_new_ret + v7);
    HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
    HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
    Humanoid.PlatformStand = false;
    Humanoid:ChangeState(Enum.HumanoidStateType.Running);
end;

script_Parent.ChildRemoved:Connect(function(p9) -- Line: 63
    -- upvalues: script_Parent (copy), Humanoid (copy), standUp (copy)
    if p9.Name ~= "Ragdoll" or script_Parent:FindFirstChild("Ragdoll") then
        return;
    end;

    if Humanoid.SeatPart then
        return;
    end;

    task.delay(0.25, function() -- Line: 70
        -- upvalues: Humanoid (ref), script_Parent (ref), standUp (ref)
        if not (Humanoid.SeatPart or (script_Parent:FindFirstChild("Ragdoll") or not script_Parent.Parent)) then
            standUp();
        end;
    end);
end);
RunService.Heartbeat:Connect(function() -- Line: 77
    -- upvalues: script_Parent (copy), Humanoid (copy), u1 (ref)
    local Ragdoll = script_Parent:FindFirstChild("Ragdoll");

    if Ragdoll then
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true);
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true);
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false);

        if not u1 then
            u1 = {
                WalkSpeed = Humanoid.WalkSpeed,
                JumpPower = Humanoid.JumpPower,
                JumpHeight = Humanoid.JumpHeight
            };
        end;

        Humanoid.AutoRotate = false;
        Humanoid.WalkSpeed = 0;
        Humanoid.JumpPower = 0;
        Humanoid.JumpHeight = 0;
    else
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true);
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, false);
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);

        if u1 then
            Humanoid.WalkSpeed = u1.WalkSpeed;
            Humanoid.JumpPower = u1.JumpPower;
            Humanoid.JumpHeight = u1.JumpHeight;
            local HumanoidRootPart = script_Parent:FindFirstChild("HumanoidRootPart");

            if HumanoidRootPart then
                HumanoidRootPart = HumanoidRootPart.Anchored;
            end;

            Humanoid.AutoRotate = not HumanoidRootPart;
            u1 = nil;
        end;
    end;

    if Ragdoll and Humanoid:GetState() ~= Enum.HumanoidStateType.FallingDown then
        Humanoid:ChangeState(Enum.HumanoidStateType.FallingDown);
    end;

    if not Ragdoll and Humanoid:GetState() == Enum.HumanoidStateType.FallingDown then
        local v10;

        if Humanoid.SeatPart then
            v10 = Enum.HumanoidStateType.Seated;
        else
            v10 = Enum.HumanoidStateType.GettingUp;
        end;

        Humanoid:ChangeState(v10);
    end;
end);