-- ModuleScript: M1
-- Path: ReplicatedStorage/Resources/Shinji/Assets/CharacterStorage/Shinji/M1

-- Decompiled with Potassium's decompiler.

local u1 = { {
        HitTime = 0.2,
        AnimationLength = 0.33055554723333336,
        BlockedLength = 0.43555554723333334,
        BlockedSpeed = 0.65,
        ServerLinger = 0.06
    }, {
        HitTime = 0.21,
        AnimationLength = 0.40755554723333337,
        BlockedLength = 0.5125555472333334,
        BlockedSpeed = 0.65,
        ServerLinger = 0.06
    }, {
        AnimationLength = 0.5455555472333333,
        BlockedLength = 0.6505555472333333,
        BlockedSpeed = 1,
        ServerLinger = 0.06,
        HitTime = { 0.21666666666666667, 0.4166666666666667 }
    }, {
        HitTime = 0.21,
        AnimationLength = 0.52,
        ServerLinger = 0.06
    }, {
        HitTime = 0.333,
        AnimationLength = 0.56,
        ServerLinger = 0.06
    }, {
        HitTime = 0.287,
        AnimationLength = 0.416,
        ServerLinger = 0.06
    } };
local u2 = game["Run Service"];
local u3 = u2:IsClient();

if u3 then
    local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
    local Animations = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Animations"));
    local Characters = ClientHooks.Characters;
    local WorkspaceVFX = ClientHooks.WorkspaceVFX;
    local Constants = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Constants"));
    local ClientState = ClientHooks.ClientState;
    local RenderTimeOf = ClientHooks.RenderTimeOf;
    local Animation = Instance.new("Animation");
    local Animation2 = Instance.new("Animation");
    local Animation3 = Instance.new("Animation");
    local Animation4 = Instance.new("Animation");
    local Animation5 = Instance.new("Animation");
    local Animation6 = Instance.new("Animation");
    Animation.AnimationId = "rbxassetid://" .. Animations.M1_1;
    Animation2.AnimationId = "rbxassetid://" .. Animations.M1_2;
    Animation3.AnimationId = "rbxassetid://" .. Animations.M1_3;
    Animation4.AnimationId = "rbxassetid://" .. Animations.M1_4;
    Animation5.AnimationId = "rbxassetid://" .. Animations.M1_Uppercut;
    Animation6.AnimationId = "rbxassetid://" .. Animations.M1_Downslam;
    Animation.Name = "M1";
    Animation2.Name = "M1";
    Animation3.Name = "M1";
    Animation4.Name = "M1";
    Animation5.Name = "M1";
    Animation6.Name = "M1";
    Animation:SetAttribute("Combo", 1);
    Animation2:SetAttribute("Combo", 2);
    Animation3:SetAttribute("Combo", 3);
    Animation4:SetAttribute("Combo", 4);
    Animation5:SetAttribute("Combo", 5);
    Animation6:SetAttribute("Combo", 6);
    Animation:SetAttribute("HitTime", u1[1].HitTime);
    Animation2:SetAttribute("HitTime", u1[2].HitTime);
    Animation3:SetAttribute("HitTime", u1[3].HitTime[2]);
    Animation4:SetAttribute("HitTime", u1[4].HitTime);
    Animation5:SetAttribute("HitTime", u1[5].HitTime);
    Animation6:SetAttribute("HitTime", u1[6].HitTime);
    local OverlapParams_new_ret = OverlapParams.new();
    OverlapParams_new_ret.FilterDescendantsInstances = { Characters };
    OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    local Replication = game:GetService("ReplicatedStorage"):WaitForChild("Replication");
    local Communication = game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Communication");

    function u1.M1(u4: userdata, u5: number, u6: userdata) -- Line: 134
        -- upvalues: u3 (copy), ClientState (copy), Animation (copy), Animation2 (copy), Animation3 (copy), Animation4 (copy), Animation5 (copy), Animation6 (copy), u1 (copy), Communication (copy), Replication (copy), u2 (copy), Constants (copy), WorkspaceVFX (copy), OverlapParams_new_ret (copy), RenderTimeOf (copy)
        if not u3 or ClientState.CheckState("NoM1") then
            return;
        end;

        local u7 = ClientState.AddState("NoM1");
        local u8 = ClientState.AddState("NoSprint");
        local u9 = ClientState.AddState("NoJump");
        local u10 = ClientState.AddState("NoEmote");
        local u11 = nil;
        local u12 = nil;
        local u13 = nil;
        local u14 = nil;
        local u15 = nil;
        local u16 = nil;
        local u17 = nil;
        local u18 = nil;
        local HumanoidRootPart = u4.HumanoidRootPart;
        local v19 = u5 == 1 and Animation or (u5 == 2 and Animation2 or u5 == 3 and Animation3 or (u5 == 4 and Animation4 or u5 == 5 and Animation5));

        if not v19 then
            if u5 == 6 then
                v19 = Animation6;
            else
                v19 = false;
            end;
        end;

        local u20 = u4.Humanoid.Animator:LoadAnimation(v19);
        u20.Priority = u5 == 1 and Enum.AnimationPriority.Action or u5 == 2 and Enum.AnimationPriority.Action2 or (u5 == 3 and Enum.AnimationPriority.Action3 or Enum.AnimationPriority.Action4);
        local u21 = {};
        local u22 = 0;
        local u23 = u1[u5];
        local HitTime = u23.HitTime;
        local AnimationLength = u23.AnimationLength;
        local u24 = nil;
        local u25 = nil;
        local u26 = nil;

        local function EndM1() -- Line: 171
            -- upvalues: u24 (ref), ClientState (ref), u7 (copy), u8 (copy), u9 (copy), u10 (copy), u21 (copy), u5 (copy), u25 (ref), Communication (ref)
            if u24 ~= nil then
                u24:Disconnect();
            end;

            u24 = nil;
            ClientState.RemoveState("NoM1", u7);
            ClientState.RemoveState("NoSprint", u8);
            ClientState.RemoveState("NoJump", u9);
            ClientState.RemoveState("NoEmote", u10);

            for _, v in u21 do
                pcall(task.cancel, v);
            end;

            if u5 <= 3 then
                if u25 ~= nil then
                    u25:Disconnect();
                end;

                u25 = nil;

                if u5 == 3 then
                    Communication:Fire({
                        Request = "EndShinjiNunchuck"
                    });
                end;
            else
                if u25 ~= nil then
                    task.delay(0.81, function() -- Line: 195
                        -- upvalues: u25 (ref)
                        if u25 ~= nil then
                            u25:Disconnect();
                        end;

                        u25 = nil;
                    end);
                end;

                if u5 == 4 then
                    Communication:Fire({
                        Request = "EndShinjiNunchuck"
                    });
                end;
            end;
        end;

        u24 = u4.ChildAdded:Connect(function(p27) -- Line: 208
            -- upvalues: EndM1 (copy), ClientState (ref)
            if p27:IsA("Configuration") and (p27.Name == "Cancel" and p27:GetAttribute("LocalCancel") or p27.Name == "NoM1" and p27:GetAttribute("State")) then
                if p27:GetAttribute("Absolute") then
                    EndM1();

                    return;
                end;

                if p27.Name == "NoM1" or p27.Name == "Cancel" and ClientState.CheckState("NoM1") then
                    EndM1();
                end;
            end;
        end);

        local function ServerHitReceived() -- Line: 221
            -- upvalues: u25 (ref), u26 (ref), u11 (ref), ClientState (ref), u12 (ref), u13 (ref), u14 (ref), u15 (ref), u16 (ref), u17 (ref), u18 (ref)
            if u25 ~= nil then
                u25:Disconnect();
            end;

            u25 = nil;
            u26 = true;

            if u11 then
                ClientState.RemoveState("NoAwaken", u11);
            end;

            if u12 then
                ClientState.RemoveState("NoDash", u12);
            end;

            if u13 then
                ClientState.RemoveState("NoSkill", u13);
            end;

            if u14 then
                ClientState.RemoveState("NoSprint", u14);
            end;

            if u15 then
                ClientState.RemoveState("NoEmote", u15);
            end;

            if u16 then
                ClientState.RemoveState("NoMovement", u16);
            end;

            if u17 then
                ClientState.RemoveState("NoJump", u17);
            end;

            if u18 then
                ClientState.RemoveState("M1Whiff", u18);
            end;
        end;

        local function ServerBlockReceived() -- Line: 253
            -- upvalues: u25 (ref), u23 (copy), AnimationLength (ref), u20 (copy), u5 (copy), u24 (ref), u11 (ref), u12 (ref), u13 (ref), u14 (ref), u15 (ref), u16 (ref), u17 (ref), ClientState (ref), u18 (ref), ServerHitReceived (copy)
            if u25 ~= nil then
                u25:Disconnect();
            end;

            u25 = nil;

            if u23.BlockedLength then
                AnimationLength = u23.BlockedLength;
            end;

            if u20 ~= nil and u20.IsPlaying then
                u20:AdjustSpeed(u23.BlockedSpeed or 1);
            end;

            if u5 >= 4 and (u24 and not (u11 or (u12 or (u13 or (u14 or (u15 or (u16 or u17))))))) then
                u11 = ClientState.AddState("NoAwaken");
                u12 = ClientState.AddState("NoDash");
                u13 = ClientState.AddState("NoSkill");
                u14 = ClientState.AddState("NoSprint");
                u15 = ClientState.AddState("NoEmote");
                u16 = ClientState.AddState("NoMovement");
                u17 = ClientState.AddState("NoJump");
                u18 = ClientState.AddState("M1Whiff");
                task.delay(0.81, ServerHitReceived);
            end;
        end;

        local ServerTimeNow = workspace:GetServerTimeNow();

        if u5 >= 4 then
            u25 = Replication.OnClientEvent:Connect(function(p28) -- Line: 280
                -- upvalues: ServerTimeNow (copy), ServerHitReceived (copy), ServerBlockReceived (copy)
                local Request = p28.Request;

                if p28.T == ServerTimeNow then
                    if Request == "M1H" then
                        ServerHitReceived();

                        return;
                    end;

                    if Request == "M1B" then
                        ServerBlockReceived();
                    end;
                end;
            end);
        else
            u25 = Replication.OnClientEvent:Connect(function(p29) -- Line: 291
                -- upvalues: ServerTimeNow (copy), ServerBlockReceived (copy)
                if p29.Request == "M1B" and p29.T == ServerTimeNow then
                    ServerBlockReceived();
                end;
            end);
        end;

        local u30 = {};
        local u31 = {};
        local u32 = u5 == 6 and true or nil;
        local u33 = u5 <= 4 and true or nil;

        if typeof(HitTime) == "table" then
            u21[#u21 + 1] = task.defer(function() -- Line: 398
                -- upvalues: HitTime (copy), u22 (ref), u2 (ref), HumanoidRootPart (copy), Constants (ref), u5 (copy), WorkspaceVFX (ref), OverlapParams_new_ret (ref), u4 (copy), u33 (copy), u32 (copy), u30 (copy), u31 (copy), ServerTimeNow (copy), RenderTimeOf (ref), ServerBlockReceived (copy), u6 (copy)
                for i = 1, #HitTime do
                    local v34 = i == 1 and HitTime[1];
                    local v35;

                    if v34 then
                        v35 = i;
                    else
                        v34 = HitTime[i] - HitTime[i - 1];
                        v35 = i;
                    end;

                    while u22 < v34 do
                        u22 = u22 + u2.Heartbeat:Wait();
                    end;

                    local CFrame = HumanoidRootPart.CFrame;
                    local Position = CFrame.Position;
                    local Part = Instance.new("Part");
                    Part.Anchored = true;
                    Part.Transparency = 1;
                    local M1Hitbox, v36, v37 = Constants.GetM1Hitbox("Shinji", u5);
                    Part.CFrame = CFrame * v37 + v36;
                    Part.Size = M1Hitbox;
                    Part.Massless = true;
                    Part.EnableFluidForces = false;
                    Part.CastShadow = false;
                    Part.CanCollide = false;
                    Part.Parent = WorkspaceVFX;
                    local v38 = {};
                    local v39 = {};

                    for _, v in workspace:GetPartsInPart(Part, OverlapParams_new_ret) do
                        if v:GetAttribute("HRP") and not (v:IsDescendantOf(u4) or (table.find(v38, v.Parent) or table.find(v39, v.Parent))) then
                            local Parent = v.Parent;

                            if not (u33 and Parent.Humanoid.Health <= 0 or (Parent:GetAttribute("GodMode") or Parent:GetAttribute("Ragdolled"))) then
                                if Parent:GetAttribute("Blocking") and not u32 then
                                    local CFrame2 = Parent:FindFirstChild("HumanoidRootPart").CFrame;

                                    if ((CFrame2 + CFrame2.LookVector).Position - Position).Magnitude >= (CFrame2.Position - Position).Magnitude then
                                        table.insert(v38, Parent);
                                    else
                                        table.insert(v39, Parent);
                                    end;
                                else
                                    table.insert(v38, Parent);
                                end;
                            end;
                        end;
                    end;

                    for _, v in v38 do
                        if not table.find(u30, v) then
                            table.insert(u30, v);
                        end;
                    end;

                    for _, v in v39 do
                        if not table.find(u31, v) then
                            table.insert(u31, v);
                        end;
                    end;

                    if #v38 > 0 or #v39 > 0 then
                        local v40 = {
                            Request = "M1H",
                            T = ServerTimeNow,
                            P = Position
                        };

                        if #v38 > 0 then
                            v40.H = v38;
                            local v41 = {};

                            for i2, v in v38 do
                                v41[i2] = RenderTimeOf(v);
                            end;

                            v40.HR = v41;
                        elseif u5 <= 3 then
                            ServerBlockReceived();
                        end;

                        if #v39 > 0 then
                            v40.B = v39;
                            local v42 = {};

                            for i2, v in v39 do
                                v42[i2] = RenderTimeOf(v);
                            end;

                            v40.BR = v42;
                        end;

                        if v35 ~= 1 then
                            v40.N = v35;
                        end;

                        u6:FireServer(v40, nil, nil, nil);
                    end;

                    Part:Destroy();
                    u22 = 0;
                end;
            end);
        else
            u21[#u21 + 1] = task.defer(function() -- Line: 306
                -- upvalues: u22 (ref), HitTime (copy), u2 (ref), HumanoidRootPart (copy), Constants (ref), u5 (copy), WorkspaceVFX (ref), OverlapParams_new_ret (ref), u4 (copy), u30 (copy), u33 (copy), u32 (copy), u31 (copy), ServerTimeNow (copy), RenderTimeOf (ref), ServerBlockReceived (copy), u6 (copy), ClientState (ref), u26 (ref), u11 (ref), u12 (ref), u13 (ref), u14 (ref), u15 (ref), u16 (ref), u17 (ref), u18 (ref), ServerHitReceived (copy)
                while u22 < HitTime do
                    u22 = u22 + u2.Heartbeat:Wait();
                end;

                local CFrame = HumanoidRootPart.CFrame;
                local Position = CFrame.Position;
                local Part = Instance.new("Part");
                Part.Anchored = true;
                Part.Transparency = 1;
                local M1Hitbox, v43, v44 = Constants.GetM1Hitbox("Shinji", u5);
                Part.CFrame = CFrame * v44 + v43;
                Part.Size = M1Hitbox;
                Part.Massless = true;
                Part.EnableFluidForces = false;
                Part.CastShadow = false;
                Part.CanCollide = false;
                Part.Parent = WorkspaceVFX;

                for _, v in workspace:GetPartsInPart(Part, OverlapParams_new_ret) do
                    if v:GetAttribute("HRP") and not (v:IsDescendantOf(u4) or table.find(u30, v.Parent)) then
                        local Parent = v.Parent;

                        if not (u33 and Parent.Humanoid.Health <= 0 or (Parent:GetAttribute("GodMode") or Parent:GetAttribute("Ragdolled"))) then
                            if Parent:GetAttribute("Blocking") and not u32 then
                                local CFrame2 = Parent:FindFirstChild("HumanoidRootPart").CFrame;

                                if ((CFrame2 + CFrame2.LookVector).Position - Position).Magnitude >= (CFrame2.Position - Position).Magnitude then
                                    table.insert(u30, Parent);
                                else
                                    table.insert(u31, Parent);
                                end;
                            else
                                table.insert(u30, Parent);
                            end;
                        end;
                    end;
                end;

                if #u30 > 0 or #u31 > 0 then
                    local v45 = {
                        Request = "M1H",
                        T = ServerTimeNow,
                        P = Position
                    };

                    if #u30 > 0 then
                        v45.H = u30;
                        local v46 = {};

                        for i, v in u30 do
                            v46[i] = RenderTimeOf(v);
                        end;

                        v45.HR = v46;
                    elseif u5 <= 3 then
                        ServerBlockReceived();
                    end;

                    if #u31 > 0 then
                        v45.B = u31;
                        local v47 = {};

                        for i, v in u31 do
                            v47[i] = RenderTimeOf(v);
                        end;

                        v45.BR = v47;
                    end;

                    u6:FireServer(v45, nil, nil, nil);
                end;

                if u5 >= 4 then
                    ClientState.AddState("NoM1", 1.25);

                    if #u30 <= 0 and not (u26 or (u11 or (u12 or (u13 or (u14 or (u15 or (u16 or u17))))))) then
                        u11 = ClientState.AddState("NoAwaken");
                        u12 = ClientState.AddState("NoDash");
                        u13 = ClientState.AddState("NoSkill");
                        u14 = ClientState.AddState("NoSprint");
                        u15 = ClientState.AddState("NoEmote");
                        u16 = ClientState.AddState("NoMovement");
                        u17 = ClientState.AddState("NoJump");
                        u18 = ClientState.AddState("M1Whiff");
                        task.delay(0.81, ServerHitReceived);
                    end;
                end;

                Part:Destroy();
            end);
        end;

        local u48 = 0;
        u21[#u21 + 1] = task.defer(function() -- Line: 496
            -- upvalues: u48 (ref), AnimationLength (ref), u2 (ref), u5 (copy), ClientState (ref), u30 (copy), EndM1 (copy)
            while u48 <= AnimationLength do
                u48 = u48 + u2.Heartbeat:Wait();
            end;

            if u5 < 4 then
                if u5 == 3 then
                    ClientState.AddState("NoJump", 0.05);
                else
                    ClientState.AddState("NoJump", 0.125);
                end;

                if #u30 <= 0 then
                    if u5 <= 2 then
                        ClientState.AddState("NoSprint", 0.275);
                    else
                        ClientState.AddState("NoSprint", 0.345);
                    end;
                end;
            end;

            EndM1();
        end);
        u20:Play();
        u6:FireServer({
            Request = "M1",
            C = u5,
            N = ServerTimeNow
        }, nil, nil, nil);

        if u5 <= 4 then
            if u5 == 1 or u5 == 2 then
                Communication:Fire({
                    Request = "PlaySoundIn",
                    SoundName = "ShinjiSwing" .. u5,
                    In = HumanoidRootPart
                });
            else
                Communication:Fire({
                    Request = "ShinjiNunchuckM1",
                    C = u5
                });
            end;
        elseif u5 == 5 then
            Communication:Fire({
                Request = "PlaySoundIn",
                SoundName = "M1UppercutSwing",
                In = HumanoidRootPart
            });
        elseif u5 == 6 then
            Communication:Fire({
                Request = "PlaySoundIn",
                SoundName = "M1DownslamSwing",
                In = HumanoidRootPart
            });
        end;
    end;
end;

return table.freeze(u1);