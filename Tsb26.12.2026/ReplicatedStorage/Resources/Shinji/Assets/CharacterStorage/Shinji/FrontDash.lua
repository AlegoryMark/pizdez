-- ModuleScript: FrontDash
-- Path: ReplicatedStorage/Resources/Shinji/Assets/CharacterStorage/Shinji/FrontDash

-- Decompiled with Potassium's decompiler.

local u1 = {
    MaxDetectTime = 0.45,
    StartDetect = 0.24166666666666667,
    SwingSoundTime = 0.08333333333333333,
    HitTime = 0.15,
    EndAnimationLength = 0.43333333333333335
};
local u2 = game["Run Service"];
local u3 = u2:IsClient();

if u3 then
    local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
    local Animations = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Animations"));
    local UniqueIdGenerator = ClientHooks.UniqueIdGenerator;
    local Characters = ClientHooks.Characters;
    local ClientState = ClientHooks.ClientState;
    local PartCache = ClientHooks.PartCache;
    local Animation = Instance.new("Animation");
    local Animation2 = Instance.new("Animation");
    Animation.AnimationId = "rbxassetid://" .. Animations.FrontDashStart;
    Animation2.AnimationId = "rbxassetid://" .. Animations.FrontDashHit;
    Animation.Name = "FrontDash";
    Animation2.Name = "FrontDash";
    local OverlapParams_new_ret = OverlapParams.new();
    OverlapParams_new_ret.FilterDescendantsInstances = { Characters };
    OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    local Replication = game:GetService("ReplicatedStorage"):WaitForChild("Replication");
    local Communication = game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Communication");

    function u1.FrontDash(u4: userdata, u5: userdata) -- Line: 42
        -- upvalues: u3 (copy), ClientState (copy), u1 (copy), UniqueIdGenerator (copy), Animation (copy), Animation2 (copy), Replication (copy), Communication (copy), u2 (copy), PartCache (copy), OverlapParams_new_ret (copy)
        if not u3 or ClientState.CheckState("NoDash") then
            return;
        end;

        local Animator = u4.Humanoid.Animator;
        local u6 = ClientState.AddState("NoAwaken");
        local u7 = ClientState.AddState("NoM1");
        local u8 = ClientState.AddState("NoDash");
        local u9 = ClientState.AddState("NoSkill");
        local u10 = ClientState.AddState("NoSprint");
        local u11 = ClientState.AddState("NoEmote");
        local u12 = ClientState.AddState("NoWallCombo");
        local u13 = ClientState.AddState("NoMovement");
        local u14 = ClientState.AddState("NoJump");
        local u15 = nil;
        local u16 = nil;
        local u17 = nil;
        local u18 = nil;
        local u19 = nil;
        local u20 = nil;
        local u21 = nil;
        local u22 = nil;
        local Configuration = Instance.new("Configuration");
        Configuration:SetAttribute("State", true);
        Configuration.Name = "NoM1";
        Configuration.Parent = u4;
        Configuration:Destroy();
        local HumanoidRootPart = u4.HumanoidRootPart;
        local u23 = {};
        local u24 = 0;
        os.clock();
        local StartDetect = u1.StartDetect;
        local MaxDetectTime = u1.MaxDetectTime;
        local _ = u1.HitTime;
        local SwingSoundTime = u1.SwingSoundTime;
        local EndAnimationLength = u1.EndAnimationLength;
        local u25 = nil;
        local u26 = nil;
        local UniqueId = UniqueIdGenerator.GetUniqueId();

        local function EndFrontDash() -- Line: 91
            -- upvalues: u25 (ref), ClientState (ref), u6 (copy), u7 (copy), u8 (copy), u9 (copy), u10 (copy), u11 (copy), u12 (copy), u13 (copy), u14 (copy), u23 (copy), u26 (ref)
            if u25 ~= nil then
                u25:Disconnect();
            end;

            u25 = nil;
            ClientState.RemoveState("NoAwaken", u6);
            ClientState.RemoveState("NoM1", u7);
            ClientState.RemoveState("NoDash", u8);
            ClientState.RemoveState("NoSkill", u9);
            ClientState.RemoveState("NoSprint", u10);
            ClientState.RemoveState("NoEmote", u11);
            ClientState.RemoveState("NoWallCombo", u12);
            ClientState.RemoveState("NoMovement", u13);
            ClientState.RemoveState("NoJump", u14);

            for _, v in u23 do
                pcall(task.cancel, v);
            end;

            if u26 ~= nil then
                u26:Disconnect();
            end;

            u26 = nil;
        end;

        Animation:SetAttribute("Id", UniqueId);
        Animation2:SetAttribute("Id", UniqueId);
        local u27 = Animator:LoadAnimation(Animation);
        u27.Priority = Enum.AnimationPriority.Action4;
        local u28 = Animator:LoadAnimation(Animation2);
        u28.Priority = Enum.AnimationPriority.Movement;

        for _, v in Animator:GetPlayingAnimationTracks() do
            if v.Animation.Name == "M1" then
                v:Stop();
            end;
        end;

        u26 = Replication.OnClientEvent:Connect(function(p29) -- Line: 126
            -- upvalues: UniqueId (copy), u26 (ref), u15 (ref), ClientState (ref), u16 (ref), u17 (ref), u18 (ref), u19 (ref), u20 (ref), u21 (ref), u22 (ref)
            if p29.Request == "FDB" and p29.I == UniqueId then
                if u26 ~= nil then
                    u26:Disconnect();
                end;

                u26 = nil;
                u15 = ClientState.AddState("NoAwaken");
                u16 = ClientState.AddState("NoDash");
                u17 = ClientState.AddState("NoSkill");
                u18 = ClientState.AddState("NoSprint");
                u19 = ClientState.AddState("NoEmote");
                u20 = ClientState.AddState("NoMovement");
                u21 = ClientState.AddState("NoJump");
                u22 = ClientState.AddState("NoM1");
                task.delay(0.5, function() -- Line: 140
                    -- upvalues: u15 (ref), ClientState (ref), u16 (ref), u17 (ref), u18 (ref), u19 (ref), u20 (ref), u21 (ref), u22 (ref)
                    if u15 then
                        ClientState.RemoveState("NoAwaken", u15);
                    end;

                    if u16 then
                        ClientState.RemoveState("NoDash", u16);
                    end;

                    if u17 then
                        ClientState.RemoveState("NoSkill", u17);
                    end;

                    if u18 then
                        ClientState.RemoveState("NoSprint", u18);
                    end;

                    if u19 then
                        ClientState.RemoveState("NoEmote", u19);
                    end;

                    if u20 then
                        ClientState.RemoveState("NoMovement", u20);
                    end;

                    if u21 then
                        ClientState.RemoveState("NoJump", u21);
                    end;

                    if u22 then
                        ClientState.RemoveState("NoM1", u22);
                    end;
                end);
            end;
        end);
        u25 = u4.ChildAdded:Connect(function(p30) -- Line: 169
            -- upvalues: UniqueId (copy), u5 (copy), HumanoidRootPart (copy), EndFrontDash (copy), Communication (ref), ClientState (ref), u8 (copy)
            if p30:IsA("Configuration") and (p30.Name == "Cancel" and p30:GetAttribute("LocalCancel") or p30.Name == "NoDash" and p30:GetAttribute("State")) then
                if p30:GetAttribute("Id") == UniqueId then
                    return;
                end;

                if p30:GetAttribute("Absolute") then
                    u5:FireServer({
                        Request = "CFD"
                    }, nil, nil, nil);

                    for _, child in HumanoidRootPart:GetChildren() do
                        if child:IsA("BodyVelocity") and child.Name == "FrontDashVelocity" then
                            child:Destroy();
                        end;
                    end;

                    EndFrontDash();
                    Communication:Fire({
                        Request = "EFrontDashEffects"
                    });

                    return;
                end;

                if p30.Name == "Cancel" then
                    local v31 = nil;

                    if ClientState.States.NoDash then
                        for _, v in ClientState.States.NoDash do
                            if v ~= u8 then
                                v31 = true;
                                break;
                            end;
                        end;
                    end;

                    if not v31 then
                        return;
                    end;

                    u5:FireServer({
                        Request = "CFD"
                    }, nil, nil, nil);

                    for _, child in HumanoidRootPart:GetChildren() do
                        if child:IsA("BodyVelocity") and child.Name == "FrontDashVelocity" then
                            child:Destroy();
                        end;
                    end;

                    EndFrontDash();
                    Communication:Fire({
                        Request = "EFrontDashEffects"
                    });

                    return;
                end;

                if p30.Name == "NoDash" then
                    u5:FireServer({
                        Request = "CFD"
                    }, nil, nil, nil);

                    for _, child in HumanoidRootPart:GetChildren() do
                        if child:IsA("BodyVelocity") and child.Name == "FrontDashVelocity" then
                            child:Destroy();
                        end;
                    end;

                    EndFrontDash();
                    Communication:Fire({
                        Request = "EFrontDashEffects"
                    });
                end;
            end;
        end);
        u23[#u23 + 1] = task.defer(function() -- Line: 207
            -- upvalues: u24 (ref), StartDetect (copy), u2 (ref), MaxDetectTime (copy), PartCache (ref), HumanoidRootPart (copy), OverlapParams_new_ret (ref), u4 (copy), u23 (copy), SwingSoundTime (copy), Communication (ref), EndAnimationLength (copy), EndFrontDash (copy), u28 (copy), u5 (copy), u27 (copy)
            while u24 < StartDetect do
                u24 = u24 + u2.Heartbeat:Wait();
            end;

            u24 = 0;

            while u24 < MaxDetectTime do
                local Part = PartCache:GetPart();
                Part.Anchored = true;
                Part.Transparency = 1;
                Part.Size = Vector3.new(7.5, 9.5, 5);
                Part.CFrame = HumanoidRootPart.CFrame + HumanoidRootPart.CFrame.LookVector * 2.5 + Vector3.new(0, 3.25, 0);
                Part.Massless = true;
                Part.EnableFluidForces = false;
                Part.CastShadow = false;
                Part.CanCollide = false;
                Part.CanQuery = true;
                local v32 = nil;

                for _, v in workspace:GetPartsInPart(Part, OverlapParams_new_ret) do
                    if v:GetAttribute("HRP") and not v:IsDescendantOf(u4) then
                        v32 = true;
                        break;
                    end;
                end;

                Part.CanQuery = false;
                PartCache:ReturnPart(Part);

                if v32 then
                    for _, child in HumanoidRootPart:GetChildren() do
                        if child:IsA("BodyVelocity") and child.Name == "FrontDashVelocity" then
                            child:SetAttribute("Decelerate", true);
                        end;
                    end;
                end;

                u24 = u24 + u2.Heartbeat:Wait();
            end;

            u24 = 0;
            u23[#u23 + 1] = task.defer(function() -- Line: 249
                -- upvalues: u24 (ref), SwingSoundTime (ref), u2 (ref), Communication (ref)
                while u24 < SwingSoundTime do
                    u24 = u24 + u2.Heartbeat:Wait();
                end;

                Communication:Fire({
                    Request = "ShinjiFDS"
                });
            end);
            local u33 = 0;
            u23[#u23 + 1] = task.defer(function() -- Line: 257
                -- upvalues: u33 (ref), EndAnimationLength (ref), u2 (ref), HumanoidRootPart (ref), EndFrontDash (ref)
                while u33 < EndAnimationLength do
                    u33 = u33 + u2.Heartbeat:Wait();
                end;

                for _, child in HumanoidRootPart:GetChildren() do
                    if child:IsA("BodyVelocity") and child.Name == "FrontDashVelocity" then
                        child:Destroy();
                    end;
                end;

                EndFrontDash();
            end);
            u28:Play();
            u5:FireServer({
                Request = "FDS",
                N = workspace:GetServerTimeNow()
            }, nil, nil, nil);

            if u27 and u27.IsPlaying then
                u27:Stop();
            end;
        end);
        u27:Play();
        u5:FireServer({
            Request = "FD",
            P = HumanoidRootPart.Position,
            I = UniqueId,
            N = workspace:GetServerTimeNow()
        }, nil, nil, nil);
        Communication:Fire({
            Request = "FrontDashEffects"
        });
    end;

    local WallComboParams = ClientHooks.WallComboParams;

    function u1.WallQuery(p34) -- Line: 281
        -- upvalues: PartCache (copy), WallComboParams (copy)
        local Part = PartCache:GetPart();
        Part.Anchored = true;
        Part.Transparency = 1;
        Part.Size = Vector3.new(10, 10, 17);
        Part.CFrame = p34 * CFrame.new(0, 0, -8.5);
        Part.Massless = true;
        Part.EnableFluidForces = false;
        Part.CastShadow = false;
        Part.CanCollide = false;
        Part.CanQuery = true;
        local v35 = nil;

        for _, v in workspace:GetPartsInPart(Part, WallComboParams) do
            if v:HasTag("WallCombo") then
                v35 = true;
                break;
            end;
        end;

        Part.CanQuery = false;
        PartCache:ReturnPart(Part);

        return v35;
    end;
end;

return table.freeze(u1);